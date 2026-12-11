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

   GitHub Pages ── docs.josh-journal.online (Sphinx documentation)

The production stack is the **public pre-launch website**: it presents JOSH as
a journal in formation, keeps official submissions closed and offers contact
links for prospective authors, reviewers and editors. It does not include the
editorial bot (Buffy), manuscript compilation (Inara), a DOI provider or email
notifications; these are added in later phases (see `Next phases`_).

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

The website shows ``contact@josh-journal.online``. Make it work before
publishing the site:

1. In Cloudflare: **Email > Email Routing**, enable it and let Cloudflare add
   its MX and SPF records.
2. Add a destination address (the mailbox that will read the messages) and
   confirm it from the verification email.
3. Create a custom address ``contact`` forwarding to that destination.
4. Send a test message to ``contact@josh-journal.online``.

Email Routing only receives and forwards. Replies are sent from the
destination mailbox unless a sending service is configured later.

Optionally create an external form (for example a Google Form or a
self-hosted alternative) asking for name, affiliation, role
(author/reviewer/editor), disciplines and competencies. Put its HTTPS link in
``JOSH_INTEREST_FORM_URL``; the home page then shows an **Express your
interest** button in addition to the email links. A form collecting personal
data needs a short privacy notice stating who controls the data, why it is
collected, how long it is kept and how to request deletion.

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
     - Optional. Defaults to ``contact@josh-journal.online``.
   * - ``JOSH_INTEREST_FORM_URL``
     - Optional HTTPS link to the expression-of-interest form.
   * - ``JOSH_DOCS_URL``
     - Optional. Set to ``https://docs.josh-journal.online`` once the
       documentation is published (step 7). Until then the site links to the
       ``docs/`` folder on GitHub.
   * - ``SMTP_ADDRESS``, ``SMTP_PORT``, ``SMTP_USERNAME``, ``SMTP_PASSWORD``
     - Optional outbound email. Leave empty: the pre-launch site sends no email.

Portainer stack variables are visible to Portainer and Docker administrators;
restrict administrative access accordingly.

Deploy the stack. The first build takes several minutes. ``cloudflared``
starts only after ``app`` is healthy; the tunnel must then show as
**Healthy** in Cloudflare.

6. Verify
---------

From outside the server:

* ``https://josh-journal.online`` shows the journal-in-formation page with
  submissions closed, styles load, and the **Get involved** links open an
  email to the contact address.
* ``http://josh-journal.online`` redirects to HTTPS without a loop.
* An unknown hostname routed to the app is rejected.
* No port of the server is reachable: the stack publishes none.

If something fails, inspect the ``app`` and ``cloudflared`` logs in Portainer
and the tunnel route in Cloudflare.

7. Publish the documentation on GitHub Pages
--------------------------------------------

The workflow ``.github/workflows/docs.yml`` builds this documentation and
publishes it with GitHub Pages.

1. In ``josh-journal/josh``: **Settings > Pages > Build and deployment >
   Source: GitHub Actions**.
2. Run the **Documentation** workflow (Actions tab) or push a change to
   ``docs/``.
3. In Cloudflare DNS add ``CNAME docs → josh-journal.github.io`` with the
   proxy **disabled** (grey cloud, DNS only) so GitHub can issue the
   certificate.
4. In **Settings > Pages**, set the custom domain to
   ``docs.josh-journal.online`` and enable **Enforce HTTPS** once available.
5. Set ``JOSH_DOCS_URL=https://docs.josh-journal.online`` in the Portainer
   stack and redeploy.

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
