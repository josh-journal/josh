Deployment with Portainer and Cloudflare Tunnel
===============================================

JOSH runs as **one Portainer stack** on a Docker Standalone host. The stack
contains every service the public site needs, and no host port is opened:
the only way in is an outbound Cloudflare Tunnel.

.. code-block:: text

   Internet ── Cloudflare (josh-journal.online, TLS) ── tunnel ──┐
                                                                 │ outbound only
   Portainer stack "josh"                                        │
   ├── cloudflared      (frontend network) ◄──────────────────────┘
   ├── app              Rails website (frontend + backend networks)
   ├── buffy            editorial bot, webhooks (frontend + backend)
   ├── buffy-worker     editorial bot, background jobs (frontend + backend)
   ├── db               PostgreSQL 17           ┐
   ├── db-backup        daily pg_dump rotation  │ backend network,
   ├── redis            Redis 7                 │ internal: no Internet
   └── elasticsearch    search index            ┘

   GitHub Pages ── josh-journal.github.io/josh (Sphinx documentation)

The production stack is the **public pre-launch website**: it presents JOSH as
a journal in formation, keeps official submissions closed and offers contact
**Get involved** links to an external form for prospective authors, reviewers
and editors. It does not include the editorial bot
(Buffy), manuscript compilation (Inara) or a DOI provider; these are added in
later phases (see `Next phases`_).

A separate, password-protected simulated trial stack
(``compose.portainer.trial.yaml``) is also available. Do not use either stack
for real editorial data until policies, confidential disclosures, backups and
recovery have been approved and tested.

1. Move the domain's DNS to Cloudflare
--------------------------------------

The domain ``josh-journal.online`` is registered at Namecheap. Cloudflare can
only publish tunnel hostnames for a zone whose DNS it manages; the domain
stays registered at Namecheap.

1. In the Cloudflare dashboard choose **Add a domain**, enter
   ``josh-journal.online`` and select the **Free** plan.
2. Cloudflare shows two nameservers (``*.ns.cloudflare.com``).
3. In Namecheap: **Domain List > Manage > Nameservers > Custom DNS**, enter
   those two nameservers and save. Remove any Namecheap URL redirect or
   parking records.
4. Wait until Cloudflare reports the zone as **Active** (minutes to hours).
5. In **SSL/TLS**, set the encryption mode to **Full** and enable
   **Always Use HTTPS**.

2. Contact address with Email Routing
-------------------------------------

The public contact is ``contact@josh-journal.online``. The domain has no
mailbox: Cloudflare Email Routing (free) receives messages for that address
and forwards them to a personal mailbox. The Namecheap plan is irrelevant
because Cloudflare now manages the domain's DNS.

1. In Cloudflare DNS, delete any ``MX`` records and the ``TXT`` SPF record
   imported from Namecheap (``eforward*.registrar-servers.com``).
2. **Email > Email Routing > Get started / Enable**, and let Cloudflare add its
   ``MX``, SPF and DKIM records.
3. **Destination addresses**: add the personal mailbox that should receive
   the messages and confirm the verification email.
4. **Routing rules > Custom address**: ``contact`` → that destination.
5. From another account, send a test message to
   ``contact@josh-journal.online`` and check that it arrives.

Email Routing only receives and forwards. Replies are sent from the personal
mailbox.

Get involved form
~~~~~~~~~~~~~~~~~

The **Get involved** buttons on the home page open an external Google Form
(``interest_form_url`` in ``config/settings-production.yml``; override with
``JOSH_INTEREST_FORM_URL``). Responses are stored in Google Forms, not in the
application, and the site sends no email. Only HTTPS links are rendered.

3. Create the tunnel
--------------------

1. In Cloudflare: **Zero Trust > Networks > Tunnels > Create a tunnel**,
   type **Cloudflared**, name ``josh``.
2. On the connector step choose **Docker** and copy only the token (the long
   value after ``--token``). Do not run the suggested command.
3. Add a **public hostname** (published application route):

   * Subdomain: empty; domain: ``josh-journal.online``.
   * Service type: ``HTTP``; URL: ``app:3000``.

   Optionally add a second route with subdomain ``www`` to the same service,
   or a redirect rule from ``www`` to the apex domain. Do not use
   ``localhost`` as the service: ``app`` is resolved inside the stack's
   private Docker network.

