# Scope and Aims

**Status:** Draft for consultation; the proposed criteria are not approved editorial policy.

## 1. Aims

JOSH aims to publish peer-reviewed contributions to open-source hardware that are useful to research or research infrastructure in any discipline. Proposed article types are hardware metapapers, hardware-focused datasets, hardware-focused protocols and critical reviews of open hardware. These remain subject to pilot testing and editorial approval.

The central questions are whether the contribution addresses a research need and whether it is open, understandable, testable and reusable by its intended community. For hardware contributions, buildability and reproducibility are also central. Authors do not need to belong to an engineering discipline or present a new scientific discovery.

## 2. In-scope contributions

Subject to the criteria below:
- scientific instruments and laboratory apparatus;
- electronic designs, PCBs, analog/digital systems and embedded platforms;
- sensors, measurement systems and data-acquisition hardware;
- robotics, mechatronics and automation platforms;
- mechanical designs, fixtures, enclosures and experimental apparatus;
- open research infrastructure and modular hardware platforms;
- hardware-software systems where hardware is the primary contribution;
- validated adaptations or extensions of existing open hardware where the contribution is clearly identified;
- hardware-focused datasets or protocols linked to identifiable open hardware that demonstrate a substantial, relevant improvement to it or establish its limits of use, even without a new hardware design; for example, calibration or characterization evidence.
- critical reviews or comparisons of open hardware relevant to research, with a transparent method and a substantive synthesis or assessment.

Examples are not an exhaustive list of disciplines or artifact types. Educational hardware is assessed as hardware rather than as a separate article type, provided it addresses a research or research-infrastructure need. Match its editor and reviewers to the relevant educational and technical expertise.

## 3. Potentially out of scope

- consumer products with no clear research or research-infrastructure contribution;
- purely speculative designs without sufficient design detail or credible evidence for their stated claims;
- proprietary hardware for which essential design/build information cannot be inspected;
- simple assembly instructions for commodity kits without a substantial contribution;
- projects whose main contribution is software (potentially better suited to JOSS), or general-purpose datasets and protocols that do not demonstrate a relevant hardware improvement or establish its limits of use;
- designs that cannot be legally shared or reviewed;
- unsafe or unlawful projects, or projects whose publication would create unacceptable risks.

Datasets, protocols and software can also support a hardware submission. Borderline submissions require editorial judgement and a documented rationale.

## 4. Proposed initial scope screen

The following are proposed gates for pilot testing, not automatic acceptance criteria:

1. **Contribution type:** Is this a hardware metapaper, a hardware-focused dataset or protocol meeting the improvement/limits criterion, or a critical review of open hardware? Is any adaptation or extension clearly identified?
2. **Research relevance:** Is there a clear research or research-infrastructure need? Hardware, datasets and protocols must support their claims with actual use or convincing validation for that need; prior use in a research project is not required. A critical review must offer a substantive synthesis or comparison relevant to that need. Cost reduction alone is not sufficient: explain an additional substantive benefit for research, reuse or capability.
3. **Openness:** Are materials needed to assess and reuse the contribution accessible with clear rights and restrictions? For hardware, rights must permit study, modification, sharing and manufacture as applicable; identify third-party components.
4. **Evidence and reuse:** Are the contribution and associated hardware versions identifiable where applicable, with documentation and evidence proportionate to their intended use and claims? For reviews, are the selection, sources and synthesis sufficiently transparent to evaluate?
5. **Responsible review:** Can the contribution and its risks be assessed with appropriate expertise and a documented rationale?
6. **Public maturity:** For hardware, datasets and protocols, has the contribution's public repository been available for at least six months, with evidence of relevant activity during that period, as described below? Reviews are exempt from this age requirement.

An incomplete submission may be returned for clarification or revision; an out-of-scope submission may be declined. Passing this screen does not imply acceptance, certification or independent reproduction.

## 5. Minimum hardware artifact expectations

