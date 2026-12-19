# Preparing Your Paper

The paper is a short Markdown file, `paper.md`, kept in your repository with a BibTeX bibliography, `paper.bib`, in the style of [JOSS papers](https://joss.readthedocs.io/en/latest/paper.html). Its job is to explain and justify the hardware to a researcher who has not seen it: the design files and full instructions stay in the repository.

Start from the [hardware paper template](paper-template.md) ({download}`download <../templates/hardware-paper.md>`).

## Length

**750–3,000 words**, counting the abstract, main text, declarations and acknowledgements, and excluding the title, metadata, references, figure captions and tables.

## Sections

| Section | Content |
|---|---|
| Statement of need | The research problem, the intended users and why this hardware is needed; the benefit beyond cost reduction. |
| State of the field | Existing open and commercial alternatives, prior designs this work builds on, and what is different. |
| Hardware description | Architecture, main components and interfaces, design decisions, trade-offs and alternatives considered. |
| Building the hardware | What is needed to rebuild it (skills, tools, facilities, cost, time, critical parts), a summary of the procedure, and the **build status**. |
| Validation | How the hardware was shown to work for its purpose: methods, conditions, calibration, results and uncertainty; measured results separated from predictions. |
| Limitations and safety | Operating limits, failure modes, maintenance, untested assumptions, hazards and safe operation. |
| Availability | Repository, reviewed release, archive DOI and licences for each kind of material. |
| Author contributions and declarations | Contributions (e.g. CRediT), funding, competing interests, ethics approvals and material use of generative AI. |
| Acknowledgements and references | |

The technical sections must give enough substance for reviewers to assess the contribution and the evidence, not only point to the repository. If a section does not apply, keep the heading and say why.

## Metadata

Put the metadata in a YAML block at the top of `paper.md`, between `---` lines:

- `title`: descriptive, plain text;
- `abstract`: one paragraph for a non-specialist (not repeated in the body);
- `tags`: three to six keywords;
- `authors`: name, `affiliation` index, optional `orcid`, and exactly one `corresponding: true`;
- `affiliations`: institution and country, or "Independent researcher" and country;
- `date`: in the form `12 January 2027`;
- `bibliography`: `paper.bib`.

Do not put email addresses or other private information in the paper: contact details are collected privately.

## Figures and references

Include figures (photos of the hardware, block diagrams, key results) as image files in the repository and reference them with Markdown, e.g. `![Caption.](figures/setup.png)`. Cite with Pandoc syntax, e.g. `[@smith2024]`, and give DOIs in `paper.bib` wherever they exist.

## Draft PDF

During review, the editorial bot compiles a draft PDF from your `paper.md`. You can ask for a new one at any time in the review issue with `@josh-editorialbot generate pdf`.
