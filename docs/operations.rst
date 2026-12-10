Local recovery and operational preparation
==========================================

This runbook is for local testing, not a production recovery plan. Do not run
destructive commands against an existing database or volume. Production
storage, access controls, retention, recovery objectives and procedures remain
to be chosen and tested.

For the separate Portainer stacks and their persistence and deployment
limitations, see :doc:`portainer`. The local commands below do not address
those stacks.

Backup a local trial database
-----------------------------

For the ``josh-trial`` Compose project documented in :doc:`testing`, create a
PostgreSQL custom-format dump outside the checkout:

.. code-block:: sh

   umask 077
   docker compose -p josh-trial -f compose.yaml -f compose.trial.yaml \
     exec -T db pg_dump -U postgres -Fc josh_trial > ~/josh-trial-backup.dump

The archive can contain private submissions and personal data. Store it
securely, encrypt it where appropriate, control access, and do not commit it.
If the command fails, do not treat the archive as a usable backup.

Restore into a new local database
---------------------------------

The following creates a separate database for verification. If the name
already exists, stop and choose another unused name; do not overwrite it.

.. code-block:: sh

   docker compose -p josh-trial -f compose.yaml -f compose.trial.yaml \
     exec -T db createdb -U postgres josh_trial_restore_check
   docker compose -p josh-trial -f compose.yaml -f compose.trial.yaml \
     exec -T db pg_restore -U postgres --no-owner --no-acl --exit-on-error \
     -d josh_trial_restore_check < ~/josh-trial-backup.dump
   docker compose -p josh-trial -f compose.yaml -f compose.trial.yaml \
     exec -T db psql -U postgres -d josh_trial_restore_check \
     -c 'SELECT count(*) FROM schema_migrations;'

Verify representative records and application behavior without exposing
private data. The dump does not include Elasticsearch, Redis or files outside
PostgreSQL. Rebuild search only against a **separate** Elasticsearch instance;
the trial application uses the same index name across trial deployments.
Confirm whether external files and any real GitHub or ORCID state need
separate recovery.

An isolated local exercise loaded the JOSH schema and a disposable marker into
a new database, dumped it and restored it into another new database. The marker,
54 migration records and 18 public tables matched. This does not establish a
production backup or restore process.

Upgrade and rollback preparation
--------------------------------

Before upgrading, record the application commit, image, dependency versions,
database migration state, configuration and a verified backup. Test the
upgrade and restore on isolated copies first. Deploy only after confirming
compatibility with the chosen services. Schema migrations may not be
reversible: do not assume that restarting the old image or running
``db:rollback`` restores data. A rollback may require restoring a verified
backup to a separate database and reconciling changes made after that backup.
Rebuild search only on the intended isolated service. Establish and rehearse a
host-specific process before any production deployment.

Scheduled tasks and monitoring
-------------------------------

No scheduler is configured. The inherited ``editorials:send_weekly_emails``
task sends on Mondays, and ``editorials:send_query_scope_email`` sends on
Wednesdays, according to the host's local time; neither is an idempotent
scheduler. Do not schedule them until editorial policy, recipients, mail
service and duplicate/missed-run handling are agreed and tested.
``sync:cleanup_paper_branches`` can delete GitHub branches and
``portico:deposit`` transfers files externally. These four tasks explicitly
refuse to run in either trial mode.

Before a hosted deployment, configure and test structured logs, alerting,
service health, backup failure notifications and secret rotation for the
chosen provider. Verify access controls and TLS for every external service.
Never put credentials, submission content or personal data in alerts or logs.
The existing application logging alone does not provide production monitoring.

Maintenance preparation
-----------------------

The upstream synchronization procedure and pinned component commits are in
``UPSTREAM.md``. For each update, review the upstream changes and licenses,
test on an isolated branch and run the test suite before merging. Track JOSH
divergences and dependency changes; do not assume a successful dependency
install proves compatibility. Once production exists, assign owners and
schedule periodic dependency reviews and restore exercises. A local exercise
is not a substitute for testing the actual hosted backups.
