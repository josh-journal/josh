# Roadmap — josh (web application)

## Purpose
Independent JOSH web application based on a fork of `openjournals/joss`.

## Execution status (2026-12-09)

Status legend: `[x]` complete, `[~]` in progress, `[!]` blocked pending a prerequisite or decision, `[ ]` not started.

The GitHub fork and upstream remote are correctly configured, and the fork's `main` was byte-for-byte at the checked JOSS `main` commit. The unchanged fork's baseline passed before adaptation. The public site presents JOSH as independent; inherited editorial content was removed and, at the user's request and with their stated authorization, the upstream emblem was adapted to yellow. The application code, history, and license are retained. After the initial adaptation, the full suite passed (595 examples, 0 failures). No remote or deployed data has been changed.

The upstream audit and tested baseline are recorded in [UPSTREAM.md](./UPSTREAM.md). Before any application changes, the unchanged fork ran on Ruby 3.4.12 with its local services: the home page returned HTTP 200 and the full suite passed (593 examples, 0 failures). The system Ruby is 2.6.10, so reproduce this baseline through the documented Docker setup.

Latest recorded local validation: normal-mode suite passed 610 examples with three trial-mode examples skipped; the simulated and Sandbox redirect examples were run separately. The reorganized documentation and consultation drafts built locally with pinned dependencies, Python 3.11 and warnings treated as errors; the documented Python 3.12 Read the Docs build is not yet verified. No hosted deployment or real ORCID/GitHub integration was tested.

Decisions recorded: use a hybrid hardware metadata model (minimum fields in the form, detailed evidence in the paper/repository). Hosting (updated 2026-12-11): self-hosted single Portainer stack exposed through a Cloudflare Tunnel on the domain `josh-journal.online`, with documentation on GitHub Pages; Heroku and Render are no longer pursued. The foundation-pack charter and policies are consultation drafts, not approved policy. Still needed: production domain/contact details, review/papers repository names, exact hardware criteria and terminology, and deployment credentials. Do not configure production ORCID, webhooks, or credentials until those are settled.

