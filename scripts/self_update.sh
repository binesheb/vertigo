#!/usr/bin/env bash
# Safe, main-only update helper for legacy Vertigo installations.
set -euo pipefail

REPO_URL="https://github.com/binesheb/vertigo.git"
BRANCH="main"
TARGET="/boot/vertigo"
STAGING="${TARGET}.update-staging"
BACKUP="${TARGET}.update-backup"
CHECK_ONLY="${CHECK_ONLY:-1}"
EXPECTED_COMMIT="${EXPECTED_COMMIT:-}"
[[ "$CHECK_ONLY" == 0 || "$CHECK_ONLY" == 1 ]] || { echo "CHECK_ONLY must be 0 or 1." >&2; exit 2; }
if [[ "$CHECK_ONLY" == 0 && ! "$EXPECTED_COMMIT" =~ ^[0-9a-f]{40}$ ]]; then
  echo "Apply requires EXPECTED_COMMIT (approved full main commit SHA)." >&2
  exit 2
fi

if [[ ! -d "$TARGET" ]]; then
  echo "Vertigo installation not found at $TARGET" >&2
  exit 1
fi

if [[ -e "$STAGING" || -L "$STAGING" || -e "$BACKUP" || -L "$BACKUP" ]]; then
  echo "Previous update staging/backup directory exists; resolve it before continuing." >&2
  exit 1
fi

if [[ -d "$TARGET/.git" ]]; then
  if [[ -n "$(git -C "$TARGET" status --porcelain)" ]]; then
    echo "Local changes detected in $TARGET; commit, stash, or back up them before updating." >&2
    exit 1
  fi
fi

echo "Checking origin/$BRANCH for an update..."
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

git clone --depth 1 --branch "$BRANCH" --single-branch "$REPO_URL" "$TMP_DIR/vertigo"

CANDIDATE="$(git -C "$TMP_DIR/vertigo" rev-parse HEAD)"
echo "Candidate main commit: $CANDIDATE"
if [[ -n "$EXPECTED_COMMIT" && "$CANDIDATE" != "$EXPECTED_COMMIT" ]]; then
  echo "Candidate does not match approved commit; refusing." >&2
  exit 1
fi
if [[ -d "$TARGET/.git" ]]; then
  CURRENT="$(git -C "$TARGET" rev-parse HEAD 2>/dev/null || true)"
  if [[ -n "$CURRENT" && "$CURRENT" == "$CANDIDATE" ]]; then
    echo "Already up to date."
    exit 0
  fi
fi

# Basic staging validation: required entry points must exist and shell scripts must parse.
for required in start.sh scripts/self_update.sh; do
  [[ -f "$TMP_DIR/vertigo/$required" ]] || {
    echo "Update validation failed: missing $required" >&2
    exit 1
  }
done

while IFS= read -r -d '' script; do
  bash -n "$script"
done < <(find "$TMP_DIR/vertigo" -type f -name '*.sh' -print0)

if [[ "$CHECK_ONLY" == "1" ]]; then
  echo "Validation completed successfully; CHECK_ONLY=1 so the installed copy was not changed."
  exit 0
fi

# Refuse replacing a legacy non-Git copy with unknown local changes.
[[ -d "$TARGET/.git" ]] || { echo "Non-Git installation: use a reviewed, backed-up manual migration." >&2; exit 1; }
# Preserve config contents without nesting config/config.
if [[ -d "$TARGET/config" ]]; then
  mkdir -p "$TMP_DIR/vertigo/config"
  cp -a "$TARGET/config/." "$TMP_DIR/vertigo/config/"
fi
# Copy to a sibling on the target filesystem before moving the current installation.
# A cross-filesystem copy failure cannot leave the old working copy missing.
sudo cp -a "$TMP_DIR/vertigo" "$STAGING"

echo "Installing validated origin/$BRANCH revision..."
sudo mv "$TARGET" "$BACKUP"
if sudo mv "$STAGING" "$TARGET"; then
  echo "Update installed from origin/$BRANCH. Retained rollback copy: $BACKUP."
  echo "Validate device health before manually archiving the rollback copy."
else
  echo "Installation failed; restoring previous working copy..." >&2
  sudo mv "$BACKUP" "$TARGET"
  exit 1
fi
