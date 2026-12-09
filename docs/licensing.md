# Open Science, Artifact Availability and Licensing

**Status:** Draft for legal/editorial review

## 1. General principle

The journal should favour open, inspectable and reusable artifacts. Authors must state what is available, under which licence, where it is hosted and which parts cannot be shared.

The proposed scope uses the [OSHWA definition](https://www.oshwa.org/definition/) as a reference. OSHWA certification is encouraged but is not proposed as a publication requirement, and does not replace review of the submitted artifact. The precise openness requirements and treatment of exceptions remain subject to editorial and legal review.

## 2. Separate licence layers

A submission may contain distinct materials:
- hardware design documentation and source files;
- firmware and software;
- written documentation and images;
- datasets and test results;
- article text.

Authors must identify the licence for each layer. Do not assume that a software licence automatically covers hardware design files.

## 3. Hardware licences

The journal should not mandate a single hardware licence until a legal and community review has been completed. Consider established hardware licences (including CERN Open Hardware Licence families and TAPR Open Hardware Licence) and assess compatibility with intended reuse, attribution, patent provisions and contribution workflows.

## 4. Software

Software/firmware should use a recognized open-source software licence where possible. Record dependencies and their licences. Reviewers should not be asked to make a legal determination, but unclear rights are a publication blocker.

## 5. Documentation and data

Documentation may use an appropriate Creative Commons licence. Data should use a suitable open data licence where lawful and ethically permissible. Personal, confidential, export-controlled or otherwise restricted data must not be exposed.

## 6. Availability and preservation

Before publication, deposit the exact reviewed artifact or supporting research materials, where applicable, in a suitable archival repository with a version-specific persistent identifier. [Zenodo](https://help.zenodo.org/docs/deposit/about-records/) is a recommended general-purpose option; equivalent preservation services are acceptable. A Git repository alone is not a preservation archive. Link the article and archived record when possible, and distinguish preservation of the artifact from preservation of the journal article.

Git is not required: dated design revisions, documentation, test records or releases may demonstrate development. The proposed six-month public-availability and activity screen applies to hardware, datasets and protocols, not reviews; see [scope](scope.md#6-public-development-and-maturity). The journal must decide who is responsible for DOI registration, metadata deposits, long-term preservation and link maintenance.

Make data and methods needed to assess central claims available when lawful and ethically permissible. State their location, version, licence and any justified restrictions. If essential evidence cannot be reviewed, editors must request an assessable alternative or decline unsupported claims rather than waive the issue silently.

## 7. Third-party components

Authors must identify third-party CAD models, libraries, firmware, images, datasets and components, with attribution and licence information. Proprietary components may be acceptable if they do not prevent meaningful inspection or reproduction, but their effect must be disclosed.

## 8. Exceptions

Any non-open component or access restriction must be justified, bounded and approved by the editor. If a restriction prevents review of a central claim, the submission may be declined.
