# Finite-roster and finite-type inference — method note (0.7.1)

## Fixed roster: infer
Let household weights be normalized within each group. Feasible conditional allocations p(i,s) are nonnegative, sum to one per household, are zero for forbidden states, and satisfy weighted state-marginal bounds. The objective is the weighted mean of known costs (or a contrast of two known costs in the same coupling).

For J group-state cells, with IID state observations conditional on group and valid counts k of n, build two-sided Clopper–Pearson intervals at cell error alpha/J. The union bound yields simultaneous coverage at least 1-alpha without assuming independence between state cells. Optimize the lower and upper objectives over allocations satisfying those intervals. On simultaneous coverage and a correctly specified fixed roster/support, the projection contains the entire conditional identified set (up to numerical tolerance). Coverage is conservative. Neither estimated costs nor complex survey sampling is addressed.

## Population: popinfer
Known finite types and their explicit allowed state support define joint masses. Two aligned categorical samples provide type counts and unconditional group-state counts. Simultaneous Clopper–Pearson intervals for both sets of probability margins, with Bonferroni allocation across all cells, define a polytope of joint masses. Optimize the expected known cost over this polytope. Dependence between samples is permitted if each marginal categorical count law is valid. Unknown types, estimated costs, survey weights and conditional-only state samples are outside this contract.

Failure to solve is not an interval. Consult help ecobounds_infer and help ecobounds_popinfer for syntax and returned results. This note documents the implementation rather than providing new native validation.

References: Clopper and Pearson (1934), Biometrika 26, 404–413, https://doi.org/10.1093/biomet/26.4.404 ; Imbens and Manski (2004), Econometrica, https://doi.org/10.1111/j.1468-0262.2004.00555.x ; StataCorp Mata LinearProgram, https://www.stata.com/manuals/m-5linearprogram.pdf.
