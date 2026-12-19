# Guide for Reviewers

Thank you for reviewing for JOSH. You assess a short hardware paper **and the hardware repository** it describes. The aim is to establish whether the hardware can be understood, rebuilt, shown to work as claimed and reused, and to help the authors improve it. You are not expected to build the hardware unless you agree to with the editor.

## Before accepting

- Check that you have relevant expertise. Tell the editor what you can cover and what you cannot.
- Disclose any conflict of interest **privately** to the editor or to `contact@josh-journal.online` (see the [conflict of interest policy](../about/conflicts-of-interest.md)).
- Agree with the editor what you will check, for example inspecting all files, building the firmware, running the analysis scripts or building a sub-assembly, and the timeframe, normally **4–6 weeks**.
- You need a GitHub account: the review takes place in a public GitHub issue.

## How the review works

1. The editor opens a review issue in [josh-reviews](https://github.com/josh-journal/josh-reviews) and lists you as a reviewer.
2. Post a comment containing only `@josh-editorialbot generate my checklist`. The bot replaces it with your [reviewer checklist](https://github.com/josh-journal/josh-reviews/blob/main/.buffy/templates/reviewer_checklist.md).
3. Work through the repository and the paper, applying the [review criteria](review-criteria.md). Tick items in your checklist as you go; you can edit it at any time.
4. Open issues in the **author's repository** for specific problems, and link them in the review issue. Keep the review issue for the summary and the discussion with the editor and the authors.
5. Finish with your **rebuildability judgement** and a **recommendation**.

You can ask for a fresh draft PDF of the paper with `@josh-editorialbot generate pdf`.

## Say what you did

Be precise about what you checked:

- "I inspected the PCB source and the manufacturing outputs."
- "I built the firmware and ran the supplied test script."
- "I assembled the sensor board using the documented BOM."
- "I did not independently reproduce the hardware."

Never imply physical validation that did not happen. Record separately the build status reported by the authors: not yet built, built by the authors or built independently.

## Constructive review

- Prioritize actionable issues and separate **mandatory** changes from **suggestions**.
- Do not ask for expensive tests unless they are needed to support a central claim.
- Say when something is outside your expertise.
- Judge the hardware against its stated purpose and users, not against the project you would have built.

## Conduct and confidentiality

- Reviews are public and signed with your GitHub account. Be respectful and follow the [code of conduct](../about/code-of-conduct.md).
- Never post personal data, conflict details or confidential allegations in the issue; send them to `contact@josh-journal.online`.
- Do not use unpublished material for personal advantage.
- Your evaluative judgements must be your own; see the [AI policy](../about/ethics.md#ai-assisted-work).
- Do not run untrusted firmware or software on production systems, and follow normal safety practice if you build or operate any hardware.

## Recommendation

Recommend **accept**, **minor revisions**, **major revisions** or **reject**, with the main reasons and your confidence (low, medium or high). The editor makes the decision.

```{toctree}
:maxdepth: 1
:hidden:

review-criteria
```
