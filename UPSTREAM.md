# Upstream audit and synchronization

Audit snapshot: 2026-12-09. Commit pins below identify the `main` heads checked on this date; re-check them before using this file as a deployment lock.

## Repositories and licences

| Component | Source | Checked `main` commit | Licence |
| --- | --- | --- | --- |
| JOSS website (fork base) | <https://github.com/openjournals/joss> | [`2e81d51f6579593ca8e859158173b82f1938f563`](https://github.com/openjournals/joss/commit/2e81d51f6579593ca8e859158173b82f1938f563) | MIT; preserve the upstream `LICENSE` and notices |
| Buffy editorial bot | <https://github.com/openjournals/buffy> | [`99787a1ca9a46d6c3d7bf5f6660340585a656634`](https://github.com/openjournals/buffy/commit/99787a1ca9a46d6c3d7bf5f6660340585a656634) | MIT |
| Inara manuscript tooling | <https://github.com/openjournals/inara> | [`0769697dcf028a0bf876a188f20ac3ff9ff46bb1`](https://github.com/openjournals/inara/commit/0769697dcf028a0bf876a188f20ac3ff9ff46bb1) | MIT |

The JOSH GitHub repository is a GitHub fork whose parent is `openjournals/joss`. Its `main` and the checked JOSS `main` were both at `2e81d51f6579593ca8e859158173b82f1938f563`. Locally, `origin` points to `josh-journal/josh`, `upstream` points to `openjournals/joss`, and `main` tracks `origin/main`.

The website's repository contains one tag (`pre-2026-submission`) and the `main` branch; the local checkout also has upstream topic branches under `origin`. No Buffy or Inara source checkout/remotes are configured in this repository.

The public GitHub organization currently lists `josh` and `josh-governance`. The `josh` repository is public; Issues were enabled on 2026-12-10. The repository description is “The Journal of Open Source Hardware.” No public `josh-reviews` or `josh-papers` repository was found in the organization listing. The governance pack marks JOSH's name, policies, and framework as drafts for consultation; do not treat them as approved operating policy.

## Local application snapshot

- Ruby requirement: 3.4.12 (`.ruby-version`, `Gemfile`); Rails 7.2.4.
- Search: Searchkick 5.5.2 with Elasticsearch 7.13.3 in the lockfile; the CI workflow currently provisions Elasticsearch 9, so compatibility must be verified rather than assumed.
- Database: PostgreSQL (`pg` 1.4.6).
- Redis: Redis 5.4.1 for Action Cable.
- Background work: the JOSS install guide describes scheduled Rake jobs for editor reminders; production scheduler choice is not portable without selecting a host.
- Other integrations in the inherited application include GitHub OAuth/API and webhooks, ORCID OAuth, SMTP email, and optional Honeybadger reporting.

Known environment variable names referenced by the application or its install guide include `DATABASE_URL`, `ELASTICSEARCH_URL`, `REDIS_URL`, `GH_TOKEN`, `GH_SECRET`, `BOT_SECRET`, `ORCID_KEY`, `ORCID_SECRET`, and `SENDGRID_API`. GitHub API credentials and optional error-reporting configuration also need verification against the selected deployment setup. Do not put secret values in this file or commit them. The install guide refers to an `app.json` for the full variable list, but no `app.json` is present in this checkout.

## JOSH identity cleanup

The repository identity cleanup preserves the upstream history and license. The website, settings, documentation landing page, navigation, and repository links identify JOSH as an independent initiative; JOSS editorial guidance, sponsorship claims, editor/demo seeds, and profile photos have been removed from the current tree. At the user's request and with their stated authorization, the JOSS emblem from `app/assets/images/logo_medium.png` at the pinned upstream commit has been adapted to yellow as `app/assets/images/josh-logo.png`; this does not imply affiliation. The public site says submissions are closed, the DOI prefix and review repository are unset, and the repository-level editor/review configuration is intentionally empty until those services exist.

The code license and upstream notices are retained. The test environment still contains JOSS settings, DOI examples, and recorded GitHub fixtures because the inherited suite depends on them; these are test data only and must not be used by development or production. The cleanup has not changed any external GitHub repository, deployed service, or database. Development/test database names in `config/database.yml` now use `josh_*`; any prior local JOSS database is left untouched.

After the identity changes, the full test suite passed: **595 examples, 0 failures**. A Rack/RSpec deprecation warning remains for `:unprocessable_entity`.

## Baseline status

