# Deployment Plan: Editorial Workflow

**Status:** Plan, 2026-12-11. Items marked *verify* must be checked against the
upstream source before implementation.

This plan covers what remains to turn the public pre-launch website into a
working JOSS-style editorial platform: the editorial bot (Buffy), manuscript
compilation (Inara), the review and papers repositories, identifiers and
operations. It does not replace the editorial prerequisites in
[journal status](../about/status.md): no real submission should be opened
until policies, the editorial team and a confidential channel exist.

## 1. Where we are

Phase A is complete:

- `https://josh-journal.online` is live as a single Portainer stack (`josh`):
  Rails, PostgreSQL with daily dumps, Redis, Elasticsearch and a Cloudflare
  Tunnel. No inbound port is open. See [deployment](portainer.rst).
- Submissions are closed; **Get involved** links to a Google Form;
  `contact@josh-journal.online` is forwarded with Cloudflare Email Routing.
- Documentation is published at `https://josh-journal.github.io/josh/`.
- A simulated trial mode (submission → pre-review → review start) exists and is
  tested; the integrated mode (ORCID Sandbox and GitHub test repositories) is
  tested only without real credentials.

## 2. Target architecture

```text
                         GitHub (josh-journal organization)
   ┌───────────────────────────────────────────────────────────────────┐
   │ josh-reviews   public pre-review/review issues, reviewer checklist │
   │   │  webhooks (issues, issue comments)                             │
   │   │                                                                │
   │ josh-papers    Actions: draft-paper / accept (run Inara image)     │
   │                outputs: PDF, JATS, Crossref XML → GitHub Pages     │
   │ inara (fork)   JOSH templates → image ghcr.io/josh-journal/inara   │
   │ buffy (fork)   JOSH bot configuration                              │
   │ team "editors" · bot account (e.g. josh-editorialbot)              │
   └───────────────────────────────────────────────────────────────────┘
          │ webhooks over HTTPS                     ▲ API (bot token)
          ▼                                         │
   Cloudflare ── tunnel ──► Portainer stack "josh" on the server
     josh-journal.online/dispatch  ──► app            (Rails website)
     bot.josh-journal.online/dispatch ──► buffy       (Sinatra web)
                                         buffy-worker (Sidekiq)
                                         db, db-backup, redis, elasticsearch
                                         scheduler    (cron for rake tasks)
```

Inara does **not** run on the server: Buffy dispatches a GitHub Actions
workflow in `josh-papers`, which runs the Inara image.

## 3. Phases

Each phase ends with a verification step. Phases B1–B3 are first exercised in
the **integrated trial** with test repositories, then repeated for production.

### B0. Accounts, repositories and decisions (manual, prerequisite)

| Item | Detail | Owner |
|---|---|---|
| Bot account | A dedicated GitHub user, e.g. `josh-editorialbot`, with 2FA and a recovery email you control. Add it to the organization with admin rights on the review repository. | Maintainer |
| Bot token | Personal access token for the bot. Buffy documents at least `public_repo`, `repo:invite`, `read:org`, `read:user`; the JOSS guide also asks for `admin:org` to invite editors. Grant the minimum that works and record it. | Maintainer |
| Repositories | `josh-reviews` (public, issues on), `josh-papers` (public, Pages on); test twins `josh-test-reviews` and `josh-test-papers` for the trial. | Maintainer |
| Editors team | Team `editors` in the organization; record its numeric ID. | Maintainer |
| ORCID | Sandbox credentials first; production public API credentials with redirect URI `https://josh-journal.online/auth/orcid/callback`. | Maintainer |
| Sender email | A transactional service with the domain authenticated (SPF/DKIM in Cloudflare DNS), sending from e.g. `no-reply@josh-journal.online`. The JOSS guide asks for a sender on a domain you control. | Maintainer |
| Decisions | DOI provider, ISSN/publisher, article types for the pilot, two-reviewer enforcement (see B2). | Editorial board |

### B1. Connect the website to GitHub and ORCID

