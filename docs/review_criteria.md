# Hardware Review Framework

**Status:** Core proposal for pilot testing

## 1. Purpose

The review should assess the technical substance, evidence and research relevance of a contribution, not merely the presence of document sections. It should establish whether the contribution is sufficiently documented, technically credible, testable and reusable for its stated purpose. It is not a regulatory certification and does not guarantee independent reproduction.

Use the common dimensions below as applicable, with the appropriate hardware,
hardware-focused dataset/protocol or critical review module. At least two independent reviewers
should jointly cover hardware design or operation, the research application,
and the methods and evidence being assessed; add specialist expertise where
risks or claims require it. The handling editor records the coverage and
unresolved gaps. The [editor profiles](editing.md#8-expertise-profiles-for-recruitment-and-assignment) guide assignment.

## 2. Three evidence levels

Every review report should distinguish:
- **Inspected:** reviewer examined files, documentation, calculations or logs.
- **Executed/tested:** reviewer ran software, simulations or tests, or witnessed/ran a defined test.
- **Independently reproduced:** reviewer or a separate party built or assembled the artifact and evaluated it.

Do not label a design “reproduced” if only its CAD files were inspected.

## 3. Core review dimensions

### A. Contribution and need
- Is the problem and intended use clear?
- Is the contribution meaningful relative to existing alternatives?
- Does it offer a substantive benefit beyond cost reduction alone?
- Are prior designs and dependencies acknowledged?
- Are limitations stated?

### B. Design completeness
- Are editable source files available?
- Are file formats and tool versions identified?
- Are design decisions and interfaces explained?
- Are target users, required skills, tools, resources and alternatives considered stated?
- Are critical dimensions, tolerances and constraints specified?

### C. Buildability and sourcing
- Is there a complete, versioned BOM?
- Are manufacturer part numbers, quantities and alternatives given?
- Are fabrication/assembly instructions adequate?
- Are special tools, skills, facilities and costs disclosed?
- Are obsolete or hard-to-source components identified?

### D. Firmware and software
- Are source files, dependencies and build instructions available?
- Are versions, configuration and interfaces documented?
- Are tests and known limitations provided?
- Are licences compatible and clear?

### E. Functionality and performance
- Are functional claims supported by measurements or tests?
- Are test methods, equipment and conditions documented?
- Are calibration and uncertainty addressed where relevant?
- Are raw or processed data available where appropriate?
- Are failure modes and operating limits described?
- If the hardware has not been built, do credible analysis, simulation or other evidence support the limited claims without implying measured performance?

### F. Reproducibility and reuse
- Could a suitably equipped independent group attempt a build?
- Are expected outputs and acceptance tests defined?
- Are deviations and substitutions documented?
- Is the repository versioned and archived or otherwise preserved?
- Are contribution and maintenance processes clear?

### G. Safety, ethics and compliance
- Are foreseeable hazards identified?
- Are safe operating procedures and warnings provided?
- Are regulatory or standards claims accurate and appropriately qualified?
- Are privacy, cybersecurity, human/animal research or dual-use issues addressed where relevant?

## 4. Artifact-specific modules

Use modules only when relevant:
- PCB/electronics: schematics, PCB source, Gerbers, stack-up, design rules, assembly files, test points, power budget, thermal analysis, EMC considerations.
- Mechanical: editable CAD, neutral exports, drawings, materials, tolerances, manufacturing process, assembly sequence, load/structural evidence.
- Instrumentation: measurement range, accuracy, resolution, calibration, uncertainty, traceability and reference instruments.
- Robotics/mechatronics: kinematics, actuators, control architecture, safety interlocks, repeatable test environment.
- RF: frequency range, antenna/measurement setup, calibration, shielding, emissions and regulatory considerations.
- Embedded/FPGA: source, toolchain, constraints, timing, interfaces, programming and recovery procedures.
- 3D-printed parts: material, printer/process parameters, orientation, infill, post-processing and mechanical limitations.

### Hardware-focused dataset or protocol

- Identify the open hardware, exact version, configuration and the
  contribution's own version and public repository.
- Explain the substantial improvement to the hardware or the limits of use
  established, its research relevance and the intended application. Data
  merely generated with hardware do not qualify on their own.
- Assess the methods, reference standards, equipment, calibration, conditions,
  sampling, analysis, uncertainty and applicability as relevant to the claims.
- Inspect the data, analysis scripts and protocol needed to assess the
  conclusions; verify licences, provenance and lawful availability.
- State what analysis or protocol was independently executed or checked,
  what could not be verified and why. Physical reproduction is not assumed.

Reviewers should challenge whether methods and evidence support the claims,
request clarification or revision, and identify gaps beyond their expertise.
When essential evidence cannot be reviewed, escalate rather than marking
the criterion complete.

### Critical review of open hardware

- Assess the research question, relevance and substantive synthesis or comparison.
- Examine search sources, selection and exclusion criteria, coverage and potential biases.
- Check the evidence behind comparative claims, versions, methods and limitations; distinguish source reports from independent tests by the review authors.
- Inspect supporting sources, extracted data and analysis when applicable and lawful; document restrictions and unresolved gaps.

## 5. Review outcomes

Proposed outcomes:
- Accept;
- Minor revisions;
- Major revisions;
- Reject;
- Out of scope / transfer suggestion.

Acceptance requires that mandatory criteria are met or that any justified exception is explicitly approved by the handling editor and documented.

## 6. Reproduction expectations

Physical reproduction should not be mandatory for every submission. It can be expensive, slow or unsafe. The editor agrees proportionate checks with reviewers before review, records what was feasible and escalates unsupported central claims. Instead:
- require authors to provide enough material for reproduction;
- ask reviewers to assess buildability;
- require physical reproduction for selected high-impact or high-risk claims where feasible;
- allow a documented “not independently reproduced” status;
- consider a separate reproducibility badge or statement only after policy and criteria are validated.

Separately report the artifact's build history: **not yet built** if no build
exists, and whether it has been **built by the authors** and/or **built by an
independent party**, with evidence, version and date where known. A design
may have both author and independent builds. These are reported artifact
states, not reviewer evidence levels or a certification. If no physical build
exists, identify what design analysis or simulation has been performed and do
not claim measured performance or proven physical buildability.

## 7. Risk-proportionate review

Classify the artifact's intended use and hazard profile. Low-risk educational fixtures need a different depth from high-voltage instruments or clinical devices. High-risk submissions require qualified reviewers and may be declined if safe review is not possible.

## 8. Pilot checklist scoring

For pilot evaluation only, use a 0–2 scale:
- 0 = absent or inadequate;
- 1 = partial / needs clarification;
- 2 = adequate for stated use;
- N/A = not applicable, with reason.

Do not use a numeric total as an automatic acceptance score. Editorial judgement and mandatory gates take precedence.

## 9. Pilot validation

Test this framework on at least 5–10 diverse artifacts, including examples that should pass, require revision and be out of scope. Ask at least two reviewers to independently apply the checklist and compare interpretation, burden and disagreement.
