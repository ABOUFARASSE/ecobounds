# Simultaneous input bands and outer projection — method note (0.7.1)

clusterbands constructs simultaneous concentration bands for independent bounded cluster means under its fixed-weight input contract. costbands constructs simultaneous concentration bands for independent bounded cost draws under its range contract. For each family, the error is allocated across cells; the constraints and assumptions in the corresponding help file are essential.

bandinfer accepts a jointly valid region of state margins and simultaneous lower/upper costs on a fixed household roster. Its outer bounds minimize the objective using componentwise lower costs and maximize using upper costs over the feasible allocation polytope. Conditional on the entire input region covering the truth, nonnegative joint masses guarantee inclusion of the true identified set. The caller must ensure joint coverage (for example via separate error budgets whose sum is at most alpha). No independence between costs and margins is required for this projection argument. Costs of policy differences require joint bounds on differences. It is not a general survey or causal-inference procedure.

gapproj projects externally supplied simultaneous bands; gapbands builds and projects bands under independent bounded clusters and fixed weights. Neither certifies arbitrary input coverage or covers arbitrary ratio estimators. Read the command-specific help. See ../VALIDATION.md for the validation record.

Reference: Hoeffding (1963), JASA 58, 13–30, https://doi.org/10.1080/01621459.1963.10500830 ; StataCorp Mata LinearProgram, https://www.stata.com/manuals/m-5linearprogram.pdf.
