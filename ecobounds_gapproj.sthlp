{smcl}
{pstd}Research beta 0.7.0-beta. Full beta regression deferred; see VALIDATION.md.
{title:ecobounds gapproj -- external simultaneous bands}
{p 4 4 2}Syntax: {cmd:ecobounds gapproj, plo(#) phi(#) dpl(#) dpu(#) dnl(#) dnu(#) tlo(#) thi(#) delta(#)}
{p 4 4 2}p is the share of clean households in group P among all clean households; dP and dN are dirty-main shares within groups. t is the aggregate dirty fallback event probability among clean households. All bounds must lie in [0,1]. delta is a fixed bound on the absolute difference in conditional event rates.
{p 4 4 2}Returns r(lower), r(upper), r(expanded_tlo), r(expanded_thi). The projection is exact for fixed p and fixed dirty shares, and conservative for uncertain p. Coverage is inherited from externally supplied simultaneous bands, not certified by this command. No survey design is inferred. At p midpoint 0 or 1 returns [-1,1].

{title:Related documentation}
{pstd}See {help ecobounds} and docs/USER_MANUAL.pdf in the full research archive. Stata 17 syntax target; native regression evidence is from Stata 18 MP only.
