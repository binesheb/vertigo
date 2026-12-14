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