Treat the token as a secret: anyone who has it can run the tunnel. Rotate it
from the tunnel page if it leaks.

4. Prepare the host
-------------------

* Enough free memory for Rails and Elasticsearch: plan for about 3 GB for this
  stack (Elasticsearch uses a 512 MiB heap plus JVM overhead).
* Elasticsearch requires ``vm.max_map_count`` of at least 262144 on Linux;
  Elastic recommends 1048576. Check with ``sysctl vm.max_map_count`` and, if
  needed, persist it in ``/etc/sysctl.d/99-elasticsearch.conf``. This is a
  host-wide setting.
* Portainer must be able to clone the repository from GitHub.

5. Create the stack in Portainer
--------------------------------

Generate the secrets in a private terminal; do not commit or share them:

.. code-block:: sh

   openssl rand -hex 32   # POSTGRES_PASSWORD
   openssl rand -hex 64   # SECRET_KEY_BASE

In Portainer: **Stacks > Add stack**.

* Name: ``josh``.
* Build method: **Repository**. Repository URL
  ``https://github.com/josh-journal/josh``, reference ``refs/heads/main`` (or a
  reviewed tag), compose path ``compose.portainer.production.yaml``.
  A repository build is required: the image is built from the repository's
  ``Dockerfile``, so pasting the Compose file into the web editor does not work.
* Leave automatic updates (GitOps) disabled until upgrade and backup
  procedures have been tested.
* Environment variables:

.. list-table::
   :header-rows: 1
   :widths: 30 70

   * - Variable
     - Value
   * - ``TUNNEL_TOKEN``
     - Token from step 3. Required.
   * - ``POSTGRES_PASSWORD``
     - Random hexadecimal string, at least 32 characters. Required. Only used
       when the database volume is first created; changing it later does not
       change the database password.
   * - ``SECRET_KEY_BASE``
     - Random secret, at least 64 characters. Required. Keep it stable;
       changing it invalidates sessions.
   * - ``JOSH_SITE_URL``
     - Optional. Defaults to ``https://josh-journal.online``. Must be the exact
       public HTTPS origin served by the tunnel.
   * - ``JOSH_CONTACT_EMAIL``
     - Optional. Defaults to ``contact@josh-journal.online``. Shown on the
       site and receives the form messages.
   * - ``JOSH_DOCS_URL``
     - Optional. Defaults to ``https://josh-journal.github.io/josh/``.
   * - ``JOSH_INTEREST_FORM_URL``
     - Optional HTTPS link overriding the default Google Form.
   * - ``SMTP_ADDRESS``, ``SMTP_PORT``, ``SMTP_USERNAME``, ``SMTP_PASSWORD``
     - Optional outbound email. Leave empty: the pre-launch site sends none.

Portainer stack variables are visible to Portainer and Docker administrators;
restrict administrative access accordingly.

Deploy the stack. The first build takes several minutes. ``cloudflared``
starts only after ``app`` is healthy; the tunnel must then show as
**Healthy** in Cloudflare.

6. Verify
---------

From outside the server:

* ``https://josh-journal.online`` shows the journal-in-formation page with
  submissions closed and styles load.
* The **Get involved** buttons open the Google Form, and a message sent to
  ``contact@josh-journal.online`` arrives in the forwarding mailbox.
* ``http://josh-journal.online`` redirects to HTTPS without a loop.
* An unknown hostname routed to the app is rejected.
* No port of the server is reachable: the stack publishes none.

If something fails, inspect the ``app`` and ``cloudflared`` logs in Portainer
and the tunnel route in Cloudflare.

7. Documentation
----------------

The documentation is published from ``docs/`` at
https://josh-journal.github.io/josh/ (see :doc:`publishing`). The site links
to it by default; override with ``JOSH_DOCS_URL`` if it moves.

8. Editorial bot (Buffy)
------------------------

