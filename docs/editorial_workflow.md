# Editorial Workflow

**Status:** Proposed workflow for implementation and pilot validation

## 1. Workflow overview

```text
Author prepares article + applicable artifact or review materials
              |
              v
Submission received
              |
              v
Administrative and scope screening
       |              |
  incomplete       out of scope
       |              |
 return to author   decline/transfer suggestion
       |
       v
Handling editor assigned
       |
       v
Reviewers invited and conflicts checked
       |
       v
Technical peer review
       |
       v
Editor synthesizes reports
       |
       +----> Major/minor revision ----> Author revision ----+
       |                                                     |
       +<----------------------------------------------------+
       |
       v
Final editorial assessment
       |
       +----> Reject
       |
       v
Acceptance checks + artifact version freeze
       |
       v
Publication production and metadata
       |
       v
Published article + linked artifact record
```

## 2. Stage definitions

### Stage 0 — Submission
Capture contribution type (hardware metapaper, hardware-focused dataset, protocol or critical review), article, research field, author details, licences and relevant declarations. Capture the public repository and version for artifact submissions and applicable supporting materials for reviews. For a dataset or protocol, identify the associated open hardware and its version. Detailed evidence belongs in the article and supporting materials; validate proposed form fields in the pilot before implementation.

### Stage 1 — Completeness/scope screen
A managing editor, EiC or delegated screening editor checks scope, minimum information, a benefit beyond cost alone and, for hardware, datasets and protocols, the proposed six-month public-repository requirement and evidence of relevant activity under [scope](scope.md#6-public-development-and-maturity). Reviews are exempt from the six-month requirement. Return incomplete submissions for correction or decline out-of-scope submissions with reasons. This initial editor is a gatekeeper, not one of the two independent reviewers.

### Stage 2 — Handling editor
Assign a handling editor with relevant expertise, capacity and no unresolved conflict; consult [expertise profiles](editing.md#8-expertise-profiles-for-recruitment-and-assignment). The initial screening editor may also handle the paper if appropriately qualified and unconflicted. Educational hardware is matched to educational and technical expertise, not a separate article type.

### Stage 3 — Reviewer invitation
Invite at least two independent reviewers with complementary hardware, research-domain and methods expertise. Record accept/decline and assess conflicts under the [draft policy](COI.md); use additional specialists when required.

### Stage 4 — Review
Reviewers complete the general and artifact-specific checklist. Review may include code/design inspection, simulation, bench tests or physical reproduction where agreed.

### Stage 5 — Editorial synthesis
Editor identifies consensus, disagreement, mandatory revisions and claims that need qualification.

### Stage 6 — Revision
Authors respond point-by-point and update the artifact. Every reviewed version is identifiable.

### Stage 7 — Final decision
Editor recommends; authorized editor/EiC confirms according to governance rules.

### Stage 8 — Production
Freeze article and artifact references, check metadata, archive the final reviewed materials as applicable, generate final outputs and create article identifiers only through an approved provider.

### Stage 9 — Post-publication
Support corrections, version links, concerns and retractions under policy.

## 3. Publicness

The proposed default is a public GitHub review record. Personal data, confidential allegations and sensitive security details must not be posted publicly. Define an escalation channel before pilot.

## 4. Proposed editorial bot

The proposed workflow is inspired by the public pre-review and review issues
and editorial automation described in the [JOSS editorial guide](https://joss.readthedocs.io/en/latest/editing.html)
and [bot guide](https://joss.readthedocs.io/en/latest/editorial_bot.html).
Subject to implementation and testing, a JOSH bot could help create the
pre-review and review records, record editor and reviewer assignments,
provide contribution-specific checklists, generate manuscript proofs,
check links or references, and record the reviewed release and archive.
These are proposed capabilities, not commands currently available to JOSH
users; no JOSS command should be assumed to work here.

Editors decide scope, conflicts, reviewer suitability and outcomes. A bot
cannot establish the quality, openness, safety or reproducibility of hardware
or approve a submission. Automated failures require human follow-up. Do not
put confidential disclosures in public issues. The current simulated pilot
only covers submission through review start; the editorial bot is unavailable
in both trial modes. Local mocked component tests do not establish a working
JOSH deployment. The upstream start-review check accepts one reviewer, so
JOSH must separately verify its two-independent-reviewer requirement before
acceptance. See [testing](testing.rst).

## 5. Service levels

Do not publish target turnaround times until pilot data establishes realistic ranges. During pilot, measure time spent in each stage and identify bottlenecks.

## 6. Audit trail

Each submission should retain:
- submission timestamp;
- artifact release/commit or applicable review-material version;
- assigned editor;
- reviewer invitations and conflicts (with privacy controls);
- review reports;
- author responses;
- decision and rationale;
- final article and artifact identifiers.
