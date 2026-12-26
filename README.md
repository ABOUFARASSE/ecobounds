# ECOBOUNDS — Partial identification and policy microsimulation in Stata

**Version 0.7.1 | Badr Aboufarasse, PhD | MIT**

ECOBOUNDS computes identification bounds for weighted finite-state allocation models, robust policy contrasts, and distributional vulnerability under incomplete information. It is designed for applied economics, including environmental and energy policy, household welfare and microsimulation.

[Project website](https://aboufarasse.github.io/ecobounds/) · [Repository](https://github.com/ABOUFARASSE/ecobounds) · [User manual](docs/USER_MANUAL.pdf) · [Validation](VALIDATION.md) · [Citation](CITATION.cff)

## Install locally
Requires Stata 17 or later; version 0.7.1 passed native validation on Stata 17 IC for Windows. No external Stata add-ons are required. Extract this ZIP, then in Stata:
```stata
net install ecobounds, from("C:/path/to/ECOBOUNDS_0.7.1") replace
which ecobounds
ecobounds buildinfo
help ecobounds
```
Replace the path with the folder containing ecobounds.pkg. Expected build: 0.7.1.
Online GitHub installation (current main branch; confirm the build afterward):
```stata
net install ecobounds, from("https://raw.githubusercontent.com/ABOUFARASSE/ecobounds/main/") replace
```
For a fixed version, use the corresponding release tag when available or a pinned commit. SSC listing and acceptance are not claimed.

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

## Citation
Aboufarasse, Badr (2026). ECOBOUNDS: Partial Identification for Policy Microsimulation. Stata software, version 0.7.1. https://github.com/ABOUFARASSE/ecobounds. See CITATION.cff. MIT license; no DOI for this release or SSC approval is asserted. Third-party survey data are not included.

## Support
Report a reproducible synthetic example, Stata version, OS, build identifier and error code via the repository issues page. Do not upload confidential household data.
