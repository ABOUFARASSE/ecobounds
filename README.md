# ECOBOUNDS — Partial identification and policy microsimulation in Stata

**Software version 0.7.2 | Stata 17+ | MIT | Badreddine (Badr) Aboufarasse**

ECOBOUNDS computes weighted finite-state identification bounds, robust policy comparisons, allocation witnesses, and assumption-specific uncertainty projections under incomplete information.

[Project website](https://aboufarasse.github.io/ecobounds/) · [User manual](docs/USER_MANUAL.pdf) · [Synthetic validation and examples](docs/ECOBOUNDS_0.7.2_VALIDATION.zip) · [Validation](VALIDATION.md) · [Citation](CITATION.cff)

## Install
For reproducibility use the published fixed GitHub tag:
```stata
clear all
net install ecobounds, from("https://raw.githubusercontent.com/ABOUFARASSE/ecobounds/v0.7.2/") replace
ecobounds buildinfo
help ecobounds
```
Expected build 0.7.2. For an extracted archive, use the directory containing ecobounds.pkg instead. SSC still distributes version 0.7.1; do not use ssc install to obtain 0.7.2 until an SSC update is announced.

## Features
- solve / compare / check / report: weighted finite-state bounds, common coupling, feasibility and endpoint witnesses.
- infer / popinfer: assumption-specific confidence projection.
- clusterbands / costbands / bandinfer: simultaneous bands and fixed-roster projection.
- gap / gapinfer / gapproj / gapbands: two-group vulnerability contrasts and uncertainty.
- ecobounds_cv: stylized compensating-variation loss model.

```stata
ecobounds gap, cp(600) cn(400) dp(200) dn(50) total(150) delta(.1)
return list
```
Expected bounds 0.0347222222 and 0.2013888889 (proportions, not sampling confidence limits).

## Numerical robustness
Version 0.7.2 normalizes by the positive maximum absolute objective coefficient (or 1 for an all-zero objective) in four existing scaling paths, including small objectives. No change to feasible sets, solver tolerances, retry logic, weighting, witness schema or output units. No third-party Stata packages are needed. Dense LP can be memory-intensive. Not a general causal estimator, demand estimator or complex-survey inference package.

The release build 0.7.2 passed all 12 master blocks and 1,790 detailed test records on Stata 17 Windows x86-64 (27 December 2026), including 450 historical benchmarks, 599 extended actions, 324 scale checks and 33 GHS aggregate-derived checks. Counts overlap; timing includes repeated runs and warmups. The 28 installed ado/help files matched the distributed sources after newline normalization, and the author confirmed correct Viewer rendering and help links. The curated validation evidence excludes GHS aggregate rows and private logs. See [archive provenance](ARCHIVE_PROVENANCE.md) for the distinction between the release asset, automatic archived snapshot and documentation update. No peer review, other platform certification or guarantees for arbitrary ill-conditioning are claimed.

## Citation
Aboufarasse, Badreddine. ECOBOUNDS: Partial Identification for Policy Microsimulation, version 0.7.2. [GitHub release](https://github.com/ABOUFARASSE/ecobounds/releases/tag/v0.7.2). [ORCID](https://orcid.org/0009-0001-1209-8872). Version-specific software DOI: [10.5281/zenodo.25671857](https://doi.org/10.5281/zenodo.25671857). The previous DOI https://doi.org/10.5281/zenodo.25656569 identifies 0.7.1 only.

Report reproducible synthetic examples, version, OS, and error codes in [Issues](https://github.com/ABOUFARASSE/ecobounds/issues). Do not upload confidential household data. SSC distribution does not imply scientific endorsement.
