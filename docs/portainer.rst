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
   ├── db               PostgreSQL 17           ┐
   ├── db-backup        daily pg_dump rotation  │ backend network,
   ├── redis            Redis 7                 │ internal: no Internet
   └── elasticsearch    search index            ┘

   Read the Docs ── josh-journal.readthedocs.io (Sphinx documentation)

The production stack is the **public pre-launch website**: it presents JOSH as
a journal in formation, keeps official submissions closed and offers contact
a **Get involved** form for prospective authors, reviewers and editors, which
is sent by email to the contact address. It does not include the editorial bot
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

The **Get involved** page (``/get-involved``) asks for name, email, optional
GitHub username, role (author, reviewer, editor or several), optional notes and
consent. Each message is sent to ``JOSH_CONTACT_EMAIL`` with the sender as
*Reply-To*; nothing is stored in the database. A hidden honeypot field and a
limit of five messages per client every ten minutes (using Cloudflare's
``CF-Connecting-IP``) reduce spam.

The form needs an outbound SMTP service, configured with ``SMTP_ADDRESS``,
``SMTP_PORT``, ``SMTP_USERNAME``, ``SMTP_PASSWORD`` and the sender address
``JOSH_MAIL_FROM``. Without them the form is hidden and the site only shows the
contact address. Two options:

* **Gmail** (quickest): enable 2-Step Verification on the Google account,
  create an *app password*, and set ``SMTP_ADDRESS=smtp.gmail.com``,
  ``SMTP_PORT=587``, ``SMTP_USERNAME`` and ``JOSH_MAIL_FROM`` to the Gmail
  address and ``SMTP_PASSWORD`` to the app password. Messages come from that
  Gmail address.
* **A transactional email service** (for example Brevo, Resend or Mailjet):
  authenticate the domain with the DNS records the service provides (in
  Cloudflare, DNS only) and send from ``no-reply@josh-journal.online``.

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
     - Optional. Defaults to ``https://josh-journal.readthedocs.io/en/latest/``.
   * - ``JOSH_MAIL_FROM``, ``SMTP_ADDRESS``, ``SMTP_PORT``, ``SMTP_USERNAME``, ``SMTP_PASSWORD``
     - Outbound email for the **Get involved** form (step 2). Leave empty to
       hide the form.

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
* The **Get involved** form sends a test message that arrives, through
  ``contact@josh-journal.online``, in the forwarding mailbox; replying goes to
  the address entered in the form.
* ``http://josh-journal.online`` redirects to HTTPS without a loop.
* An unknown hostname routed to the app is rejected.
* No port of the server is reachable: the stack publishes none.

If something fails, inspect the ``app`` and ``cloudflared`` logs in Portainer
and the tunnel route in Cloudflare.

7. Documentation
----------------

The documentation is built and published by Read the Docs from ``docs/`` at
https://josh-journal.readthedocs.io/en/latest/ (see :doc:`publishing`). The
site links to it by default; override with ``JOSH_DOCS_URL`` if it moves.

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

* **GitHub**: ``josh-journal/josh-reviews`` (public pre-review and review
  issues), ``josh-journal/josh-papers`` (compiled papers, published with
  GitHub Pages), a dedicated bot account and an editors team.
* **Buffy** (editorial bot): a ``josh-journal/buffy`` fork with JOSH
  configuration, added to this stack as a web service and a Sidekiq worker
  sharing Redis. GitHub webhooks reach it through a second tunnel route (for
  example ``bot.josh-journal.online``), still without opening ports.
* **Inara** (manuscript compilation): runs in GitHub Actions in
  ``josh-papers``, not on the server. It needs a JOSH template; the upstream
  image only supports JOSS, JOSE and ReScience C branding.
* **ORCID** login, outbound email and, later, a DOI provider.
