# Peer Review

## Open review on GitHub

Every JOSH submission is reviewed **in public**, in issues of the [josh-reviews](https://github.com/josh-journal/josh-reviews) repository on GitHub, as in [JOSS](https://joss.theoj.org). Reviewers are identified by their GitHub accounts. The full record (screening, reviewer checklists, author responses and the editor's decision) stays public and linked to the paper.

Reviewers raise specific problems as issues in the author's own repository, so peer review improves the hardware and its documentation, not only the paper.

Confidential matters, such as conflicts of interest, personal data, misconduct or security concerns, are never discussed in public issues; they go to the [confidential channel](conflicts-of-interest.md#confidential-channel). Anonymous review is not currently offered.

## What reviewers assess

At least **two independent reviewers** with complementary expertise (hardware design and fabrication, test methods and evidence, the research application, and specialist safety where needed) examine the paper and the repository and answer four questions:

| Question | What it covers |
|---|---|
| **Can it be understood?** | documentation, design rationale, editable sources |
| **Can it be rebuilt?** | manufacturing files, bill of materials and sourcing, build instructions, tools, skills and cost, firmware |
| **Does it work as claimed?** | test methods, data, calibration and uncertainty; measured versus predicted performance |
| **Can it be reused?** | licences, versioning and archiving, limitations, safety and maintenance |

The full criteria are in the [review framework](../reviewers/review-criteria.md).

## Honest reporting of what was checked

Hardware cannot always be rebuilt during a review: it can be expensive, slow or unsafe. JOSH therefore does not pretend that every accepted design has been reproduced. Instead, the public record states:

- **what each reviewer did**: *inspected* files and documentation, *executed or tested* firmware, software, scripts or simulations, or *independently reproduced* the hardware or part of it;
- **the build status** of the reviewed version: *not yet built*, *built by the authors* or *built independently*;
- each reviewer's **rebuildability judgement**: whether the hardware could be rebuilt as documented, with difficulties, or not from the repository.

Physical reproduction is requested only where it is needed to assess a central claim and is feasible.

## Decisions

The handling editor synthesizes the reports, separates mandatory revisions from suggestions and makes a reasoned decision: accept, minor revisions, major revisions or reject. Reviewer recommendations are advice, not votes. Acceptance requires two completed reviews and an archived, DOI-identified release of the reviewed hardware.

## Timelines

Reviewers are asked to complete their review within about **4–6 weeks**. JOSH does not publish turnaround targets until enough reviews have been completed to establish realistic ranges.

## Editorial bot

An editorial bot, `@josh-editorialbot`, based on the open-source [Buffy](https://github.com/openjournals/buffy) bot used by JOSS, handles routine steps in the review issues: assigning editors and reviewers, generating reviewer checklists, checking references and compiling draft PDFs. Editors, not the bot, make every editorial judgement.

## Further reading

- [Guide for authors](../authors/index.md)
- [Guide for reviewers](../reviewers/index.md)
- [Guide for editors](../editors/index.md)
