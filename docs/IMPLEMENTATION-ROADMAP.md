# vertigo — Implementation Roadmap

> **Canonical roadmap.** Keep implementation, product requirements, architecture, security remediation, testing, release and operations work linked from this document. Project-specific evidence must be added as it is inspected; do not infer completion from documentation alone.

- Repository: `binesheb/vertigo`
- Default branch: `main`
- Repository description: Not supplied in repository metadata.
- Roadmap review date: 2026-12-14
- Current assessment state: **NOT ASSESSED — baseline established; project-specific audit pending**

## 1. Purpose and scope

Establish a single traceable plan from requirements through design, implementation, verification, release and operations. First audit the repository's README, PRD, issues, architecture, source, tests, dependencies, CI/CD, deployment assets and operational documentation. Record the actual product scope, users, data classification, supported platforms, integrations, constraints and lifecycle here with source links. Unknowns remain **NOT ASSESSED**.

## 2. Engineering standard and applicability

Use these references proportionately; record applicable controls and rationale. This is an engineering baseline, not a claim of certification or compliance.

| Area | Baseline | Application |
|---|---|---|
| Secure SDLC | [NIST SP 800-218 SSDF 1.1](https://csrc.nist.gov/pubs/sp/800/218/final) | Prepare, protect, produce and respond practices across the lifecycle |
| Web/API security | [OWASP ASVS 5.0.0](https://asvs.owasp.org/) and [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org/) | Select a risk-appropriate verification level after threat modelling; map testable controls |
| Common weaknesses | [CWE](https://cwe.mitre.org/) and [OWASP Top 10](https://owasp.org/www-project-top-ten/) | Classify applicable findings and root causes |
| Supply chain | [SLSA](https://slsa.dev/spec/v1.2/) and [OpenSSF Scorecard](https://scorecard.dev/) | Protect source, dependencies, build, provenance and release artifacts |
| Infrastructure | [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks) and platform/vendor hardening guidance | Apply only to the actual OS, container, cloud, network, database or device profile |
| Quality | Reproducible builds, automated tests, review and release evidence | Tailor thresholds to project risk and lifecycle |

For embedded/firmware, mobile, network configuration, libraries, data pipelines, documentation-only projects and other non-web systems, adapt the controls to the actual attack surface. Do not apply web-only requirements mechanically.

## 3. Requirements and architecture traceability

- [ ] Identify the authoritative PRD/product brief or record **PRD NOT PRESENT** with a decision on whether one is needed.
- [ ] Map each requirement to implementation components, tests and acceptance evidence.
- [ ] Identify stale, contradictory or duplicated requirements and resolve them without silently discarding history.
- [ ] Document system context, trust boundaries, data flows, external dependencies and threat model.
- [ ] Record material design decisions as Architecture Decision Records (ADRs), including alternatives and consequences.
- [ ] Link existing roadmap, security, architecture, installation, operations and troubleshooting documents; consolidate duplicate plans into this canonical roadmap.

## 4. Phased implementation plan

| Phase | Work | Exit criteria | Status |
|---|---|---|---|
| P0 — Discovery | Inventory scope, PRD, repository structure, dependencies, workflows, deployment and current state | Evidence-backed baseline and gap list | NOT ASSESSED |
| P1 — Architecture | Threat model, data classification, trust boundaries, ADRs, interfaces and failure modes | Reviewed architecture and acceptance criteria | NOT ASSESSED |
| P2 — Foundation | Repository hygiene, reproducible build, configuration/secrets model, CI and test harness | Repeatable build and baseline checks pass | NOT ASSESSED |
| P3 — Core delivery | Implement requirements in traceable increments | Functional acceptance tests pass | NOT ASSESSED |
| P4 — Assurance | Security, dependency, static analysis, integration, performance and recovery tests as applicable | No unresolved release-blocking findings | NOT ASSESSED |
| P5 — Release | Versioning, release notes, SBOM, provenance/signing where feasible, deployment and rollback | Release checklist approved and rollback tested | NOT ASSESSED |
| P6 — Operations | Monitoring, alerting, backup/restore, support runbooks, vulnerability response | Operational ownership and recovery evidence | NOT ASSESSED |

Add project-specific milestones, owners, target dates, dependencies and evidence after inspection. Do not invent owners or delivery dates.

## 5. Security and privacy baseline

- [ ] Identify assets, threat actors, trust boundaries, entry points and data sensitivity.
- [ ] Review authentication, authorization, least privilege, tenant/site isolation and administrative paths where applicable.
- [ ] Validate input, output encoding, file handling, injection resistance and abuse/rate controls.
- [ ] Verify secrets are not committed, logged, embedded in images, or exposed in build artifacts; define rotation and incident response.
- [ ] Review encryption in transit/at rest, key management, certificate lifecycle and update authenticity as applicable.
- [ ] Review personal/customer/employee data minimization, consent/legal basis where applicable, retention, deletion and auditability.
- [ ] Review safe errors, security logs, monitoring, alerting and tamper resistance.
- [ ] Review dependency provenance, supported versions, licenses, vulnerability response and patch policy.
- [ ] Review CI token permissions, branch protection, code review, workflow pinning and artifact provenance.
- [ ] Review container/host/network hardening, exposed ports, service accounts, filesystem permissions and backups where applicable.
- [ ] Review firmware/device enrollment, secure boot, OTA signing, anti-rollback and physical/debug interfaces where applicable.
- [ ] Record every confirmed issue with stable ID, severity, confidence, exact evidence, impact, remediation, verification and residual risk.

## 6. Verification and quality gates

Before release, define and execute applicable checks:

- [ ] Unit, integration, end-to-end and negative/authorization tests.
- [ ] Static analysis, formatting/lint and type checks.
- [ ] Dependency/SCA and license checks; secret scanning.
- [ ] IaC, container, firmware or configuration analysis where relevant.
- [ ] API contract, input-boundary, abuse and resilience tests where relevant.
- [ ] SBOM generation and artifact integrity/provenance; signing where supported.
- [ ] Performance, accessibility, compatibility and usability checks as appropriate.
- [ ] Backup restoration, migration, rollback and disaster-recovery exercises for stateful systems.
- [ ] Evidence attached to the release/CI run; failures triaged with severity and owner.

A checklist is not proof: each completed gate needs a test result, artifact, review record or other verifiable evidence.

## 7. Deployment and operations

Document supported environments, prerequisites, ports/network flows, configuration variables, secret provisioning, persistent volumes, migrations, health checks, resource limits, logging, monitoring, backup schedule, restore procedure, upgrade strategy, rollback procedure, support escalation and end-of-life policy. Never put live credentials in this roadmap.

## 8. Documentation deliverables

Maintain only the documents this project needs, with one authoritative source per topic:

- Product requirements / PRD and acceptance criteria.
- Architecture overview, data-flow/threat model and ADRs.
- SECURITY.md and security remediation records.
- Installation, configuration, update and rollback guides.
- Operations, monitoring, backup/restore and disaster-recovery runbooks.
- Test strategy and CI/release instructions.
- Troubleshooting guide and known limitations.

Cross-link documents; avoid conflicting copies of the same instructions.

## 9. Finding and task record

Use stable identifiers such as `<PROJECT>-SEC-###`, `<PROJECT>-ENG-###` and `<PROJECT>-DOC-###`.

For each item record: **ID, title, severity/priority, confidence, status, affected path and line/section, evidence, impact, standard/control mapping, remediation, verification criteria, dependency, owner (only if known), date reviewed and residual risk**.

Allowed statuses: **NOT ASSESSED**, **OPEN**, **PLANNED**, **IN PROGRESS**, **BLOCKED**, **FIXED—UNVERIFIED**, **VERIFIED**, **ACCEPTED RISK**. Only use VERIFIED when implementation and the relevant test/evidence are recorded. Accepted risks require rationale, approver and review date.

| ID | Task / finding | Priority | Status | Evidence / acceptance test |
|---|---|---|---|---|
| VERTIGO-ENG-001 | Complete repository and requirements baseline | High | NOT ASSESSED | Inventory, PRD and architecture links |
| VERTIGO-SEC-001 | Complete threat model and applicable security-control assessment | High | NOT ASSESSED | Threat model and mapped verification evidence |
| VERTIGO-QA-001 | Establish automated test and release quality gates | High | NOT ASSESSED | CI run and test reports |
| VERTIGO-OPS-001 | Verify deployment, rollback and recovery procedures | High | NOT ASSESSED | Successful rehearsal or documented non-applicability |

## 10. Change control and review

Review this roadmap during every engineering audit and before significant releases. Preserve completed work and evidence; update statuses rather than deleting history. Changes affecting production, customer/employee data, network exposure, firmware, credentials, destructive migrations or persistent storage require an explicit change plan, approval, backup and rollback. Documentation may be improved independently, but must not misrepresent implementation.

## 11. Review log

| Date | Review | Result |
|---|---|---|
| 2026-12-14 | Common roadmap baseline created | Project-specific implementation and security state remains NOT ASSESSED pending evidence-based audit |


## 12. Evidence-based review — 2026-12-15

### Scope actually inspected

Reviewed `README.md`, this roadmap, `start.sh`, `scripts/self_update.sh`, `scripts/set_wifi.sh`, `scripts/upgrade_os.sh`, `scripts/install_hotspot.sh`, `enable raspi feature.bat`, `ssh access.bat`, and `.github/workflows/shell-validate.yml`. This was a targeted source review, not a complete audit of every file under `scripts/`, `asset/`, or `Reference/`. No device was accessed and no script was executed.

### Confirmed findings

| ID | Severity / confidence | Evidence | Impact and affected assets | Remediation and verification | Status / residual risk |
|---|---|---|---|---|---|
| VERTIGO-SEC-002 | HIGH / High | `scripts/install_hotspot.sh` writes a fixed WPA passphrase into generated hostapd configuration. | Every device provisioned with this script may share a publicly discoverable Wi-Fi credential, enabling unauthorized hotspot access and lateral access to connected devices. | Generate a unique high-entropy credential per device during an authenticated provisioning flow; do not commit or print it; protect the resulting file with restrictive ownership/mode; test that two devices receive different credentials and unauthenticated clients cannot join. | OPEN. Existing deployed devices may retain the shared credential until separately remediated; deployment scope is NOT ASSESSED. |
| VERTIGO-OPS-002 | HIGH / High | `scripts/self_update.sh` clones the mutable `main` branch and replaces `/boot/vertigo`; the current updater validates required files and shell syntax but does not verify a signed release or trusted immutable digest. | A compromised repository/account or branch could distribute arbitrary privileged provisioning scripts to devices. Rollback only occurs for the immediate failed move, not for a bad update that passes syntax checks. | Update only from an approved immutable tag/commit; verify signed release metadata/artifact using a trust root provisioned out-of-band; stage, perform device-specific health checks, retain last-known-good release and support explicit rollback. Test tampered artifact rejection, wrong signer rejection, interrupted install recovery and post-install health failure rollback. | OPEN. No deployed updater execution or device inventory inspected. |
| VERTIGO-OPS-003 | MEDIUM / High | `start.sh` installs a user crontab entry for a root-invoked startup script, copies the source tree into `/boot/vertigo`, and later invokes multiple privileged scripts without global fail-fast handling. | Partial provisioning can leave a device in an inconsistent network/boot state while later steps continue. Repeated runs may accumulate or preserve unexpected scheduled behavior. | Make provisioning idempotent; validate prerequisites and target OS first; use explicit error handling and transactional phases; inspect and reconcile existing cron entries; provide a dry-run and rollback. Test repeated execution, failure injection at each phase and clean uninstall. | OPEN. Runtime behavior on current Raspberry Pi OS NOT ASSESSED. |
| VERTIGO-SEC-003 | MEDIUM / High | `enable raspi feature.bat` copies scripts to a fixed SMB administrative share and a removable drive without verifying the target identity or integrity. | A wrong or compromised destination could receive provisioning code or a device could execute stale/modified copies. | Validate target identity and permissions, use authenticated transfer, verify signed/hash-manifested release contents and fail closed on mismatch. Test wrong-share, disconnected-share and tampered-file cases. | OPEN. Share ACLs and endpoint protections NOT ASSESSED. |

### Existing safeguards and limitations

- The shell-validation workflow has repository-wide Bash syntax checks, read-only GitHub token permissions, concurrency control and a SHA-pinned checkout action.
- It checks updater invariants, but these grep-based assertions do not establish runtime safety, authenticity of update content, or rollback after a bad-but-syntactically-valid release.
- README correctly warns that the 2021 provisioning implementation is not validated for current Raspberry Pi OS and that automatic updates are not enabled by default.
- `scripts/self_update.sh` uses staging and a backup directory for its replacement operation, but it deletes the backup immediately after a successful move without an application/device health gate.
- The checked-in hotspot script includes a static credential. The literal value is intentionally not repeated in this roadmap.
- The repository's exact supported OS/device matrix, deployed device count, live Wi-Fi credential reuse, cron state, SMB permissions and current device exposure remain NOT ASSESSED.

### Standards and verification mapping

- NIST SSDF 1.1: PO.1/PO.3 (security requirements and toolchain), PS.1/PS.2 (protect software and release integrity), PW.4/PW.7 (secure implementation and review), RV.1 (vulnerability response).
- CWE: CWE-798 (hard-coded credentials), CWE-494 (download of code without integrity/authenticity verification), CWE-693 (protection mechanism failure), CWE-703 (improper check/handling of exceptional conditions).
- SLSA / OpenSSF: immutable source reference, verified provenance, protected release workflow and dependency/repository health evidence.
- CIS/platform guidance: apply the Raspberry Pi OS/Debian host baseline and systemd/network service hardening only after the supported OS release is defined.
- OWASP ASVS is not directly applicable to the inspected shell/device provisioning surface; do not assign a web/API verification level unless a web/API component is identified.

### Release gate additions

Do not enable unattended update or production provisioning until: unique device credentials are generated; update authenticity is verified against an out-of-band trust root; supported Raspberry Pi OS versions are tested; provisioning is idempotent and failure-safe; a bad update is automatically rolled back after health-check failure; and device recovery is rehearsed. Required evidence includes automated shell tests plus a hardware test report on each supported OS/device combination.

### Review log

| Date | Review | Result |
|---|---|---|
| 2026-12-15 | Targeted scripts, updater, Windows helper and CI review | Four findings recorded; no tests/device validation performed; all findings remain open |


### Installation and update follow-up — 2026-12-25

VERTIGO-OPS-002 remains **OPEN**: updater now defaults to check-only, requires an approved exact SHA for apply, refuses non-Git migrations, stages on the target filesystem, and retains previous copy. Signed provenance, health-based automatic rollback and hardware OS validation remain dependencies. Acceptance: wrong SHA/dirty and non-Git target refused; staging copy failure leaves target intact; successful replacement retains rollback; health failure recovery rehearsed. Source implementation only, no hardware test.

VERTIGO-OPS-003 remains **OPEN**: PyQt and OS package helpers now fail on package-manager errors; removed duplicated metadata update and misleading reboot claim. The legacy start/hotspot orchestration is not production-ready: it assumes legacy boot/home paths, mutates network/cron and contains accidental command-like directory-listing text. Hotspot uses a fixed credential, non-idempotent configuration edits and moves/deletes setup files. Do not deploy before supported OS selection, unique credential setup, backups, idempotence, failure injection and physical recovery tests. Reviewer: maintenance, 2026-12-25.

Verification evidence: [Shell validation #17](https://github.com/binesheb/vertigo/actions/runs/51782357732) succeeded on code commit `9a26564eb855abbd790003ae34444a19e2870107` (Bash syntax and existing updater invariants only). Neither the updater apply path nor any package/network/boot mutation was executed. Hardware qualification and VERTIGO-OPS-002/003 remain OPEN.
