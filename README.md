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
Expected build 0.7.2. For an extracted archive, use the directory containing ecobounds.pkg instead. SSC is updated separately. Verify its reported build before using it; use GitHub if the required build or revised help is unavailable on SSC.

## Revised documentation (27 December 2026)

The computational build remains **0.7.2**. The latest documentation includes 17 revised Stata help pages, a 25-page user manual ([PDF](docs/USER_MANUAL.pdf), [LaTeX](docs/USER_MANUAL.tex)) and [synthetic documentation checks](docs/ECOBOUNDS_0.7.2_DOCUMENTATION_CHECKS.zip). The original tag retains its original documentation. To install the latest documentation from the default branch:

```stata
clear all
net install ecobounds, from("https://raw.githubusercontent.com/ABOUFARASSE/ecobounds/main/") replace
ecobounds buildinfo
help ecobounds
help ecobounds_getting_started
```

The main branch is mutable; use the fixed tag for the original software snapshot or the separately archived documentation revision for reproducibility. The author-executed documentation suite passed 55/55 checks; see [native results](validation/native_documentation_072/results.csv). SSC is updated separately; verify its build before using it. The original software DOI does not identify this revised documentation bit-for-bit.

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

### Published archival identifiers
| Archive | DOI |
|---|---|
| Software release 0.7.2 | [10.5281/zenodo.25671857](https://doi.org/10.5281/zenodo.25671857) |
| Documentation revision 0.7.2-doc | [10.5281/zenodo.25692612](https://doi.org/10.5281/zenodo.25692612) |
| Historical software release 0.7.1 | [10.5281/zenodo.25656569](https://doi.org/10.5281/zenodo.25656569) |
| All versions (concept DOI) | [10.5281/zenodo.25656568](https://doi.org/10.5281/zenodo.25656568) |

For numerical reproducibility, cite the DOI of the exact software release or archived distribution used. For the revised help, 25-page manual and documentation checks, cite the documentation revision 0.7.2-doc. The concept DOI resolves to the latest archived version and should not be used to identify an exact snapshot. The computational build remains 0.7.2. The current website is mutable and may contain post-publication bibliographic updates.

Report reproducible synthetic examples, version, OS, and error codes in [Issues](https://github.com/ABOUFARASSE/ecobounds/issues). Do not upload confidential household data. SSC distribution does not imply scientific endorsement.
