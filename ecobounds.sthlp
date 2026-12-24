{smcl}
{pstd}Research beta 0.7.0-beta. See assumptions and limitations below.
{* 22dec2026}{...}
{title:ecobounds -- partial identification for policy microsimulation}

{pstd}Research beta 0.7.0-beta; historical native tests on Stata 18 MP. Full beta regression deferred; see VALIDATION.md. Not an estimator of demand parameters.

{title:Syntax}
{pstd}{cmd:ecobounds buildinfo} reports the loaded dispatcher version.
{p 8 12 2}{cmd:ecobounds solve} {it:outcome}, {cmd:id(}{it:var}{cmd:)} {cmd:state(}{it:var}{cmd:)} {cmd:group(}{it:var}{cmd:)} {cmd:weight(}{it:var}{cmd:)}
[{cmd:allowed(}{it:var}{cmd:)}] {cmd:margins(}{it:filename}{cmd:)} or {cmd:unrestricted}
[{cmd:method(auto|binary|lp)} {cmd:saving(}{it:filename}{cmd:)} {cmd:replace} {cmd:maxcells(}{it:#}{cmd:)} {cmd:tol(}{it:#}{cmd:)}]

{pstd}{cmd:ecobounds compare} {it:outcomeA outcomeB}, same options: optimizes their difference using a common latent-state coupling.

{pstd}{cmd:ecobounds check} {it:outcome}, same options except saving(): checks data and feasibility using zero objective.

{pstd}{cmd:ecobounds report using} {it:witnessfile}: checks saved witness feasibility and reports group means (does not certify optimality of edited file).

{pstd}{cmd:ecobounds infer}: exact CP projection for fixed-roster uncertainty; see {help ecobounds_infer}.
{pstd}{cmd:ecobounds popinfer}: population projection with known finite types; see {help ecobounds_popinfer}.

{pstd}{cmd:ecobounds clusterbands}: simultaneous bands for independent bounded cluster means; see {help ecobounds_clusterbands}.
{pstd}{cmd:ecobounds costbands}: simultaneous input bands for independent bounded cost draws; see {help ecobounds_costbands}.
{pstd}{cmd:ecobounds bandinfer}: outer projection of user-supplied marginal and cost bands; see {help ecobounds_bandinfer}.

{pstd}{cmd:ecobounds gapinfer}: binomial projection with fixed masses; see {help ecobounds_gapinfer}.
{pstd}{cmd:ecobounds gap}: conditional two-group bounds; see {help ecobounds_gap}.

{title:Input contract}
{pstd}Long data: numeric ID globally unique per household; unique ID-state pairs; group and strictly positive household weight constant within ID. Explicit rectangular state grid per disjoint group, same state labels for all households in a group. Allowed is binary 0/1 (default 1); retain forbidden rows; missing costs permitted only for forbidden states. No observations silently dropped. No string keys, no if/in in solve. Encode strings consistently before using.
{pstd}Margin file: exactly one row per observed group-state with identical key names and finite lower/upper proportions in [0,1]. Use [0,1] explicitly for unknown cells. Alternatively choose unrestricted explicitly. Margins conditional on group and household weights, not person weights. Overlapping margins not yet supported.
{pstd}The binary engine handles two states per group, including interval margins, forced states, and signed costs. LP uses Mata LinearProgram for other groups or method(lp). maxcells(2000000) limits total dense coefficient cells per group, not total process memory. Tol defaults to 1e-8; witness checks use 10*tol. A numerical failure or incompatible model raises a nonzero return code.

{title:Results}
{pstd}r(lower), r(upper), r(width), r(N_hh), r(weight), r(residual), r(groups), r(status), r(method). Check returns feasibility plus counts and group diagnostic matrix, not welfare endpoints. Group columns: group, N_hh, weight, lower, upper, width, engine (1=binary, 2=LP), residual. Witness file records conditional probabilities and actual survey masses for each extremum. Input data preserved. Editing saved witnesses will not establish optimality.
{pstd}With outcomes fixed and the discrete admissible coupling model correctly specified, bounds are sharp for the probability model, not necessarily for deterministic assignments of finite-sample households. They are not sampling confidence intervals. Outcomes must be finite; an infinite compensation cost requires a separate model and cannot be encoded as zero.

{title:Example}
{phang2}{cmd:do examples/example.do}

{title:References}
{pstd}Fan, Sherman and Shum (2014), Econometrica, 82(2), 811-822. {browse "https://doi.org/10.3982/ECTA10601":DOI}
{pstd}Barseghyan et al. (2021), Econometrica. {browse "https://doi.org/10.3982/ECTA17448":DOI}
{pstd}StataCorp, Mata LinearProgram. {browse "https://www.stata.com/manuals/m-5linearprogram.pdf":manual}

{p 4 4 2}See {help ecobounds_gapbands} for simultaneous fixed-weight independent-cluster bands and projection.

{pstd}{cmd:ecobounds gapproj}: external simultaneous bands; see {help ecobounds_gapproj}.
{pstd}Full research archive: docs/USER_MANUAL.pdf. Native regression evidence: Stata 18 MP only.