Editorial direction for consultation: include hardware metapapers relevant to research in any discipline, hardware-focused datasets or protocols that demonstrate a substantial improvement to identifiable open hardware or establish its limits of use, and critical reviews of open hardware; ordinary datasets generated with hardware are not sufficient. Actual research use or convincing validation may demonstrate relevance. Designs not yet physically built may be considered with credible evidence and appropriately limited claims. Propose at least six months of public availability for hardware, dataset and protocol repositories, with relevant activity evidenced by means suited to hardware development, not commit counts alone; critical reviews are exempt from this age requirement. Use the OSHWA definition as a reference without requiring certification. The [scope](./docs/scope.md), [review framework](./docs/review_criteria.md), [editor profiles](./docs/editing.md), [draft manuscript templates](./docs/submitting.md#draft-manuscript-templates) and [conflict policy](./docs/COI.md) require consultation, pilot testing and editorial approval; they do not authorize submissions or technical implementation.

On 2026-12-10 the requested manuscript ranges and draft metadata were selected: 750–3,000 words for hardware, datasets and protocols; 1,500–5,000 for reviews. Editorial and host approval and a working confidential channel remain pending. Isolated upstream tests passed for four Buffy responders and compiled synthetic examples from all four templates to PDF and JATS, but did not validate JOSH integration or publication metadata. See [testing](./docs/testing.rst) for the limits, including upstream JOSS branding and the single-reviewer start check.

The remaining platform work (Buffy, Inara, review and papers repositories, identifiers and operations) is planned in [docs/deployment_plan.md](./docs/deployment_plan.md).

## Stage P0 — Upstream audit
- [x] Read current JOSS installation and deployment documentation.
- [x] Inspect repository licence, branches, release tags and dependencies.
- [x] Identify exact current upstream repositories for website, Buffy and Inara.
- [x] Record source URLs, commit SHAs and licence notices in [UPSTREAM.md](./UPSTREAM.md).
- [x] Run upstream locally before modifying it — isolated Docker-based Ruby 3.4.12 app returned HTTP 200; full test suite passed (593 examples, 0 failures).
- [x] Document required services and known secret variable names in [UPSTREAM.md](./UPSTREAM.md); confirm the complete deployment variable list when deployment documentation is selected.

**Acceptance:** met for the unchanged fork; tested versions and reproduction steps are in [UPSTREAM.md](./UPSTREAM.md).

## Stage P1 — Fork and identity
- [x] Fork upstream JOSS application into `josh`.
- [x] Preserve attribution, licence and copyright files.
- [x] Add `UPSTREAM.md` with source pins and sync instructions.
- [x] Remove inherited JOSS policy pages, docs, sponsor links, editorial seeds, editor portraits, and old website links from the repository; the emblem was subsequently adapted to yellow at the user's request.
- [x] State that JOSH is independent of Open Journals; preserve the upstream license, notices, history, and technical test fixtures.
- [x] Disable submissions in development/production and leave the DOI prefix and review repository unconfigured until prerequisites are approved.
- [x] Configure journal title and GitHub links — the title and application link now point to JOSH.
- [x] Set production URL and public contact addresses — `https://josh-journal.online` is live through the Cloudflare Tunnel; `contact@josh-journal.online` is forwarded with Cloudflare Email Routing; Get involved links to an external Google Form.
- [!] Configure GitHub organization, editor team and reviews repository — public org `josh-journal` and repos `josh`/`josh-governance` exist; editor team ID and review/papers repositories are not confirmed. GitHub issues were enabled on 2026-12-10; the fork has no homepage URL.
- [!] Configure ORCID production-site settings only when production URL is settled.

**Acceptance:** partially met. Repository identity/content cleanup is implemented; production domain, contacts, editor team, and review/papers repositories remain prerequisites.

## Stage P2 — Local integration
- [x] Configure PostgreSQL, Redis and search service for local use — Docker Compose starts PostgreSQL 13, Redis 7, Elasticsearch 9 and the Rails app for local development; this is not staging/production configuration.
- [x] Prepare Sphinx documentation and Read the Docs configuration; publication requires importing the repository in a Read the Docs account.
- [x] Publish documentation — published at <https://josh-journal.github.io/josh/> and linked from the application.
- [~] Provide a restricted local trial and prepare a staging image — simulated author submission, pre-review and review issue creation are covered by tests. ORCID Sandbox redirect is tested without real credentials; real sandbox and GitHub integrations, staging hosting and the full bot lifecycle remain unverified. See [testing.rst](./docs/testing.rst).
- [~] Configure background scheduler/jobs — inherited tasks and risks documented; external email, branch cleanup and Portico tasks are blocked in trial mode. A production scheduler and duplicate/missed-run handling remain undecided.
- [!] Connect test GitHub organization and webhook — requires a JOSH test organization/repository and credentials.
- [!] Connect staging Buffy instance — requires a staging deployment and JOSH bot configuration.
- [~] Test submission form and review issue creation — simulated workflow tested; real GitHub test integration remains pending.
- [~] Test editor assignment, status updates and notifications — simulated review start, permissions, invalid inputs and manual state changes are tested; real notifications and complete lifecycle remain pending.
- [~] Test manuscript compilation handoff to Inara — synthetic copies of all four templates compiled locally with upstream Inara 1.4.0, but not through Buffy or a JOSH-specific renderer. Upstream test artifacts are branded JOSS and must not be published as JOSH.
- [~] Test error handling and webhook retries — signed webhook tests cover duplicate comment deliveries and transaction rollback/retry; full delivery ordering, other event types and real GitHub retries still need verification.

**Acceptance:** not met; the simulated author-to-review-start flow is tested, but real integrations and end-to-end bot processing have not been verified.

## Stage P3 — Hardware-specific adaptation
- [x] Decide which hardware metadata belongs in web forms vs paper/repository templates — user selected a hybrid model.
- [~] Define the minimum web fields — proposed for pilot: contribution type (hardware metapaper, hardware-focused dataset, protocol or critical review), research field, versioned release identifier and public contribution repository where applicable; for datasets/protocols, identify the associated open hardware and version. Reviews are exempt from the six-month repository-age screen. Existing form captures version and repository but not these other fields and currently requires a Git repository even for reviews. Detailed CAD/source files, BOM, build instructions, test evidence, safety information, limitations and domain-specific details stay in the paper/repository.
- [!] Add contribution type and associated-hardware fields only where justified — implement only after the pilot validates required fields and their existing metadata path; version and repository are already captured.
- [~] Link hardware review checklist from submission and editor screens — a draft is linked in the trial environment and documented in [hardware-pilot.rst](./docs/hardware-pilot.rst); it needs pilot validation and editorial approval before official use.
- [~] Add clear reproduction-status language — the trial checklist distinguishes “Inspected”, “Executed/tested”, and “Independently reproduced”; validate these distinctions in the pilot and never imply reproduction from inspection alone.
- [x] Avoid deep schema changes until workflow needs are proven.
- [ ] Submit reusable improvements upstream where appropriate.

**Acceptance:** not met; proposed metadata and evidence labels need editorial approval, a checklist, and pilot validation before web implementation.

## Stage P4 — Production readiness
- [x] Select host — self-hosted Portainer stack behind a Cloudflare Tunnel (no inbound ports); see [docs/portainer.rst](./docs/portainer.rst).
- [x] Deploy the public pre-launch site — single `Dockerfile` (non-root runtime) and production stack with daily PostgreSQL dumps, live at `https://josh-journal.online`. A protected simulated trial stack is also available.
- [ ] Separate staging/production and secrets.
- [~] Configure TLS, backups and restore test — production-mode HTTPS redirect tested locally; a disposable PostgreSQL schema and marker were backed up and restored locally. Real hosted TLS, backup retention and recovery tests remain outstanding; see [operations.rst](./docs/operations.rst).
- [ ] Configure monitoring, logs and alerts.
- [~] Review authentication, permissions and webhook security — trial access/role checks and bot secret fail-closed behavior are tested. The inherited webhook parser uses an HMAC SHA-1 signature; broader security review and real integration testing remain outstanding.
- [~] Accessibility check and browser testing — trial checklist was inspected in a browser; missing submission-label associations and the RSS link's accessible name were corrected. A full keyboard, screen-reader and accessibility audit is still needed.
- [~] Document upgrade and rollback — local recovery and upgrade precautions are documented in [operations.rst](./docs/operations.rst); a host-specific production procedure and rehearsal remain pending.
- [!] Arrange at least two maintainers — maintainer identities not supplied.

**Acceptance:** not met; production has not been selected or deployed.

## Stage P5 — Maintenance
- [ ] Monthly upstream review.
- [ ] Dependency and security updates.
- [ ] Quarterly restore test.
- [~] Track upstream divergences — initial pins, fork changes and sync procedure are documented in [UPSTREAM.md](./UPSTREAM.md); ongoing reviews remain to be assigned.
- [ ] Review performance and operational costs.

**Acceptance:** not met; starts after production readiness.