A submission should provide, as applicable:
1. editable source design files (not only rendered images or PDFs);
2. manufacturing outputs (Gerbers, drill files, CNC files, BOM, drawings, fabrication notes);
3. assembly and commissioning instructions;
4. firmware and software, with versions and licences;
5. test procedures, test data and measured results;
6. calibration information and uncertainty where relevant;
7. bill of materials with manufacturer part numbers or equivalent sourcing details;
8. known limitations, failure modes and maintenance considerations;
9. safety and risk information proportionate to intended use;
10. a versioned public repository and clear release identifier.

Not every artifact class needs every item. The author checklist must state which items apply and why any are absent.

For hardware-focused datasets and protocols, identify the exact hardware version and configuration, purpose, methods, conditions, data and analysis; substantiate the claimed improvement or limits of use and explain uncertainty and applicability. General research data generated using hardware, even if reproducible, are not sufficient on their own. The proposed review module is in [review criteria](review_criteria.md).

A physical build is not an automatic prerequisite. An unbuilt design may be considered if its detailed, open design and credible analysis, simulation or other suitable evidence support its limited claims and research relevance. State explicitly that it has not been built or physically tested, distinguish predicted from measured performance, and explain unverified build instructions, risks and limitations. A speculative claim or a simulation alone does not establish real-world performance, safety or buildability; editors may request further evidence or decline unsupported claims.

## 6. Public development and maturity

For hardware metapapers, datasets and protocols, propose that the submitted contribution's repository has been publicly accessible for at least six months before submission. GitHub or another equivalent public platform is acceptable. For a hardware-focused dataset or protocol, this applies to the submitted contribution's repository; identify the associated open hardware and its exact version separately.

Critical reviews do not need a six-month-old repository. They should make their methods, source list, selection decisions and any supporting data or analysis available in a public, versioned repository when applicable and lawful; disclose and justify restrictions.

Evidence of meaningful activity during that period may include dated documentation, design or manufacturing revisions, release notes, public test reports, calibration or build records, issues, or versioned files. Commit counts, a Git workflow, constant activity and public contributions by multiple developers are not required. The editor assesses the evidence and its relevance rather than relying on an automatic activity threshold. A newly public repository does not meet the six-month requirement solely because earlier private development is documented; it may be submitted after the public period is met.

## 7. Contribution and significance

A submission should explain:
- the problem or unmet need;
- intended users and research context;
- what is novel, improved, or made more accessible;
- a benefit beyond cost reduction alone;
- relationship to existing open and commercial alternatives;
- design choices and trade-offs;
- evidence that the hardware works for its stated purpose;
- expected reuse and limitations.

Novelty should not be equated solely with invention or with being the first tool of its kind. Reproducible, well-engineered adaptations may be valuable if the contribution and research need are explicit and substantial.

## 8. Openness and OSHWA

Use the [OSHWA open-source hardware definition](https://www.oshwa.org/definition/) as a reference when developing the journal's openness and licensing criteria. OSHWA certification is encouraged as useful supporting evidence but is not proposed as a publication requirement. Certification does not replace editorial assessment of the submitted version, its research contribution, evidence, reproducibility or safety. The final licensing and exceptions policy remains subject to review and approval.

## 9. Exclusions and safety

JOSH is not a certification service. Authors remain responsible for legal compliance, safe design, testing, warnings and suitability for their stated application. Editors may decline or restrict publication where the design presents material risks that cannot be responsibly assessed or communicated.

Medical, clinical, aerospace, high-voltage, laser, RF, chemical, biological, high-energy and other safety-critical hardware require additional domain expertise and careful claims. Publication must not be represented as regulatory approval or proof of clinical/operational safety.

## 10. Relationship to software

Firmware, FPGA logic, control software and analysis tools may be integral parts of a hardware submission. Their source, dependencies, tests and licences should be provided. If the software is independently substantial, authors may be encouraged to publish a companion software paper in an appropriate venue, subject to duplicate-publication rules.

## 11. Scope review

The founding editorial board should test this scope against at least 10 hypothetical or real candidate contributions from different disciplines, including non-engineering fields and standalone datasets and protocols. Record inclusion, exclusion and borderline decisions before finalizing the policy.
