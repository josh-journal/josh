# Preparing Your Repository

Reviewers spend most of their time in your repository: it must let someone outside the project understand, rebuild, verify and reuse the hardware.

## Minimum contents

As applicable to the hardware:

1. **Editable design sources**: schematics, PCB layouts and CAD models in their native formats, not only images or PDFs. Name the tools and versions used.
2. **Manufacturing outputs**: Gerbers and drill files, STL/STEP files, drawings and fabrication notes.
3. **Bill of materials** (see [below](#bill-of-materials)).
4. **Assembly and commissioning instructions**, with the tools, skills, facilities, approximate cost and time needed.
5. **Firmware and software**: sources, dependencies with versions, and build and installation instructions.
6. **Test evidence**: test procedures, data and analysis scripts; calibration and uncertainty where relevant (see [below](#test-evidence)).
7. **Limitations and maintenance**: operating limits, known failure modes, maintenance needs.
8. **Safety information** in proportion to the intended use.
9. **Licences** for each kind of material (see [licensing and archiving](licensing-and-archiving.md)).
10. **A release** identifying exactly the version to be reviewed.

Not every item applies to every project. Say in the README which items do not apply and why.

## Suggested structure

This is a suggestion, not a requirement:

```text
project/
├── README.md          # what it is, who it is for, where everything is
├── LICENSES/
├── hardware/          # editable sources and manufacturing outputs
├── firmware/
├── software/
├── docs/              # assembly, operation, calibration, safety
├── tests/             # test procedures, data and scripts
├── BOM.csv
├── CITATION.cff
├── paper.md
└── paper.bib
```

## Bill of materials

For each part give a description, quantity, manufacturer and part number (or an equivalent specification for generic parts), a stable sourcing reference where possible, and alternatives. State whether a substitution affects performance and flag obsolete or hard-to-source parts. A cost with currency and date is useful. Avoid relying only on retailer links, which change.

## Test evidence

For each claim about function or performance, describe the equipment and its calibration status, the setup and conditions, the procedure and acceptance criteria, and the results with uncertainty where relevant. Include raw data and analysis scripts where appropriate and lawful. Separate measured results from simulations or predictions.

## Build status

Record in the README and the paper whether the reviewed version is **not yet built**, **built by the authors** (how many units, when) or **built independently** (by whom, with evidence such as photos, issues or reports). Independent builds are valuable evidence, but they are not required.

## The repository during review

Reviewers open issues in your repository for problems they find. Keep the repository open to issues from outside users during the review, respond to them, and make a new release when you have addressed the comments.
