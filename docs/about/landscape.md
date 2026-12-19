# JOSH and Existing Venues

Two journals already publish open-source research hardware: **HardwareX** (Elsevier) and the **Journal of Open Hardware** (JOH, Western Libraries). JOSS publishes research software, not hardware. JOSH does not claim to be the first or only venue for open hardware; it proposes a **different review model**:

> A free, short paper whose peer review takes place in the open, on the hardware repository itself, and checks whether the project can be understood, rebuilt, shown to work and reused, recording what each reviewer actually inspected, ran or built.

The facts below were checked against official sources on 12 December 2026 (see [sources](#sources)). Fees, metrics and policies change; check the current sources before relying on them.

## Comparison

| | HardwareX | JOH | JOSS | **JOSH** |
|---|---|---|---|---|
| Publishes hardware | Yes | Yes | No (software only) | Yes |
| Cost to authors | APC USD 980 (geographical pricing) | None (diamond open access) | None | None |
| Review visible to the public | No | No | Yes, on GitHub | Yes, on GitHub |
| Focus of review | Article and deposited design files | Mainly the paper; "a minimum level of quality check" on the documentation | The repository: reviewers install and run the software | The repository and the paper: documentation, rebuildability and evidence |
| Reports what reviewers inspected, ran or built | No published standard | No published standard | Implicit (functionality must be verified) | Yes: evidence levels, build status and rebuildability judgement |
| Paper format | Long structured template (Word/LaTeX) | Word template, up to 4,500 words | Markdown, 750–1,750 words | Markdown in the repository, 750–3,000 words |
| Improvements land in the project | Indirectly | Indirectly | Yes, through issues and pull requests | Yes, through issues in the repository |

## Venue profiles

### HardwareX

- **Scope:** "the design, construction and customization of scientific devices and equipment"; hardware articles must demonstrate "a specific scientific application".
- **Format:** structured *Hardware Articles* using the journal template (specifications table, hardware description, design files, bill of materials, build and operation instructions, validation and characterization).
- **Openness:** designs under an open hardware licence, deposited in OSF, Mendeley Data or Zenodo; OSHWA certification encouraged.
- **Review:** anonymous, with private reports (secondary source; the guide for authors does not state the model in the excerpts available).
- **Cost:** gold open access, APC USD 980 excluding taxes (journal homepage), with geographical pricing.
- **Standing:** since 2017; Impact Factor 1.9 (2025) and CiteScore 4.6 (journal homepage); about 115 articles in 2025 (secondary source).

### Journal of Open Hardware

- **Scope:** "open hardware research and development", including technical, legal, scientific, educational, economic and sociocultural aspects; associated with the Gathering for Open Science Hardware (GOSH) community.
- **Article types:** Hardware Metapapers (4,500 words), Issues in Open Hardware (6,000), Educational Hardware (4,500) and Reviews (5,000), limits including references.
- **Documentation:** must be deposited in a recommended repository and cover sources, intermediate files, audience, functionality, design rationale, assembly, calibration and testing, parts and custom parts. Reviewers "mainly assess the accuracy and quality of the metadata rather than the documentation", with "a minimum level of quality check on this documentation". Licences must meet the OSHWA definition.
- **Review:** peer review by the open science hardware community; reports are not public.
- **Cost:** "Diamond Open Access, without fees for the authors or the readers". ISSN 2514-1708; indexed in DOAJ, ERIH PLUS and Crossref, among others.
- **Volume:** 11 submissions, 5 acceptances and a mean of 282 days from submission to publication in 2022 (journal statistics); 4–9 items per year in 2023–2026.

### Journal of Open Source Software

- **Scope:** research software only.
- **Model:** free; short Markdown papers of 750–1,750 words; open review in GitHub issues with an editorial bot; reviewers must install the software and verify its core functionality; repositories need six months of public history.
- **Relevance:** JOSS shows that lightweight, open, repository-centred review can work at scale. Its criteria are designed for software that a reviewer can install, not for objects that have to be bought, made and measured. JOSH adapts the model to hardware.

## What JOSH offers

1. **Open review of hardware.** Every report, response and decision is public, as in JOSS, so the review is itself evidence of quality and a resource for other hardware authors.
2. **The documentation is reviewed, not only the paper.** Reviewers work in the repository and answer four questions: can it be understood, rebuilt, shown to work and reused? See [peer review](peer-review.md).
3. **Honest reporting of what review established.** Each reviewer states whether they inspected, executed/tested or independently reproduced the work, and the build status is recorded.
4. **Improvements land in the project**, through issues in the author's repository.
5. **Low cost and low burden.** No fees; a short Markdown paper in the repository, compiled automatically; detailed documentation stays where users of the hardware will find it.

## Limits

JOSH does not yet have a publication record, ISSN, article DOIs or indexing; for authors who need indexed outputs now, HardwareX and JOH remain stronger options. JOH is free and community-run and shares part of JOSH's motivation, and JOSH would welcome collaboration with it and with the GOSH community. Open review may not suit every author or reviewer. Turnaround times cannot be compared until JOSH has completed enough reviews.

## Sources

Accessed 12 December 2026.

- HardwareX homepage (APC, metrics): <https://www.sciencedirect.com/journal/hardwarex> — automated access was blocked; details were taken from search-engine excerpts of the official page.
- HardwareX guide for authors: <https://www.sciencedirect.com/journal/hardwarex/publish/guide-for-authors> (same caveat).
- HardwareX templates: <https://zenodo.org/records/4792320>.
- HardwareX article count (secondary source): <https://researcher.life/journal/hardwarex/14116>.
- JOH, About: <https://ojs.lib.uwo.ca/index.php/openhardware/about>.
- JOH, Submissions: <https://ojs.lib.uwo.ca/index.php/openhardware/about/submissions>.
- JOH, Archives: <https://ojs.lib.uwo.ca/index.php/openhardware/issue/archive>.
- JOSS review criteria: <https://joss.readthedocs.io/en/latest/review_criteria.html>.
- JOSS submission guidelines: <https://joss.readthedocs.io/en/latest/submitting.html>.
