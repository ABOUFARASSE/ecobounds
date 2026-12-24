# ecobounds — Partial Identification for Policy Microsimulation

**0.7.0-beta research beta** | Badr ABOUFARASSE, PhD

A Stata toolkit for weighted finite-state identification bounds, robust policy comparisons and distributional analysis under incomplete information.

## Installation
After the beta files have been published to the repository root on the main branch, install with:

```stata
net install ecobounds, from("https://raw.githubusercontent.com/ABOUFARASSE/ecobounds/main/") replace
```

For offline installation, extract the release ZIP and use `net install ecobounds, from("/absolute/path/to/extracted/folder") replace`.

```stata
ecobounds buildinfo
ecobounds gap, cp(600) cn(400) dp(200) dn(50) total(150) delta(.1)
return list
```
Expected bounds: 0.0347222222 and 0.2013888889 (proportions, not confidence limits).

## Scope and limitations
`solve` and `compare` optimize weighted finite-state allocations under supplied constraints. `gap` bounds a two-group binary vulnerability contrast. `infer`, `popinfer`, `clusterbands`, `costbands`, `gapinfer`, `gapproj`, and `gapbands` have distinct assumptions; consult `help ecobounds` and the individual help files. No automatic causal identification, survey fusion, or general complex-survey inference is provided. `gapproj` projects external bands and does not certify their coverage. `gapbands` requires independent bounded clusters and fixed weights; it is not general ratio inference. The CV model is stylized. Dense LP can be memory intensive.

## Validation
The predecessor passed 1,534 cumulative native reference scenarios and 1,515 empirical configurations. The beta installation was confirmed; the full native regression is deferred after an I/O error reproduced with native Stata alone. See VALIDATION.md. The numerical algorithms remain unchanged. Stata 17 syntax target; native Stata 17 compatibility remains unverified. Direct competitor execution remains pending.

## Citation and licensing
See CITATION.cff and [the user manual](docs/USER_MANUAL.pdf). Software and accompanying documentation are licensed under MIT (see LICENSE). Third-party survey data are not included or licensed here. No DOI or SSC listing is claimed.

References: Manski (2003), https://doi.org/10.1007/b97478; Imbens and Manski (2004), https://doi.org/10.1111/j.1468-0262.2004.00555.x.
