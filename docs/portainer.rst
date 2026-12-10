Portainer and Cloudflare Tunnel
===============================

These are two independent Docker Compose stacks for a **Docker Standalone**
Portainer environment, not Docker Swarm. Each includes Rails, PostgreSQL,
Redis, Elasticsearch and a Cloudflare Tunnel connector. The production stack
is a public, pre-launch website with official submissions closed; it is not a
ready-to-run publishing service. The trial stack is password-protected and
simulated, not the integrated ORCID/GitHub trial. Neither includes Buffy,
Inara, a DOI provider, editorial automation or email configuration.

Do not use these stacks for real editorial data until policies, confidential
disclosures, operational security, backups and recovery have been approved
and tested. A healthy container does not establish editorial readiness.

Prerequisites
-------------

* A Docker Standalone host managed by Portainer, with sufficient disk and
  memory for Elasticsearch and Rails. Each stack starts a separate
  Elasticsearch JVM with a 512 MiB heap; total memory usage is higher.
* On Linux, check ``sysctl vm.max_map_count`` on the Docker host. Elastic
  recommends at least 1048576; see its `virtual memory instructions
  <https://www.elastic.co/docs/deploy-manage/deploy/self-managed/vm-max-map-count>`_.
  Coordinate host-wide changes with its administrator.
* A Cloudflare-managed domain, two distinct hostnames and two remotely managed
  tunnels, one per stack. Outbound access to Cloudflare is required. No
  incoming Docker ports need to be opened.
* The relevant commit pushed to a Git repository accessible to Portainer.
  The files on a local machine are not available to a remote Portainer
  installation until pushed. Use a reviewed branch or tag and keep automatic
  GitOps updates disabled until upgrade and backup procedures are tested.

Configure each Cloudflare tunnel
--------------------------------

Create two remotely managed tunnels in the Cloudflare dashboard. For each,
create a published application route:

* Hostname: the distinct public hostname for that stack, for example
  ``trial.example.org`` or ``journal.example.org``.
* Service type: HTTP; URL: ``http://app:3000``. This name is resolved on the
  stack's private Docker network, not on your laptop. Do not use
  ``localhost`` here, rewrite the Host header, or route a tunnel to the other
  stack.

Configure the required DNS route and Cloudflare edge certificate, enforce
HTTPS at the edge, and check that HTTP redirects to HTTPS before using the
site. Rails enforces HTTPS and uses Cloudflare's forwarded protocol header.
Traffic between the connector and Rails is unencrypted HTTP within Docker:
protect the host, Docker daemon and networks; do not attach untrusted
containers or publish the app or backend ports. The tunnel does not protect
against an administrator or compromised container on the same host.

Copy each tunnel's connector token into the corresponding Portainer stack
variables, never into Git. Anyone with a token can run that tunnel. Follow
Cloudflare's `tunnel token guidance
<https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/configure-tunnels/remote-tunnel-permissions/>`_
for obtaining and rotating it. Consider Cloudflare Access and rate limiting
as additional restrictions for the trial; the app's shared password is not
individual accountability.

Create stacks from Git
----------------------

In Portainer, select **Stacks > Add stack > Git Repository**. Create each
stack separately:

.. list-table::
   :header-rows: 1

   * - Stack name
     - Compose path in repository
     - Purpose
   * - ``josh-trial``
     - ``compose.portainer.trial.yaml``
     - Protected simulated workflow
   * - ``josh-production``
     - ``compose.portainer.production.yaml``
     - Public website, submissions closed

Select the repository and reviewed reference. Each Compose file is complete:
do not combine it with the local development Compose files. Portainer builds
the application from ``Dockerfile.portainer`` in the repository. This requires
Git deployment with a build context; pasting just the Compose file into the
web editor is not sufficient. Use different stack names, domains, tokens,
secrets and credentials so their networks and named volumes remain separate.
Never reuse the existing local ``josh-trial`` project name on the same Docker
host: choose a unique Portainer name in that case.

Set these **Environment variables** in Portainer for each stack before
deploying:

.. list-table::
   :header-rows: 1
   :widths: 28 72

   * - Variable
     - Value
   * - ``JOSH_SITE_URL``
     - Exact public HTTPS origin, e.g. ``https://trial.example.org``, without
       credentials, path, query or fragment. Must match the tunnel hostname.
   * - ``TUNNEL_TOKEN``
     - Token of this stack's remotely managed Cloudflare tunnel.
   * - ``POSTGRES_PASSWORD``
     - Unique random hexadecimal string, at least 32 characters. The
       hexadecimal restriction avoids ambiguity in the database URL.
   * - ``SECRET_KEY_BASE``
     - Unique random secret, at least 64 characters. Keep it stable across
       restarts; rotating it invalidates existing signed sessions.
   * - ``JOSH_TRIAL_USERNAME``
     - Trial only: username for the browser access prompt. Do not use a colon.
   * - ``JOSH_TRIAL_PASSWORD``
     - Trial only: unique strong password, at least 16 characters.

For example, generate independent values locally in a secure terminal with
``openssl rand -hex 32`` for the database password and
``openssl rand -hex 64`` for the Rails secret. Do not share the output or
commit it. Portainer variables and container environment variables may be
visible to Portainer or Docker administrators and are not equivalent to a
dedicated secrets manager. Restrict administrative access and backups.

PostgreSQL uses ``josh`` as both database name and initial administrative
user. Its initialization variables apply only to a new volume: changing
``POSTGRES_PASSWORD`` in Portainer alone does **not** change an existing
database password. Plan and test password rotation on an isolated copy.

Deploy and verify
-----------------

Deploy each stack and inspect logs and health in Portainer. Initial builds,
database preparation and search index creation take time. The connector
starts only after the app becomes healthy; it must then show as connected in
Cloudflare. Health checks do not prove that the public route works.

From outside the host, test the actual HTTPS hostname: the trial must request
credentials and show the test banner after login; the public site must show
the under-development notice and not offer official submissions. Confirm
styles load, HTTP redirects to HTTPS without loops, and an unknown hostname
is rejected. Test trial author/editor actions using synthetic data only.
Do not enter real submissions, conflicts or personal information. If these
checks fail, keep the service restricted and inspect the Cloudflare route,
hostnames and container logs. The Cloudflare route and public HTTPS behavior
cannot be validated until real tunnels and domains are configured.

Persistence and maintenance
---------------------------

Each stack has separate named volumes for PostgreSQL, Redis, Elasticsearch
and Rails local storage. Do not remove volumes when stopping or updating a
stack. Docker volumes are **not backups**. Back up PostgreSQL and uploaded
files securely and consistently; determine whether Redis or other external
state must also be retained. Verify restores on a separate host or isolated
stack before relying on backups. Elasticsearch is a derived index and must be
rebuilt against the correct isolated instance if lost; startup creates it only
when missing and does not reconcile a stale existing index. See
:doc:`operations` for recovery and upgrade limitations.

Record the deployed commit and image versions, monitor disk, health, backups,
logs and tunnel connectivity, and regularly review and update image versions
and dependencies. ``cloudflared`` does not auto-update. Major PostgreSQL
upgrades require a tested migration; changing the image tag against an
existing data directory is not an upgrade procedure. Schema changes run at
application startup and may prevent simple rollbacks. No monitoring, backup
scheduler, high availability or automatic recovery is included.
