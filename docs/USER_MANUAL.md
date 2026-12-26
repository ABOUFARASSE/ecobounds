# ECOBOUNDS 0.7.1 — Quick user guide

Badr Aboufarasse, PhD | Updated 26 December 2026 | MIT

For the extended manual, see [USER_MANUAL.pdf](USER_MANUAL.pdf) ([LaTeX source](USER_MANUAL.tex)) and the [application replication archive](ECOBOUNDS_0.7.1_MANUAL_REPLICATION.zip). Software DOI: https://doi.org/10.5281/zenodo.25656569.

## 1. Getting started

ECOBOUNDS computes lower and upper identification bounds when household outcomes under each feasible state are known but the joint distribution of households and states is only partially observed. This is a finite-state probability model, not an automatic causal estimator.

### Installation from the release archive

Requires Stata 17 or later. Native validation of version 0.7.1 passed on Stata 17 IC for Windows. No external Stata packages are needed. Extract the archive, and point Stata at the folder containing ecobounds.pkg.

```stata
net install ecobounds, from("C:/path/to/ECOBOUNDS_0.7.1") replace
which ecobounds
ecobounds buildinfo
help ecobounds
```

Alternatively, install the pinned GitHub version:

```stata
net install ecobounds, from("https://raw.githubusercontent.com/ABOUFARASSE/ecobounds/v0.7.1/") replace
ecobounds buildinfo
```

For SSC use ssc install ecobounds, replace. The updated help becomes available from SSC after the maintainer updates the archive. For the current GitHub documentation use net install ecobounds, from("https://raw.githubusercontent.com/ABOUFARASSE/ecobounds/main/") replace after publication on main.

The build must be 0.7.1. SSC availability was confirmed by the author. The 0.7.2-doc revision updates help only; the computational build remains 0.7.1. Do not confuse an earlier installed version with this one.

### A first reproducible demonstration

```stata
ecobounds gap, cp(600) cn(400) dp(200) dn(50) total(150) delta(.1)
return list
```

Expected lower = 0.0347222222 and upper = 0.2013888889, or 3.47 to 20.14 percentage points. These are identification bounds conditional on the supplied counts, masses and delta, not confidence limits.

### Help and reproducibility

Read help ecobounds and the command-specific help. Run examples/quickstart.do and examples/example.do in a fresh session; they clear the current dataset. The archive contains the full help, documentation, license and software citation.

## 2. Identification model and input contract

For household i in group g, define normalized weights w(i), feasible states s, outcome c(i,s), and latent conditional probabilities p(i,s). Within each group, weights are positive and sum to one. The state probabilities are nonnegative, sum to one within each household, and are zero on forbidden states.

```stata
L(g) = min_p sum_i w(i) sum_s p(i,s) c(i,s)
U(g) = max_p sum_i w(i) sum_s p(i,s) c(i,s)
subject to: lo(g,s) <= sum_i w(i)p(i,s) <= hi(g,s)
            sum_s p(i,s) = 1; p(i,s) >= 0
            p(i,s) = 0 on forbidden states
```

The overall bounds weight the group bounds by observed household mass. With two policies, compare optimizes the outcome difference using one common latent allocation; subtracting unrelated endpoint estimates need not deliver sharp contrast bounds. These extrema are sharp for the specified probability coupling, not necessarily for indivisible deterministic assignments.

### Long data: one row per household-state

Numeric ID, group and state keys; ID globally identifies a household, and ID-state pairs are unique. Each group has a rectangular state grid, with the same states for each household in that group. Group and positive household weight stay constant within ID. Allowed is binary; retain forbidden rows. Cost must be finite for allowed states.

### Margin file

Exactly one row per group-state using the same numeric keys, with lower and upper in [0,1]. Use [0,1] for unknown cells, or explicitly specify unrestricted. Margins are conditional within disjoint groups using normalized household weights. Overlapping margins are not supported. No observations are silently dropped.

### Numerical engines

Auto selects the specialized binary engine for two-state groups and Mata LinearProgram otherwise. Explicit method(lp) uses the reduced binary LP for two states. Multistate LP retries equivalent mass and reference-state formulations when needed. A successful solution must satisfy the original witness feasibility conditions. The default tolerance is 1e-8; witness checks use 10 times this tolerance. The maxcells(2000000) guard limits dense coefficient cells per group, not total memory.

## 3. Core commands and working example

### Unrestricted bounds with two households

```stata
clear
set obs 4
gen long hhid=ceil(_n/2)
gen byte state=mod(_n-1,2)
gen byte grp=1
gen double wt=1
gen double loss=10*hhid*(1+2*state)
ecobounds solve loss, id(hhid) group(grp) state(state) ///
    weight(wt) unrestricted
return list
```

Expected bounds 15 and 45. For a common-state policy contrast, create alt=loss/2 and use ecobounds compare loss alt with the same options: expected 7.5 and 22.5.

### Constrained bounds and witnesses

The supplied examples/example.do constructs the same four rows with allowed=1, imposes state shares of 0.5 each, and saves an endpoint witness. Expected bounds: 25 and 35. A witness file is a transparent endpoint allocation, not an observation of latent truth.

```stata
ecobounds solve loss, id(hhid) group(grp) state(state) ///
    weight(wt) allowed(allowed) margins("margins.dta") ///
    saving("witness.dta") replace
ecobounds report using "witness.dta"
```

