{smcl}
{pstd}Research beta 0.7.0-beta. Full beta regression deferred; see VALIDATION.md.
{title:ecobounds bandinfer -- fixed roster joint uncertainty projection}
{pstd}{cmd:ecobounds bandinfer} {it:cost_lower cost_upper}, {cmd:id()} {cmd:state()} {cmd:group()} {cmd:weight()} {cmd:margins(filename)} [{cmd:allowed()} {cmd:method()} {cmd:maxcells()} {cmd:tol()}]
{pstd}Input cost bands must contain every true cost simultaneously; marginal file must be a jointly valid region. The caller must establish joint coverage (e.g. split error allocation). The command does not estimate or certify confidence coverage. Costs and margins may be dependent. Minimize with lower costs, maximize with upper costs; valid outer projection because coupling masses are nonnegative. For policy difference use simultaneous bands on first minus second or valid outward difference bands. Fixed roster only; no svy or automated QUAIDS uncertainty. Returns r(lower), r(upper), r(residual), r(N_hh). See phase5/METHOD.md.

{title:Related documentation}
{pstd}See {help ecobounds} and docs/USER_MANUAL.pdf in the full research archive. Stata 17 syntax target; native regression evidence is from Stata 18 MP only.
