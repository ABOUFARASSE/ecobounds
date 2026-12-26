# ECOBOUNDS — Partial identification and policy microsimulation in Stata

**Computational build 0.7.1 | Documentation revision 0.7.2-doc | Badr Aboufarasse, PhD | MIT**

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25656569.svg)](https://doi.org/10.5281/zenodo.25656569)

ECOBOUNDS computes identification bounds for weighted finite-state allocation models, robust policy contrasts, and distributional vulnerability under incomplete information. It is designed for applied economics, including environmental and energy policy, household welfare and microsimulation.

[Project website](https://aboufarasse.github.io/ecobounds/) · [Repository](https://github.com/ABOUFARASSE/ecobounds) · [Extended user manual (PDF)](docs/USER_MANUAL.pdf) · [Application replication files](docs/ECOBOUNDS_0.7.1_MANUAL_REPLICATION.zip) · [Validation](VALIDATION.md) · [Citation](CITATION.cff) · [Zenodo](https://doi.org/10.5281/zenodo.25656569) · [Release v0.7.1](https://github.com/ABOUFARASSE/ecobounds/releases/tag/v0.7.1)

## Installation

Install the SSC package (availability confirmed by the author). The updated help files become available through SSC once the archive maintainer processes the update:

```stata
ssc install ecobounds, replace
ecobounds buildinfo
help ecobounds
```

To install the latest documentation directly from GitHub after publication on main:

```stata
net install ecobounds, from("https://raw.githubusercontent.com/ABOUFARASSE/ecobounds/main/") replace
ecobounds buildinfo
help ecobounds
```

Requires Stata 17 or later; version 0.7.1 passed native validation on Stata 17 IC for Windows. No external Stata add-ons are required. Extract this ZIP, then in Stata:
```stata
net install ecobounds, from("C:/path/to/ECOBOUNDS_0.7.1") replace
which ecobounds
ecobounds buildinfo
help ecobounds
```
Replace the path with the folder containing ecobounds.pkg. Expected build: 0.7.1.
Online GitHub installation (pinned, published version 0.7.1):
```stata
net install ecobounds, from("https://raw.githubusercontent.com/ABOUFARASSE/ecobounds/v0.7.1/") replace
```
The archived software release is identified by the version-specific DOI https://doi.org/10.5281/zenodo.25656569. SSC availability was confirmed by the author; archive inclusion is not peer review. The documentation revision does not change the pinned v0.7.1 release.

## Quick demonstration
```stata
ecobounds gap, cp(600) cn(400) dp(200) dn(50) total(150) delta(.1)
return list
```
Expected identification bounds: 0.0347222222 and 0.2013888889 (proportions, not sampling confidence limits).
Run examples/quickstart.do and examples/example.do in a fresh session; both clear data.

## Features
- solve / compare / check / report: finite-state weighted identification bounds, common-coupling contrasts, feasibility and endpoint witnesses.
- infer / popinfer: assumption-specific confidence projections.
- clusterbands / costbands / bandinfer: simultaneous concentration bands and fixed-roster projection.
- gap / gapinfer / gapproj / gapbands: two-group vulnerability contrasts and uncertainty.
- ecobounds_cv: stylized compensating-variation loss model.

See the individual Stata help files for data formats, syntax and assumptions. Dense linear programming is memory intensive. This is not a general causal-identification, complex-survey, data-fusion or demand-estimation package. See [VALIDATION.md](VALIDATION.md) for precise evidence and limitations.

## Stata help and documentation revision

The 17 help pages include six new navigation entries: ecobounds_getting_started, ecobounds_methods, ecobounds_examples, ecobounds_postestimation, ecobounds_troubleshooting, and ecobounds_references. Open them with help. All 11 ado files are unchanged. Phase 13A RC1 passed 43/43 native checks on Stata 17 IC for Windows, and the author confirmed correct Viewer rendering. Phase 13B updates status text only; see [validation](VALIDATION.md) and [reproduction files](docs/ECOBOUNDS_0.7.2-doc_HELP_VALIDATION.zip).

## Extended applications and reproducibility

The [extended user manual](docs/USER_MANUAL.pdf) includes six reproducible synthetic applications: carbon pricing and welfare, energy poverty, unlinked population data, robust policy comparison, distributional weighting, and statistical uncertainty. The [replication archive](docs/ECOBOUNDS_0.7.1_MANUAL_REPLICATION.zip) contains a corrected Stata runner, independent reference endpoints and optional Python benchmark.

Author-reported native results on 26 December 2026: all six application blocks returned zero; the standalone witness check passed. The full extended-suite log was not independently inspected. See [VALIDATION.md](VALIDATION.md) for the recorded release validation and additional evidence.

Documentation updates on the main branch do not change the frozen v0.7.1 tag or Zenodo archive. The main-branch SHA256SUMS manifests cover the listed repository files, not the byte identity of the archived release ZIP.

## Citation
Aboufarasse, Badr (2026). *ECOBOUNDS: Partial Identification for Policy Microsimulation* (version 0.7.1) [Stata software]. Zenodo. https://doi.org/10.5281/zenodo.25656569. See [CITATION.cff](CITATION.cff). MIT license; SSC distribution does not imply scientific endorsement. Third-party survey data are not included.

## Support
Report a reproducible synthetic example, Stata version, OS, build identifier and error code via the repository issues page. Do not upload confidential household data.
