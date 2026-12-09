# Technical Architecture

**Status:** Proposed architecture based on current JOSS documentation; verify against upstream source before implementation.

## 1. Upstream model

JOSS installation documentation describes three software components:
1. Website/application (JOSS Rails application).
2. Buffy gem/application for GitHub integration.
3. Inara Docker image for manuscript compilation.

The editorial workflow also uses a separate public reviews repository. JOSH should preserve this separation.

## 2. Proposed JOSH services

```text
Authors / Editors / Reviewers
            |
            v
     JOSH Web Application  <------> PostgreSQL
            |                         |
            |                         +---- Search service (if required)
            |
            +---- GitHub API / Webhooks
                         |
                         v
                   JOSH Buffy
                         |
                         +---- josh-reviews repository
                         |
                         +---- Editorial workflow commands

Author paper.md / metadata
            |
            v
       JOSH Inara
            |
            +---- PDF / publication outputs
            +---- CI workflow artifacts
```

## 3. Repository responsibilities

- `josh`: Rails web application, site configuration, journal identity, submission entry points, editorial views, production deployment and the principal journal documentation.
- `josh-buffy`: GitHub integration, bot commands, webhook handling and workflow automation.
- `josh-inara`: containerized manuscript conversion/build process.
- `josh-reviews`: public review issues and associated templates/records.
- `josh-governance`: existing governance material to reconcile with the principal documentation in `josh`; duplication and any removal there remain to be decided.

## 4. Configuration-first customization

Prefer configuration over invasive code changes:
- journal name and branding;
- URLs and contact addresses;
- GitHub organization and repository names;
- editor team ID;
- ORCID production site configuration;
- submission/review repository;
- article template and journal metadata;
- email sender and notification settings.

Record every required setting and secret in deployment documentation. Never commit secrets.

## 5. Hardware-specific technical extensions

Potential later enhancements:
- artifact metadata schema (hardware class, release, BOM, CAD formats, firmware, tests, safety);
- structured author checklist;
- structured reviewer checklist;
- artifact release/commit capture;
- links to archival identifiers;
- optional test-evidence manifest;
- explicit reproduction status field.

Do not implement all extensions before validating the review model manually. Start with templates and metadata fields that can be handled by the existing workflow.

## 6. Fork strategy

- Preserve upstream licence and copyright notices.
- Keep upstream remotes and record source commit.
- Maintain a `UPSTREAM.md` with sync procedure.
- Keep JOSH-specific changes small and isolated.
- Prefer configuration, templates and upstreamable changes.
- Use ADRs for architectural deviations.
- Run tests before and after each upstream sync.

## 7. Deployment

The current JOSS installation documentation should be treated as the authoritative starting point. It describes Rails, PostgreSQL, search and scheduler requirements and configuration for independent instances. Do not blindly copy old hosting instructions: assess current supported hosting options, cost, security and maintainability.

## 8. Non-functional requirements

- security and least privilege;
- reproducible deployment;
- backup/restore;
- accessible public site;
- maintainable dependencies;
- observability;
- data minimization;
- documented incident response;
- portability away from any single hosting provider.

## 9. Architecture validation

Before choosing a production host, run the upstream application locally, deploy a disposable staging environment, test webhook flows, compile a sample manuscript, and document exact versions and operational costs.
