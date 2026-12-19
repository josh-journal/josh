# Editorial Workflow

Reviews take place in issues of the [josh-reviews](https://github.com/josh-journal/josh-reviews) repository. Editors open the issues; the editorial bot, `@josh-editorialbot`, handles routine steps. The detailed operational checklist is in the repository's [pilot workflow](https://github.com/josh-journal/josh-reviews/blob/main/PILOT_WORKFLOW.md).

## Overview

```text
Submission: repository + release + paper.md
      |
      v
Screening ---------> incomplete: return to author / out of scope: decline
      |
      v
Pre-review issue: editor assigned, two reviewers recruited, conflicts checked
      |
      v
Review issue: two checklists, issues opened in the author's repository
      |
      v
Author revisions and responses  <---- further revision
      |
      v
Decision with rationale; final release archived (DOI) and recorded
```

## Stages

1. **Submission.** The author sends the repository, the release to be reviewed and the location of `paper.md`. Contact details stay private.
2. **Screening.** An editor applies the screening criteria of the [guide for editors](index.md#screening).
3. **Pre-review.** The editor opens an issue with the *Pre-review* template. The bot checks the references and posts a draft PDF. The handling editor is assigned with `assign @handle as editor`.
4. **Reviewer recruitment.** The editor invites at least two reviewers, checks conflicts privately, agrees proportionate checks and adds them with `add @handle as reviewer`.
5. **Review.** The editor opens an issue with the *Review* template and closes the pre-review issue. Each reviewer runs `generate my checklist`. Reviewers open issues in the author's repository. Expected duration: 4–6 weeks.
6. **Revision.** Authors respond point by point and make a new release; every reviewed version is identified.
7. **Decision.** The editor synthesizes the reports and records the rationale. For acceptance, the author archives the final release; the editor records it with `set v1.2.0 as version` and `set 10.5281/zenodo.NNN as archive`, then runs `accept`. To reject, the editor explains the reasons and runs `reject`.

## Bot commands

Type `@josh-editorialbot help` in an issue for the full list. Only members of the editors team can run editor commands.

| Command | Who | Effect |
|---|---|---|
| `assign @handle as editor` / `remove editor` | editors | Sets the editor and assigns the issue |
| `add @handle as reviewer` / `remove @handle from reviewers` | editors | Updates the reviewers (an editor must be assigned first) |
| `generate my checklist` | reviewers | Replaces the comment with the reviewer checklist |
| `generate pdf` | anyone | Compiles the draft PDF and posts the links |
| `check references` | anyone | Checks the DOIs in `paper.bib` |
| `set VALUE as version` / `archive` / `branch` / `paper-path` | editors | Updates the issue header |
| `waitlist`, `pause review`, `resume review` | editors | Status labels |
| `remind @handle in 2 weeks` | editors, reviewers | Reminder in the thread |
| `accept` / `reject` | editors | Decision; `accept` requires two reviewers |
| `list editors`, `code of conduct` | anyone | Information |

## Public and confidential information

Review records are public by default. Personal data, conflict details, confidential allegations and sensitive security details are never posted in issues; they go to the [confidential channel](../about/conflicts-of-interest.md#confidential-channel).

## Record keeping

For each submission, the editor keeps a private note of stage dates, reviewer coverage and conflicts, and effort. During the pilot these data feed the pilot report.