1. Set `config/repository.yml` (reviews repository → papers repository and
   `editor_team_id`) and in `settings-production.yml`: `reviews`,
   `papers_repo`, `papers_html_url`, `bot_username`, `editor_email`,
   `noreply_email`.
2. Add secrets to the stack `.env`: `GH_TOKEN` (bot token), `GH_SECRET`
   (webhook secret), `BOT_SECRET` (shared with Buffy), `ORCID_KEY`,
   `ORCID_SECRET`, SMTP variables. Compose passes them to `app`.
3. Webhook on `josh-reviews`: payload URL
   `https://josh-journal.online/dispatch`, `application/json`, secret
   `GH_SECRET`; events as in the JOSS guide (*verify* whether issues and issue
   comments suffice).
4. Create the first admin/editor records (Rails console in the `app`
   container) and run `searchkick:reindex:all` if needed.
5. Security: the inherited webhook check uses HMAC SHA-1
   (`X-Hub-Signature`); move to SHA-256 (`X-Hub-Signature-256`).

*Verify:* ORCID login, editor dashboard, a test submission (trial stack with
submissions open) creating a pre-review issue in `josh-test-reviews`.

### B2. Buffy (editorial bot)

*Status (2026-12-11):* pilot configuration implemented. The
`josh-journal/buffy` fork holds the JOSH settings and publishes
`ghcr.io/josh-journal/buffy:main`; the stack runs `buffy` and `buffy-worker`
(see [deployment](portainer.rst), section 8). Still open: the website-API
responders (start review, accept) and a check on completed checklists before
acceptance (the pilot `accept` command only requires two reviewers in the
header).

1. Fork `openjournals/buffy` to `josh-journal/buffy`; pin the upstream commit in
   `UPSTREAM.md`.
2. Write `config/settings-production.yml` for JOSH. Start from the JOSS
   configuration and keep only what the pilot needs:
   - help, hello, assign/unassign editor, add/remove reviewers, invitations;
   - **reviewer checklist** using a JOSH hardware template stored in
     `josh-reviews` (built from the [review criteria](../reviewers/review-criteria.md) and
     the three evidence levels), kept short and checkable;
   - start review, set version, set archive (Zenodo DOI), check references;
   - `generate pdf` → `github_action` responder dispatching
     `draft-paper.yml` in `josh-papers` with `branch`, `target-repository`,
     `issue_id` from the issue;
   - recommend-accept / accept → `josh-papers` accept workflow and the website
     API (`BOT_SECRET`);
   - disable responders that assume software (e.g. `cloc` repository checks)
     or replace them with hardware-relevant checks.
3. **Two independent reviewers.** Upstream start-review accepts one reviewer.
   Add a check before acceptance (custom responder or a condition in
   recommend-accept) so a submission cannot be accepted with fewer than two
   completed checklists.
4. Containerize: add a `Dockerfile` to the fork if upstream has none
   (*verify*) and two services in the `josh` stack:

   ```yaml
   buffy:         # web (Sinatra/Puma), networks: frontend + backend
   buffy-worker:  # Sidekiq, network: backend + outbound GitHub access
   # env: RACK_ENV=production, BUFFY_BOT_GH_USER, BUFFY_GH_ACCESS_TOKEN,
   #      BUFFY_GH_SECRET_TOKEN, JOSS_API_KEY (= BOT_SECRET),
   #      REDIS_URL=redis://redis:6379/2
   ```

   The worker needs outbound Internet (GitHub API), so it cannot sit only on the
   `internal` backend network.
5. Tunnel route `bot.josh-journal.online` → `http://buffy:<port>`; webhook on
   `josh-reviews` → `https://bot.josh-journal.online/dispatch`, secret
   `BUFFY_GH_SECRET_TOKEN`, events *issues* and *issue comments*.

*Verify* in `josh-test-reviews`: `@josh-editorialbot help`, assign editor,
add two reviewers, start review, checklist creation, `generate pdf`.

### B3. Inara and the papers repository

1. Fork `openjournals/inara` to `josh-journal/inara`. Add a `josh` journal
   profile: LaTeX/HTML templates, JOSH logo and colours, journal name, empty
   ISSN/DOI prefix until assigned, and the `contact_email` handling decided in
   [preparing your paper](../authors/preparing-your-paper.md). JOSH has a single
   article type (hardware paper, decided 2026-12-12); set it as the article
   type instead of upstream's `other`.
