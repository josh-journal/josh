Testing the editorial workflow
==============================

This is a test environment, not an open journal or an official submission
service. Two modes are available: ``simulated`` uses local test identities and
issues; ``integrated`` uses ORCID Sandbox and explicitly configured GitHub test
repositories. The normal application defaults to ``off``.

Local simulated trial
---------------------

With Docker running, from the repository root:

.. code-block:: sh

   JOSH_PORT=3002 docker compose -p josh-trial -f compose.yaml -f compose.trial.yaml up --build

Visit http://localhost:3002 and enter ``trial`` / ``trial`` in the browser's
access prompt. These are shared, intentionally weak credentials **only for
local use**. The app binds to localhost. Choose **Test author**, submit a test
paper, then log out and choose **Test editor**. From the incoming dashboard,
open the paper, start pre-review, then start review with a test reviewer handle.
The links point to local simulated issues. PostgreSQL and Elasticsearch data
persist in the separate ``josh-trial`` Compose project's volumes.

Press Ctrl+C and run:

.. code-block:: sh

   docker compose -p josh-trial -f compose.yaml -f compose.trial.yaml down

Do not add ``-v`` unless you explicitly want to delete that project's data.
The regular Compose environment and its volumes are separate.

Integrated trial
----------------

This mode can create **real GitHub issues**. Use a dedicated test organization,
two distinct disposable repositories and a least-privilege token with access
only to those resources. Do not use production or upstream credentials, teams,
repositories, databases, Redis or Elasticsearch. The repository name check
is a guardrail, not proof that resources are safe.

Set these variables in the local shell or the hosting provider's secret manager:

* ``JOSH_TRIAL_MODE=integrated``.
* ``ORCID_KEY`` and ``ORCID_SECRET``: credentials registered with ORCID Sandbox,
  with the app callback URL ``<site URL>/auth/orcid/callback``.
* ``GH_TOKEN``: a restricted token for the test organization.
* ``JOSH_TRIAL_REVIEWS_REPOSITORY`` and ``JOSH_TRIAL_PAPERS_REPOSITORY``:
  distinct ``owner/repository`` names. Each repository name must contain a
  separated ``test``, ``testing``, ``staging`` or ``sandbox`` component.
* ``JOSH_TRIAL_EDITOR_TEAM_ID``: numeric ID of the test organization's editor
  team; the token must be able to read its members.
* ``JOSH_TRIAL_EDITOR_ORCID``: the sandbox ORCID identifier for the test editor.
* ``JOSH_TRIAL_EDITOR_LOGIN``: the editor's test GitHub username.

Locally, run the same Compose command as above with these variables exported.
The default site URL is ``http://localhost:3002`` when ``JOSH_PORT=3002``.
Register the exact callback supported by your Sandbox application. The editor
record is created when the configured sandbox ORCID account signs in. The
simulated login buttons are unavailable in integrated mode.

The Sandbox authorization redirect is covered by an automated test, but a real
ORCID login, GitHub integration and complete workflow have not been verified
with actual test credentials.

Bot component and manuscript compiler checks
--------------------------------------------

On 2026-12-10, four Buffy responder specs from upstream commit
``99787a1ca9a46d6c3d7bf5f6660340585a656634`` ran in a local container with
network disabled and a read-only source checkout: **47 examples, zero
failures**. They exercise editor assignment, reviewer checklists, starting
review and requesting a compilation workflow with mocked GitHub responses.
They do not validate JOSH configuration, a real webhook or an end-to-end
editorial process. The tested upstream start-review responder checks for at
least one reviewer, not the two independent reviews required by JOSH; an
editor must ensure the second review is completed and the final JOSH workflow
must enforce or explicitly verify this before acceptance.

The four earlier draft manuscript templates (since replaced by the single
hardware paper template, which has not yet been retested) were tested with synthetic metadata and
a synthetic BibTeX citation using ``openjournals/inara:1.4.0`` on
``linux/amd64``, with networking disabled. Each produced a readable PDF and
parseable JATS XML containing the test title, author, three tags and one
reference. This is a compatibility check, not an editorial review or JATS
schema validation. It used the upstream ``joss`` configuration: outputs
contained JOSS branding and ISSN, ``article-type="other"`` rather than
the proposed JOSH contribution type, and an empty corresponding-author email
element. The JOSH-specific renderer, journal metadata, article types,
consented contact handling and deposit workflow remain to be implemented and
verified. **Do not publish these upstream test outputs as JOSH articles.**

To repeat a compiler smoke test, first copy a completed synthetic ``paper.md``
and its ``paper.bib`` into a dedicated scratch directory and run from that
directory:

.. code-block:: sh

   docker run --rm --platform linux/amd64 --network none \
     -v "$PWD:/data" openjournals/inara:1.4.0 -l -o pdf,jats /data/paper.md

This writes ``paper.pdf``, logs and ``jats/`` into that directory and may
overwrite files with those names. Never run it in a directory containing
valuable files. The image is upstream Open Journals software, not a JOSH
publication service.

Preparing a restricted web staging service
-------------------------------------------

The repository's single ``Dockerfile`` (default ``production`` target) can
serve as a hosted staging image: it precompiles assets and its start script
validates secrets, prepares the database, initializes the search index if
needed and listens on ``PORT`` (default 3000). For staging, always set
``JOSH_TRIAL_MODE``; the image itself does not enforce it. No hosted staging
deployment has been made. Before deploying, provision isolated
PostgreSQL, Redis and Elasticsearch services and verify network access, TLS,
backups and provider compatibility. Do not expose local Compose services to the
internet or point staging at production resources. Search indexes and trial
data must be independent of other environments.

