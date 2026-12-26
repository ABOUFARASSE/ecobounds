{smcl}
{* *! version 0.7.2-doc 26dec2026}{...}
{vieweralsosee "ecobounds" "help ecobounds"}{...}
{vieweralsosee "ecobounds_gapinfer" "help ecobounds_gapinfer"}{...}
{vieweralsosee "ecobounds_gapproj" "help ecobounds_gapproj"}{...}
{vieweralsosee "ecobounds_gapbands" "help ecobounds_gapbands"}{...}
{vieweralsosee "ecobounds_methods" "help ecobounds_methods"}{...}
{viewerjumpto "Syntax" "ecobounds_gap##syntax"}{...}
{viewerjumpto "Description" "ecobounds_gap##description"}{...}
{viewerjumpto "Data requirements" "ecobounds_gap##data_requirements"}{...}
{viewerjumpto "Options" "ecobounds_gap##options"}{...}
{viewerjumpto "Methods and formulas" "ecobounds_gap##methods_and_formulas"}{...}
{viewerjumpto "Examples" "ecobounds_gap##examples"}{...}
{viewerjumpto "Stored results" "ecobounds_gap##stored_results"}{...}
{viewerjumpto "Limitations" "ecobounds_gap##limitations"}{...}
{viewerjumpto "Troubleshooting" "ecobounds_gap##troubleshooting"}{...}
{viewerjumpto "References" "ecobounds_gap##references"}{...}
{viewerjumpto "Also see" "ecobounds_gap##also_see"}{...}
{viewerjumpto "Author" "ecobounds_gap##author"}{...}

{title:ecobounds gap -- Two-group vulnerability identification bounds}

{pstd}
Documentation revision 0.7.2-doc | computational build 0.7.1 | Stata 17 or later.{p_end}
{marker syntax}{...}
{title:Syntax}

{p 8 8 2}
{cmd:ecobounds gap, cp(#) cn(#) dp(#) dn(#) total(#) delta(#)}{p_end}
{pstd}
The dispatch form and the direct ecobounds_gap form are equivalent.{p_end}

{marker description}{...}
{title:Description}

{pstd}
Computes the sharp P-minus-N gap in vulnerability under fixed clean and dirty masses and partial knowledge of the clean-group fallback distribution.{p_end}

{marker data_requirements}{...}
{title:Data requirements}

{pstd}
Scalar inputs, not variable names. All masses use the same units and refer to disjoint groups P and N. Dirty-main units count as vulnerable; clean-main units with dirty fallback count as vulnerable. No individual fallback assignments assumed.{p_end}

{marker options}{...}
{title:Options}

{phang}
{bf:cp(#)} Positive clean-main mass in P.{p_end}
{phang}
{bf:cn(#)} Positive clean-main mass in N.{p_end}
{phang}
{bf:dp(#)} Nonnegative dirty-main mass in P.{p_end}
{phang}
{bf:dn(#)} Nonnegative dirty-main mass in N.{p_end}
{phang}
{bf:total(#)} Fallback mass among clean-main units, in [0,cp+cn].{p_end}
{phang}
{bf:delta(#)} Fixed maximum difference in group-specific fallback rates, in [0,1].{p_end}

{marker methods_and_formulas}{...}
{title:Methods and formulas}

{pstd}
Let p=cp/(cp+cn), t=total/(cp+cn), dP=dp/(cp+dp), dN=dn/(cn+dn), and h=qP-qN. Then qP=t+(1-p)*h, qN=t-p*h. Intersect |h|<=delta with qP,qN in [0,1]. Gap=dP+(1-dP)*qP-dN-(1-dN)*qN, increasing in h; extrema occur at feasible endpoints.{p_end}

{marker examples}{...}
{title:Examples}

{pstd}
Run the following examples as complete do-files in a disposable session. They clear or replace the current dataset. Temporary files are used; local macros must remain in the same do-file. The assertions compare synthetic reference values, not real-world estimates.{p_end}
{title:Gap}
{p 8 8 2}
{cmd:version 17.0}{p_end}
{p 8 8 2}
{cmd:set more off}{p_end}
{p 8 8 2}
{cmd:set varabbrev off}{p_end}
{p 8 8 2}
{cmd:clear}{p_end}
{p 8 8 2}
{cmd:set obs 1}{p_end}
{p 8 8 2}
{cmd:ecobounds gap, cp(600) cn(400) dp(200) dn(50) total(150) delta(.1)}{p_end}
{p 8 8 2}
{cmd:assert abs(r(lower)-(0.0347222222222))<1e-6 & ///}{p_end}
{p 8 8 2}
{cmd:    abs(r(upper)-(0.201388888889))<1e-6}{p_end}
{pstd}
The same scripts are included in the Phase 13A validation package. The Phase 13A native example suite passed; the author confirmed correct Viewer rendering.{p_end}

{marker stored_results}{...}
{title:Stored results}

{phang}
{bf:r(lower)} Lower gap as a proportion difference.{p_end}
{phang}
{bf:r(upper)} Upper gap as a proportion difference.{p_end}
{phang}
{bf:r(qp_lower)} P fallback rate at lower endpoint.{p_end}
{phang}
{bf:r(qp_upper)} P fallback rate at upper endpoint.{p_end}
{phang}
{bf:r(qn_at_lower)} N fallback rate at lower endpoint.{p_end}
{phang}
{bf:r(qn_at_upper)} N fallback rate at upper endpoint.{p_end}

{marker limitations}{...}
{title:Limitations}

{pstd}
Conditional identification, not sampling confidence. delta is a sensitivity assumption, not a probability confidence level. Positive means P is more vulnerable than N; multiply by 100 for percentage points. Neither causal effects nor survey inference.{p_end}

{marker troubleshooting}{...}
{title:Troubleshooting}

{pstd}
Verify the stated keys, data ranges, option values, output paths and model assumptions. A nonzero return code is not an interval. See {help ecobounds_troubleshooting}.{p_end}

{marker references}{...}
{title:References}

{pstd}
Manski, C. F. 2003. Partial Identification of Probability Distributions. Springer. {browse "https://doi.org/10.1007/b97478":DOI}.{p_end}
{pstd}
Tamer, E. 2010. Partial identification in econometrics. Annual Review of Economics 2:167-195. {browse "https://doi.org/10.1146/annurev.economics.050708.143401":DOI}.{p_end}

{marker also_see}{...}
{title:Also see}

{pstd}
{help ecobounds}; {help ecobounds_gapinfer}; {help ecobounds_gapproj}; {help ecobounds_gapbands}; {help ecobounds_methods}; {help ecobounds_examples}; {help ecobounds_references}.{p_end}

{marker author}{...}
{title:Author}

{pstd}
Badreddine (Badr) Aboufarasse, PhD. Bordeaux School of Economics (affiliated researcher), France. {browse "https://orcid.org/0009-0001-1209-8872":ORCID}.{p_end}
{pstd}
{browse "https://aboufarasse.github.io/ecobounds/":Official website and manual}; {browse "https://github.com/ABOUFARASSE/ecobounds":repository}; {browse "https://doi.org/10.5281/zenodo.25656569":software DOI for computational release 0.7.1}.{p_end}
{pstd}
Documentation revision 0.7.2-doc; computational build 0.7.1. No algorithm has been changed. Phase 13A native tests passed on Stata 17 IC for Windows; Viewer rendering was confirmed by the author. MIT license.{p_end}