2. Build and publish the image to `ghcr.io/josh-journal/inara` from a workflow
   in the fork; pin tags.
3. In `josh-papers`, add workflows (adapted from `openjournals/joss-papers`,
   *verify* current names):
   - `draft-paper.yml`: checks out the submitted repository and branch, runs
     the JOSH Inara image, uploads the draft PDF and comments the link in the
     review issue;
   - accept workflow: production PDF, JATS, Crossref XML and CFF, committed to
     `josh-papers` and served with GitHub Pages
     (`https://josh-journal.github.io/josh-papers/` or a custom subdomain).
4. Test with the [hardware paper template](../authors/paper-template.md) and at least one
   real pilot paper. Never publish outputs with JOSS branding or ISSN.

### B4. Identifiers, archiving and indexing

- **DOIs:** choose between Crossref membership (annual fee plus per-DOI fees;
  enables reference deposits and is what JOSS uses) and an alternative. Until
  decided, keep `doi_prefix` empty: the DOI routes stay disabled.
- **Artifact archive:** require a Zenodo (or equivalent) DOI of the reviewed
  release before acceptance (Buffy `set archive`).
- **ISSN:** requires a publisher and a publication record; apply once the
  first articles exist (*verify* national ISSN centre requirements).
- Portico deposit stays disabled (`portico:deposit` is Open Journals-specific).
- Later: DOAJ and Scopus requirements in [policies](../about/ethics.md).

### B5. Operations

| Area | Action |
|---|---|
| Scheduler | Add a `scheduler` service (cron, e.g. supercronic) running the rake tasks that are actually wanted; disable JOSS-specific ones until editorial policy defines them. Guard against duplicate runs. |
| Email | Transactional SMTP with SPF/DKIM/DMARC records in Cloudflare; test deliverability. |
| Backups | Copy `db_backups` off the server (e.g. rclone to cloud storage) daily; quarterly restore test into a separate database. |
| Monitoring | External uptime check on the site and `/dispatch` endpoints; alert on unhealthy containers and failed backups. |
| Error reporting | Optional Honeybadger (supported by the app) or log review. |
| Updates | Monthly upstream review of JOSS, Buffy and Inara; pin image versions; update `cloudflared` deliberately. |
| Access | Restrict Portainer; consider Cloudflare Access for admin routes. |
| Resources | Buffy web + worker add roughly 0.5–1 GB of RAM to the current stack (*verify* on the host). |

### B6. End-to-end pilot

1. Run the full flow in the **integrated trial** (test repositories, ORCID
   Sandbox): submit → pre-review → editor assignment → two reviewers →
   checklists → draft PDF → revisions → accept → published record.
2. Fix gaps, then configure production (B1–B3 with the real repositories).
3. Open submissions **only to invited pilot authors**, with the editorial
   prerequisites met, and measure time per stage as in the
   [editorial workflow](../editors/workflow.md).

## 4. Order and dependencies

```text
B0 accounts/repos ─┬─► B1 website ↔ GitHub/ORCID ─┐
                   ├─► B2 Buffy ──────────────────┼─► B6 pilot (trial) ─► production
                   └─► B3 Inara + josh-papers ─────┘
B4 identifiers: decide early, needed before the first acceptance
B5 operations: email before B1; backups/monitoring before real submissions
```

## 5. Open decisions

| Decision | Options | Needed by |
|---|---|---|
| DOI provider | Crossref membership / alternative | First acceptance |
| Publisher and ISSN | Host institution, association or independent | Indexing |
| Pilot article types | Decided 2026-12-12: hardware paper only | — |
| Two-reviewer enforcement | Custom Buffy responder / manual editor check | B2 |
| Reviewer checklist length | Short checkbox list vs full framework | B2 |
| Transactional email service | Any provider with domain authentication | B1 |
| Papers site URL | `josh-journal.github.io/josh-papers` or subdomain | B3 |