Illustrative filenames above assume a prepared margin file. The command check uses a zero objective to check data and feasibility. It does not report welfare endpoints. report verifies stored mass, probabilities, grid and common margins but does not certify authenticity or optimality of edited files.

### Interpreting returned results

solve and compare return r(lower), r(upper), r(width), r(N_hh), r(weight), r(residual), r(groups), r(status), and r(method). r(groups) columns: group, N_hh, weight, lower, upper, width, engine (1=binary, 2=LP), residual. Commands preserve the input data where documented. A nonzero return code is a failure, not a valid interval.

## 4. Inference and uncertainty

### Fixed roster: infer

Known costs, support and weights; counts are IID categorical observations conditional on group. counts() contains the complete numeric group-state grid with integer k and n, n fixed in group and sum(k)=n. Clopper-Pearson bands with Bonferroni error allocation across cells are projected through the allocation model. Coverage concerns the entire conditional identified set under these assumptions. Not general complex-survey inference.

### Finite-type population: popinfer

A known finite roster of types with known costs/support, two aligned IID categorical samples (type and unconditional group-state), and externally verified sample sizes. Both sets of counts include zeros. Marginal count laws must be valid; dependence between the samples is allowed. Simultaneous CP bands define a joint-mass polytope. This differs from a conditional fixed-roster model.

### clusterbands and costbands

clusterbands uses independent bounded cluster share vectors with fixed weights and full state grids. costbands uses independent cost draws within each edge, common expected cost and a known ex ante finite range width. Both construct simultaneous Hoeffding bands with Bonferroni allocation. An observed cost range does not establish a population bound.

### bandinfer

For a fixed roster, project externally supplied jointly valid state margins and simultaneous cost bands. Nonnegative allocations imply the lower-cost optimization cannot exceed the true lower endpoint, and the upper-cost optimization cannot fall below the true upper endpoint. The analyst must guarantee simultaneous input coverage, for example by allocating total error alpha across margin and cost families. Dependence between families is allowed.

### What coverage does not mean

None of these methods automatically handles estimated demand parameters, arbitrary survey design, clustered observations without the stated independence, unknown support, or transportability. They are conservative outer confidence projections when the input assumptions hold. See the exact syntax in help ecobounds_infer, help ecobounds_popinfer, help ecobounds_clusterbands, help ecobounds_costbands and help ecobounds_bandinfer.

## 5. Vulnerability, welfare and validation

### Two-group gap family

gap uses clean masses cp, cn, dirty masses dp, dn and total fallback mass among clean households. With rates qP and qN, cp*qP+cn*qN=total, both rates are in [0,1], and |qP-qN|<=delta. The objective is (dp+cp*qP)/(cp+dp) minus (dn+cn*qN)/(cn+dn). The endpoint rates are returned as witnesses.

gapinfer projects an exact binomial confidence interval for pooled fallback under fixed known masses and IID Bernoulli counts. gapproj projects externally supplied simultaneous bands for clean-group share, dirty-main shares and fallback rate; it is conservative for uncertain clean share. gapbands builds independent bounded cluster bands with fixed weights, and then projects them. No generic survey ratio inference.

### Stylized compensating variation: ecobounds_cv

Cobb-Douglas utility x^(1-alpha)*(qclean+qdirty)^alpha, composite-good price one, baseline energy price p0, cleaner post-policy fuel capacity cap and dirty fuel unbounded. Both fuels provide identical energy services per unit. The command returns post-policy expenditure required to attain baseline utility less baseline budget; positive loss, negative gain. It is not a fitted demand model.

### Evidence and release gate

On Windows/Stata 17 IC, 0.7.1 passed 19/19 blocks (including preflight), 120/120 core cases, 55/55 H01 fixtures, and isolated installation with 22/22 ado/help paths. Counts overlap. Twelve initial LP failures were certified by Mode 1; direct Mode 2 matched four independent reference endpoints in scenario 18. No peer review or other OS certification is claimed. The author additionally reported all six extended application blocks passing and a standalone witness pass on 26 December 2026; the full new log was not independently reviewed. See [VALIDATION.md](../VALIDATION.md).

### References and citation

Manski (2003), Partial Identification of Probability Distributions, https://doi.org/10.1007/b97478. Imbens and Manski (2004), Econometrica, https://doi.org/10.1111/j.1468-0262.2004.00555.x. Clopper and Pearson (1934), Biometrika, https://doi.org/10.1093/biomet/26.4.404. Hoeffding (1963), JASA, https://doi.org/10.1080/01621459.1963.10500830. StataCorp, Mata LinearProgram, https://www.stata.com/manuals/m-5linearprogram.pdf.

Cite: Aboufarasse, Badr (2026). ECOBOUNDS: Partial Identification for Policy Microsimulation (version 0.7.1) [Stata software]. Zenodo. https://doi.org/10.5281/zenodo.25656569. MIT license.

## Documentation revision 0.7.2-doc

The 17 Stata help pages include six thematic guides. The Phase 13A RC1 suite passed 43/43 native checks on Windows and the author confirmed Viewer rendering. See [validation scripts](ECOBOUNDS_0.7.2-doc_HELP_VALIDATION.zip) and [validation record](../VALIDATION.md). The revision does not change the 11 ado files or the software DOI.