In the service's secret manager configure:

* ``JOSH_TRIAL_MODE=simulated`` initially.
* ``JOSH_TRIAL_USERNAME`` and ``JOSH_TRIAL_PASSWORD`` with unique credentials;
  the password must have at least 16 characters. These protect the site with
  HTTP Basic authentication and must never be the local ``trial`` credentials.
* ``SECRET_KEY_BASE``: a securely generated Rails secret, kept private and
  stable across restarts. Generate one with ``bin/rails secret``.
* ``JOSH_TRIAL_DATABASE_URL``: the URL of the dedicated PostgreSQL database.
  Do not set ``DATABASE_URL`` in the web service.
* ``REDIS_URL`` and ``ELASTICSEARCH_URL`` for the dedicated services.
* ``JOSH_SITE_URL``: the exact HTTPS origin of the staging service, matching
  the incoming host. TLS termination must be configured on the trusted proxy.
* For integrated mode, additionally configure the Sandbox and test GitHub
  variables listed above.

Set the Dockerfile path to ``Dockerfile``. The database server must already
exist; the start script creates or migrates the schema. The app enforces HTTPS and protects assets and
pages with HTTP Basic; any hosting health check must support that protection
or use an appropriate network-level check. After deployment, verify access
control, redirects, assets, migration, search and backups before sharing it.
Do not publish secrets in the repository or deployment logs.

Staging deployment (integrated)
-------------------------------

``compose.portainer.trial.yaml`` deploys a complete staging environment as a
separate stack: the site, its own PostgreSQL, Redis and Elasticsearch, a
staging editorial bot (``buffy``, ``buffy-worker``) and a separate Cloudflare
tunnel. Variables are listed in ``.env.staging.example``.

.. code-block:: text

   staging.josh-journal.online      -> http://app:3000    (HTTP Basic)
   bot-staging.josh-journal.online  -> http://buffy:3000  (webhooks only)

   josh-test-reviews  --webhook-->  site /dispatch      (GH_SECRET)
                      --webhook-->  bot  /dispatch      (BUFFY_GH_SECRET_TOKEN)
   bot  --bot API (BOT_SECRET)-->  site /papers/api_*
   bot  --workflow dispatch-->     josh-test-papers draft-paper.yml

Prerequisites:

1. **Test repositories.** ``josh-journal/josh-test-reviews`` (copy of
   ``josh-reviews``: issue templates, ``.buffy/templates``, labels) and
   ``josh-journal/josh-test-papers`` (copy of ``josh-papers``, with the
   variables ``INARA_IMAGE`` and ``REVIEWS_REPO=josh-journal/josh-test-reviews``
   and the secret ``BOT_TOKEN``). The bot account needs Admin on the first and
   Write on the second.
2. **Editors team.** A team ``staging-editors`` containing the test editor;
   its numeric id goes in ``JOSH_TRIAL_EDITOR_TEAM_ID``.
3. **Token.** A fine-grained token of the bot account limited to the two test
   repositories: Issues and Actions read and write, Contents read, and
   organization Members read. It is used as ``GH_TOKEN`` by the site and the
   staging bot, and as ``BOT_TOKEN`` in ``josh-test-papers``.
4. **ORCID.** A public API client with the redirect URI
   ``https://staging.josh-journal.online/auth/orcid/callback``. Either register
   it on production ORCID (*Developer tools* of any ORCID account) and set
   ``JOSH_TRIAL_ORCID_SANDBOX=false``, or use ORCID Sandbox (the default),
   which only verifies ``@mailinator.com`` addresses and may reject them as
   disposable. Only the ``/authenticate`` scope is requested in either case.
5. **Tunnel.** A second tunnel with the two routes above.

Then create the stack (``-p josh-staging``), add the two webhooks to
``josh-test-reviews`` (events *Issues* and *Issue comments*) and sign in with
the configured ORCID Sandbox account: it becomes the first editor.

The staging bot runs the production configuration of the fork with
``BUFFY_EDITORS_TEAM_ID``, ``BUFFY_PAPERS_REPO`` and ``BUFFY_JOSH_API_URL``
set, which also enables the website responders: ``start review`` (opens the
review issue through the site; it requires an editor and two reviewers),
``assign ... as editor`` and ``reject`` update the site.

Limitations
-----------

In the simulated mode only the submission, pre-review and review-start flow is
simulated, not the editorial bot; bot APIs and GitHub webhooks are disabled.
The integrated mode accepts GitHub webhooks and the bot API (authenticated by
``GH_SECRET`` and ``BOT_SECRET``, exempt from HTTP Basic) so that the staging
bot can be tested. In both modes deposits, retractions, editor onboarding and
PDF redirects are disabled; email delivery is disabled in
staging and simulated submissions. DOI deposit, JOSH-specific Inara and Buffy
integration, notifications, and the full review lifecycle are not verified.
The isolated component checks above do not change this. Do not use this setup as
production or rely on it for confidential or irreplaceable submissions.

The pilot form does not capture contribution type, critical reviews or associated hardware as
separate fields and does not check the proposed six-month public history. It
currently expects a Git repository; the editorial draft permits equivalent
public platforms without requiring a Git workflow, and reviews are exempt
from the six-month repository-age proposal. The checklist is a draft,
not an automated eligibility decision. A confidential disclosure route has
not been established; do not enter sensitive information into test forms or
public issues.

Inherited scheduled editorial emails, branch cleanup and Portico deposits are
blocked in trial mode. See :doc:`operations` for local backup and restore
verification and the remaining operational prerequisites.
