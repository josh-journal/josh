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
short-paper model, not an indexing requirement. Final length, article types
and metadata schema will be set after the editorial and manuscript pilots.
For a review, describe the research question, search and selection methods,
sources, comparative criteria, synthesis and limitations; provide supporting
materials when applicable and lawful.

### Draft manuscript templates

The following Markdown files are copyable starting points, inspired by the
JOSS ``paper.md`` approach. Choose the contribution type, copy the file to
your own working materials as ``paper.md``, replace the placeholders and
provide a ``paper.bib`` bibliography. Indicate non-applicable sections with
a reason. These are editorial drafts, not tested JOSH compiler inputs or
permission to submit; the final metadata schema and renderer remain to be
validated.

- [Hardware metapaper](templates/hardware-metapaper.md) —
  {download}`download Markdown <templates/hardware-metapaper.md>`
- [Hardware-focused dataset](templates/hardware-dataset.md) —
  {download}`download Markdown <templates/hardware-dataset.md>`
- [Hardware-focused protocol](templates/hardware-protocol.md) —
  {download}`download Markdown <templates/hardware-protocol.md>`
- [Critical review](templates/hardware-review.md) —
  {download}`download Markdown <templates/hardware-review.md>`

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
