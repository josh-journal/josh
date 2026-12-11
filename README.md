# Journal of Open Source Hardware (JOSH)

JOSH is an independent initiative to develop a journal for open-source hardware. The website and editorial workflow are being prepared; submissions are not open. JOSH is not affiliated with Open Journals.

## Development

The application is based on the open-source JOSS codebase. See [UPSTREAM.md](UPSTREAM.md) for the fork relationship, licenses, and the verified baseline.

### Docker Compose

Install Docker Desktop, start it, then run:

```sh
docker compose up --build
```

Open <http://localhost:3001>. The first build downloads dependencies and may take several minutes. Compose starts PostgreSQL, Redis and Elasticsearch, prepares the development database and initializes the search index. The database and search index persist in Docker volumes; the source is mounted for local development.

To use another port, run `JOSH_PORT=3002 docker compose up --build` and open <http://localhost:3002>. Stop with Ctrl+C, then run `docker compose down`. Do not add `-v` unless you intend to delete the local database and search data.

This Compose setup is for local development only: its database password and unsecured Elasticsearch are not suitable for deployment. It does not configure editorial integrations or send development emails.

### Deployment (Portainer and Cloudflare Tunnel)

The public pre-launch website runs as a single Portainer stack, `compose.portainer.production.yaml`: Rails, PostgreSQL, daily database backups, Redis, Elasticsearch and a Cloudflare Tunnel connector for `josh-journal.online`. No host port is opened. All images are built from the single multi-stage `Dockerfile`. The documentation is published at <https://josh-journal.readthedocs.io/en/latest/>. See [the deployment guide](docs/portainer.rst) for DNS, tunnel, contact email, the Get involved form, secrets and verification steps.

A password-protected simulated trial stack (`compose.portainer.trial.yaml`) is also available. Neither stack is an operational publishing workflow: Buffy, Inara, ORCID and DOI services are later phases.

### Try the editorial workflow

Run the isolated, simulated trial on another port:

```sh
JOSH_PORT=3002 docker compose -p josh-trial -f compose.yaml -f compose.trial.yaml up --build
```

Open <http://localhost:3002> and enter `trial` / `trial` in the browser's access prompt. These credentials are **only for local testing**. Use **Test author** to submit a paper, then **Log out** and **Test editor** to start a pre-review and review. Records and issues are simulated and are not official submissions. They persist in the `josh-trial` Docker volumes.

Stop with Ctrl+C, then run `docker compose -p josh-trial -f compose.yaml -f compose.trial.yaml down`. Do not add `-v` unless you intend to delete the trial data. The separate regular Compose environment is unaffected.

For ORCID Sandbox and GitHub test repositories, staging prerequisites, and limitations, see [testing.rst](docs/testing.rst). No staging service has been deployed.

### Without Docker

Install the Ruby version in `.ruby-version`, run `bundle install`, start PostgreSQL, Redis and Elasticsearch, then run `bin/rails db:prepare` and `bin/rails server`.

No editorial accounts, papers, or demo records are seeded. Do not configure production credentials or enable submissions until JOSH has approved policies, a review repository, and maintainers.

Run the test suite with `bundle exec rspec`.
