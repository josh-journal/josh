# Licensing and Archiving

## Licences

A hardware project contains different kinds of material, and one licence rarely fits all of them. State a licence for each layer, for example in a `LICENSES/` folder and the README:

| Material | Common choices |
|---|---|
| Hardware design files | [CERN Open Hardware Licence v2](https://ohwr.org/cern_ohl_s_v2.txt) (-S, -W or -P), [TAPR OHL](https://tapr.org/the-tapr-open-hardware-license/), [Solderpad](https://solderpad.org/licenses/) |
| Firmware and software | an [OSI-approved licence](https://opensource.org/licenses) such as MIT, Apache-2.0 or GPL-3.0 |
| Documentation and images | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) or CC BY-SA 4.0 |
| Data | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) or [CC0](https://creativecommons.org/publicdomain/zero/1.0/) |

The licences must meet the [OSHWA open-source hardware definition](https://www.oshwa.org/definition/): they must permit others to study, modify, distribute, make and sell the hardware. JOSH does not require a particular licence. A software licence does not automatically cover hardware design files.

The paper itself will be published under [CC BY 4.0](../about/open-access.md).

## Third-party components

Identify third-party CAD models, libraries, firmware, images, datasets and components, with their attribution and licences. Proprietary components (for example a commercial sensor module) are acceptable if they do not prevent meaningful inspection or reproduction; disclose their effect and any alternatives. Make sure you have the right to share everything in the repository.

## Restrictions

Any non-open part, or any restriction on access, must be justified and agreed with the editor. Personal, confidential or export-controlled data must not be published. If a restriction prevents reviewers from assessing a central claim, the submission may be declined.

## Archiving

A Git repository is not a preservation archive, and a moving default branch does not identify what was reviewed. Before acceptance, archive the **exact reviewed release** in a preservation repository that issues a version-specific DOI, such as [Zenodo](https://zenodo.org) (which can archive GitHub releases automatically), [OSF](https://osf.io) or an institutional repository.

The archive should:
- contain the reviewed release of the design files, documentation, firmware and data;
- have the same title and authors as the paper;
- use open licences matching the repository.

Give the editor the archive DOI; the bot records it in the review issue. After publication, add the paper's reference to your README and `CITATION.cff`.
