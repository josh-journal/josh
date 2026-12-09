# Submitting to JOSH

**Status:** Draft for pilot

## 1. Before submitting

Authors should ensure:
- the contribution is within JOSH scope, including the specific criteria for hardware-focused datasets and protocols;
- for hardware metapapers, datasets and protocols, the contribution repository is publicly accessible on GitHub or an equivalent platform and meets the proposed [six-month maturity screen](scope.md#6-public-development-and-maturity); reviews are exempt from the age requirement and should make supporting methods and materials public when applicable;
- the applicable source files, documentation, evidence and licences are included;
- the exact version of the artifact or applicable review materials is identified;
- for a hardware-focused dataset or protocol, the associated open hardware and its exact version and configuration are identified;
- known limitations and relevant safety considerations are disclosed;
- all authors approve the submission and contribution statement.

## 2. Suggested repository contents

Adapt to the artifact:
```text
project/
├── README.md
├── LICENSES/
├── hardware/
│   ├── source/
│   └── manufacturing/
├── firmware/
├── software/
├── documentation/
│   ├── assembly.md
│   ├── operation.md
│   ├── troubleshooting.md
│   └── safety.md
├── tests/
├── data/
├── BOM.csv
├── CITATION.cff
└── paper.md
```

This is a suggested structure, not a rigid requirement.

## 3. Article content

The article should explain, as appropriate to the contribution type:
1. Summary and intended application.
2. Statement of need.
3. State of the field and related designs, including a benefit beyond cost reduction.
4. Technical contribution: hardware architecture, design choices and trade-offs, or the hardware-focused dataset/protocol, methods and relationship to the specific hardware.
5. Implementation and configuration: intended users, skills, resources, key fabrication choices and alternatives considered for hardware, or experimental setup, calibration and procedures for datasets/protocols.
6. Verification and performance: methods, relevant measurements, uncertainty, results and comparison supporting the claims.
7. Build and reproduction status, availability and licensing; distinguish author-built, not-yet-built and independently reproduced work from reviewer checks.
8. Limitations, safety and maintenance.
9. References and acknowledgements.

The technical sections must give enough context to assess the contribution,
reasoning, evidence and limitations, not merely assert that documentation
exists. Detailed source files, BOMs, procedures and data remain in the
repository and are reviewed there. This is a proposed adaptation of the
short-paper model, not an indexing requirement. The limits and metadata
below are agreed for drafting but remain subject to editorial and host
approval; no automated enforcement or submission service is available.
For a review, describe the research question, search and selection methods,
sources, comparative criteria, synthesis and limitations; provide supporting
materials when applicable and lawful.

### Draft manuscript templates

The following Markdown files are copyable starting points, inspired by the
JOSS ``paper.md`` approach. Choose the contribution type, copy the file to
your own working materials as ``paper.md``, replace the placeholders and
provide a ``paper.bib`` bibliography. Indicate non-applicable sections with
a reason. These are editorial drafts, not permission to submit. The upstream
renderer can be used for compatibility tests only; the JOSH renderer and
metadata integration are not yet operational.

- [Hardware metapaper](templates/hardware-metapaper.md) —
  {download}`download Markdown <templates/hardware-metapaper.md>`
- [Hardware-focused dataset](templates/hardware-dataset.md) —
  {download}`download Markdown <templates/hardware-dataset.md>`
- [Hardware-focused protocol](templates/hardware-protocol.md) —
  {download}`download Markdown <templates/hardware-protocol.md>`
- [Critical review](templates/hardware-review.md) —
  {download}`download Markdown <templates/hardware-review.md>`

### Length

For hardware metapapers and hardware-focused datasets and protocols, use
**750–3,000 words**. For critical reviews, use **1,500–5,000 words**.
Count the summary, main text, declarations and acknowledgements; exclude the
title and YAML metadata, reference list, figure and table captions, and table
cells. Include essential evidence in the article and use the repository for
detailed methods and build documentation. Editors must check the count
manually until a JOSH-specific counter is validated.

### Manuscript metadata

Put YAML metadata between the opening ``---`` lines of ``paper.md``:

- ``title``: a descriptive plain-text title.
- ``abstract``: a concise summary for a non-specialist, included in the word
  count and stored in metadata so it can also appear in JATS. Do not duplicate
  the same abstract in a separate body section.
- ``contribution_type``: one of ``hardware-metapaper``, ``hardware-dataset``,
  ``hardware-protocol`` or ``hardware-review``. This field is a JOSH
  editorial requirement; upstream Inara does not automatically implement it.
- ``tags``: three to six distinct research-relevant keywords.
- ``authors``: all authors' names and affiliation indices, with exactly one
  corresponding author marked ``corresponding: true``. Authors may include
  an ``orcid`` identifier.
- ``affiliations``: an indexed institution and country for each author;
  independent authors may state “Independent researcher” and country.
- ``date``: draft date in the format ``10 December 2026``; production must
  replace it with the actual publication date before publication.
- ``bibliography``: the relative path to the BibTeX file, normally ``paper.bib``.

Include references as Pandoc citations such as ``[@reference-key]`` and a
``References`` heading. Put contribution-specific versions, licences, data
availability, reproduction status and declarations in the manuscript body
as shown by the selected template; do not put email addresses or confidential
conflict details in the public manuscript or repository. Corresponding-author
contact information must be collected separately through a suitable private
channel before real submissions can open. The publication workflow must
decide and obtain any necessary consent for public contact metadata; the
upstream JATS test emitted an empty corresponding-author email element and
is not a publication-ready JOSH record.

## 4. Bill of materials

Provide part description, quantity, manufacturer/part number, sourcing link where stable, alternatives, cost/date/currency where useful, and whether a substitution affects performance. Avoid relying solely on retailer links.

## 5. Test evidence

Describe test equipment, calibration status, setup, environmental conditions, procedure, acceptance criteria, results and uncertainty where relevant. Include raw data or scripts where appropriate and lawful.

## 6. Versioning and archiving

Identify the exact contribution version reviewed and, for datasets or protocols, the hardware version and configuration studied. Before publication, archive the exact reviewed artifact or supporting research materials, where applicable, in a suitable preservation repository with a version-specific persistent identifier. Recommend [Zenodo](https://help.zenodo.org/docs/deposit/about-records/), or an equivalent repository with suitable licences, version-specific identifiers and a preservation policy. A moving default branch is not sufficient. Link the article and archived record to one another when the relevant identifiers are available. Publication cannot begin until this workflow is operational.

[DocuBricks](https://ojs.lib.uwo.ca/index.php/openhardware/about) is a hardware-specific documentation option listed by JOH; its current availability and preservation arrangements have not been independently verified. Assess those before relying on it as the sole archive. Repository choice is not limited to any one provider.

## 7. Licensing

Declare separate licences for:
- hardware design files;
- firmware/software;
- documentation and images;
- datasets.

Do not assume one licence is appropriate for every artifact type. Ensure rights to submit all included material.

## 8. Review process

Authors should expect a completeness/scope screen, technical peer review, revision requests and a final editorial decision. Review duration cannot be promised until editorial capacity and pilot data are available.