``buffy`` and ``buffy-worker`` run the editorial bot ``@josh-editorialbot``
from the image ``ghcr.io/josh-journal/buffy:main``, built by the
`josh-journal/buffy <https://github.com/josh-journal/buffy>`_ fork, which
contains the JOSH configuration (``config/settings-production.yml``). The bot
listens to ``josh-reviews`` and reads its message templates from
``.buffy/templates`` there. The commands are listed in the
`pilot workflow <https://github.com/josh-journal/josh-reviews/blob/main/PILOT_WORKFLOW.md>`_.

1. **Image.** In ``josh-journal/buffy`` enable Actions (forks start with them
   disabled) and run the **Image** workflow. Then, under the organization's
   **Packages**, set ``buffy`` to **Public** so the server can pull it without
   credentials.
2. **Token.** Signed in as ``josh-editorialbot``, create a fine-grained token:
   resource owner ``josh-journal``; repositories ``josh-reviews`` and
   ``josh-papers``; repository permissions **Issues: Read and write**,
   **Actions: Read and write** (dispatching the draft-paper workflow),
   **Contents: Read-only**; organization permission **Members: Read-only**
   (checking the ``editorial-board`` team). An organization owner approves it
   under *Settings > Personal access tokens > Pending requests*. A token
   cannot exceed its owner's access: the bot account needs **Admin** on
   ``josh-reviews`` and at least **Write** on ``josh-papers`` (the
   organization's base permission is read).
3. **Stack variables.** Add ``BUFFY_GH_ACCESS_TOKEN`` (the token) and
   ``BUFFY_GH_SECRET_TOKEN`` (``openssl rand -hex 32``) and update the stack
   with **Re-pull image**. Both containers must be running and ``buffy``
   healthy.
4. **Tunnel route.** In the tunnel, add a public hostname ``bot`` on
   ``josh-journal.online`` with service ``HTTP`` and URL ``buffy:3000``. If no
   DNS record appears, create a proxied ``CNAME bot`` pointing to
   ``<tunnel-id>.cfargotunnel.com``. Check
   ``https://bot.josh-journal.online/status``.
5. **Webhook.** In ``josh-reviews`` *Settings > Webhooks > Add webhook*:
   payload URL ``https://bot.josh-journal.online/dispatch``, content type
   ``application/json``, the secret ``BUFFY_GH_SECRET_TOKEN``, and the
   individual events **Issues** and **Issue comments**. The first ping
   delivery is answered with an error because Buffy only accepts issue
   events; that is expected.
6. **Verify.** Comment ``@josh-editorialbot help`` in a review issue: the bot
   replies with the list of commands.

Configuration changes are made in the fork: a push to ``main`` publishes a new
image, which is applied by updating the stack with **Re-pull image**.

Persistence, backups and updates
--------------------------------

The stack keeps named volumes for PostgreSQL, Redis, Elasticsearch, Rails
storage and database dumps. Never remove volumes when stopping or updating the
stack.

``db-backup`` writes a compressed PostgreSQL dump every day and keeps 7 daily,
4 weekly and 6 monthly copies in the ``db_backups`` volume. These copies live
on the same server: copy them regularly to another location, and test a
restore into a separate database (see :doc:`operations`). Elasticsearch is a
derived index and can be rebuilt from PostgreSQL.

To update, pull and redeploy the stack from Portainer with **Re-pull image and
redeploy**. Database migrations run at startup and may prevent a simple
rollback: take and verify a backup first. Update pinned image versions
deliberately; ``cloudflared`` does not update itself, and a major PostgreSQL
upgrade requires a dump and restore, not just a new image tag.

The application container runs as an unprivileged user (UID 1000). If a stack
was deployed with an earlier image that ran as root, the existing
``app_storage`` volume may need ``chown -R 1000:1000`` once.

Next phases
-----------

The full editorial workflow, modelled on JOSS, adds these pieces:

* **Done for the pilot**: ``josh-reviews``, ``josh-papers`` (draft PDFs),
  the JOSH Inara image, the bot account and Buffy (section 8).
* **Website integration**: submissions through the website, the JOSS-style
  start-review and accept flows (Buffy calling the website API) and papers
  published with GitHub Pages.
* **ORCID** login, outbound email and, later, a DOI provider.
