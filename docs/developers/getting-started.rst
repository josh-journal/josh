Local development
=================

JOSH is a Rails application based on the open-source JOSS codebase. The local
environment uses Ruby, PostgreSQL, Redis and Elasticsearch.

Requirements
------------

Install and start Docker Desktop or a Docker Engine with Docker Compose. From a
checkout of the JOSH repository, run:

.. code-block:: sh

   docker compose up --build

Open http://localhost:3001. The initial build downloads dependencies. Compose
prepares the development database and initializes the search index when
needed. PostgreSQL and Elasticsearch data are stored in local Docker volumes.
The source directory is mounted into the application container for development.

If port 3001 is already in use, choose another local port:

.. code-block:: sh

   JOSH_PORT=3002 docker compose up --build

Then open http://localhost:3002. The application is bound to the local machine
and is not exposed to the network by default.

Stop and restart
----------------

Press Ctrl+C to stop the attached process, then run ``docker compose down`` to
remove its containers and network. Data volumes remain available for the next
``docker compose up``. Adding ``-v`` to ``down`` deletes the local database
and search index; do not use it unless you intend to remove those data.

This is a local development configuration, not a production deployment. It does
not configure the editorial services, OAuth credentials, webhooks, or outbound
email. Do not reuse its database password or unsecured Elasticsearch settings
for a deployed service.

For the isolated simulated editorial workflow and optional sandbox integration,
see :doc:`testing`.