The available system Ruby is 2.6.10, while the repository requires Ruby 3.4.12; the lockfile requires Bundler 4.0.6. With user approval, the exact Ruby 3.4.12 runtime, Bundler 4.0.6, PostgreSQL 13, Redis 7, and Elasticsearch 9 were provisioned in Docker. The unchanged upstream test suite completed successfully: **593 examples, 0 failures**. One non-fatal Rack/RSpec deprecation warning remains for `:unprocessable_entity`.

The unchanged development app also booted with a local PostgreSQL database and returned **HTTP 200** from `/`. No identity, source, schema, or production configuration changes were made before these checks.

The first test attempt was misconfigured: Elasticsearch used host port 9201, while the existing VCR setup excludes Elasticsearch requests only on port 9200. The successful run used a private Docker network and the service URL `http://elasticsearch:9200`; PostgreSQL was supplied through `DATABASE_URL`. Do not interpret the initial setup error as an application regression. The GitHub Actions workflow is useful as a reference but does not replace this local baseline.

To reproduce the test baseline, start PostgreSQL 13, Redis 7, and Elasticsearch 9 on one private Docker network, with service aliases `postgres`, `redis`, and `elasticsearch`. Then run the repository mounted in `ruby:3.4.12-trixie` with a persistent Bundler volume and these test settings:

```text
RAILS_ENV=test
DATABASE_URL=postgresql://postgres:<local-only-password>@postgres:5432/josh_test
ELASTICSEARCH_URL=http://elasticsearch:9200
GH_SECRET=<throwaway-test-value>
```

Install Bundler 4.0.6 and run:

```sh
bundle _4.0.6_ install --jobs 4 --retry 2
bin/rails db:create
bin/rails db:schema:load
bin/rails spec
```

These are local-only values and must not be reused for a deployed environment. No GitHub, ORCID, SMTP, or production secrets were used for this test run.

The JOSS install guide is at <https://joss.readthedocs.io/en/latest/installing.html>. Buffy deployment/configuration documentation is at <https://buffy.readthedocs.io/en/latest/>. The Inara Read the Docs URL checked during this audit returned 404; use the repository README and release/changelog as the source until a working documentation URL is confirmed.

The current Inara README limits `JOURNAL` to `joss`, `jose`, or `resciencec`; it does not list JOSH. Do not send JOSH manuscripts through the JOSS rendering profile. P2 needs an explicit compatibility decision and a JOSH-capable Inara build or another approved compilation path.

At the pinned Inara commit, the README documents `paper.md` input and PDF, HTML, JATS, Crossref XML, CFF and preprint outputs; its Dockerfile defaults to `JOURNAL=joss` and uses Pandoc/LaTeX. A JOSH-capable fork or alternative must define its own templates, metadata and publishing identifiers, then validate rendering, licensing, citations, accessible output and reproducible builds with representative hardware manuscripts. This inspection is not a compilation test; editorial and publishing decisions remain open.

## Hosting

Heroku and Render were evaluated earlier as hosted options; neither has been deployed. The selected path is self-hosting: a single Docker Compose stack (`compose.portainer.production.yaml`) managed by Portainer on a Linux server, exposed only through a Cloudflare Tunnel for the domain `josh-journal.online`, with no inbound ports opened. All images are built from the single `Dockerfile`. See [docs/developers/portainer.rst](docs/developers/portainer.rst).

Buffy and Inara are not part of the current stack. Buffy will be added as additional services in the same stack once the reviews repository and bot account exist; Inara runs from GitHub Actions in the papers repository, not on the server.

## Upstream synchronization

1. Keep `origin` as the JOSH fork and `upstream` as `https://github.com/openjournals/joss.git`.
2. Before syncing, fetch both remotes and inspect the divergence; do not force-push or rewrite the inherited history.
3. Perform each upstream merge on a dedicated branch, review conflicts and JOSS changes for JOSH impact, then run the agreed test suite before opening a PR into JOSH `main`.
4. Preserve upstream license/copyright notices and record the resulting upstream SHA in this file after each sync.
5. Treat Buffy and Inara as separate upstream components: pin/version them independently and review their licences and release notes before adopting updates.

## Related audit references

- JOSS source: <https://github.com/openjournals/joss>
- JOSS install/deployment guide: <https://joss.readthedocs.io/en/latest/installing.html>
- Buffy source and docs: <https://github.com/openjournals/buffy>, <https://buffy.readthedocs.io/en/latest/>
- Inara source: <https://github.com/openjournals/inara>
