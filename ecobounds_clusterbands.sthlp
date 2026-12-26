{smcl}
{* *! version 0.7.2-doc 26dec2026}{...}
{vieweralsosee "ecobounds" "help ecobounds"}{...}
{vieweralsosee "ecobounds_costbands" "help ecobounds_costbands"}{...}
{vieweralsosee "ecobounds_bandinfer" "help ecobounds_bandinfer"}{...}
{vieweralsosee "ecobounds_gapbands" "help ecobounds_gapbands"}{...}
{vieweralsosee "ecobounds_methods" "help ecobounds_methods"}{...}
{viewerjumpto "Syntax" "ecobounds_clusterbands##syntax"}{...}
{viewerjumpto "Description" "ecobounds_clusterbands##description"}{...}
{viewerjumpto "Data requirements" "ecobounds_clusterbands##data_requirements"}{...}
{viewerjumpto "Options" "ecobounds_clusterbands##options"}{...}
{viewerjumpto "Methods and formulas" "ecobounds_clusterbands##methods_and_formulas"}{...}
{viewerjumpto "Examples" "ecobounds_clusterbands##examples"}{...}
{viewerjumpto "Stored results" "ecobounds_clusterbands##stored_results"}{...}
{viewerjumpto "Limitations" "ecobounds_clusterbands##limitations"}{...}
{viewerjumpto "Troubleshooting" "ecobounds_clusterbands##troubleshooting"}{...}
{viewerjumpto "References" "ecobounds_clusterbands##references"}{...}
{viewerjumpto "Also see" "ecobounds_clusterbands##also_see"}{...}
{viewerjumpto "Author" "ecobounds_clusterbands##author"}{...}

{title:ecobounds clusterbands -- Simultaneous bounded cluster-share bands}

{pstd}
Documentation revision 0.7.2-doc | computational build 0.7.1 | Stata 17 or later.{p_end}
{marker syntax}{...}
{title:Syntax}

{p 8 8 2}
{cmd:ecobounds clusterbands, group(varname) state(varname)}{p_end}
{p 8 8 2}
{cmd:    cluster(varname) share(varname) saving(filename)}{p_end}
{p 8 8 2}
{cmd:    [weight(varname) level(#) replace]}{p_end}
{pstd}
The dispatch form and the direct ecobounds_clusterbands form are equivalent.{p_end}

{marker description}{...}
{title:Description}

{pstd}
Constructs simultaneous fixed-weight Hoeffding intervals for expected state shares. Saves a group-state DTA suitable as a marginal band file.{p_end}

{marker data_requirements}{...}
{title:Data requirements}

{pstd}
One row per group-cluster-state; all states in each group-cluster, unique numeric keys, shares in [0,1] summing to one per cluster. Optional positive weight fixed and constant within cluster (default 1). Independent clusters within group; within-cluster state contributions may be dependent.{p_end}

{marker options}{...}
{title:Options}

{phang}
{bf:group(varname)} Numeric disjoint group; constant within ID.{p_end}
{phang}
{bf:state(varname)} Numeric state identifier; each group must have an explicit rectangular state grid.{p_end}
{phang}
{bf:cluster(varname)} Cluster ID unique in combination with group and state.{p_end}
{phang}
{bf:share(varname)} Known bounded share for each cluster-state.{p_end}
{phang}
{bf:saving(filename)} Output DTA containing group/state, lower, upper, center, radius, nclusters.{p_end}
{phang}
{bf:weight(varname)} Optional fixed positive cluster mass; normalized separately by group.{p_end}
{phang}
{bf:level(#)} Confidence level in percent, strictly between 0 and 100; default 95.{p_end}
{phang}
{bf:replace} Overwrite output DTA.{p_end}

{marker methods_and_formulas}{...}
{title:Methods and formulas}

{pstd}
For fixed normalized weights omega_j, radius=sqrt(sum(omega_j^2)*ln(2J/alpha)/2). Center=weighted cluster share. Clip to [0,1]. Binary complements count as one event; singleton groups contribute zero events and exact share one. Other groups contribute their state count to J. Union bound across events. Output is a confidence region only for the target fixed-weight expected shares.{p_end}

{marker examples}{...}
{title:Examples}

{pstd}
Run the following examples as complete do-files in a disposable session. They clear or replace the current dataset. Temporary files are used; local macros must remain in the same do-file. The assertions compare synthetic reference values, not real-world estimates.{p_end}
{title:Clusterbands}
{p 8 8 2}
{cmd:version 17.0}{p_end}
{p 8 8 2}
{cmd:set more off}{p_end}
{p 8 8 2}
{cmd:set varabbrev off}{p_end}
{p 8 8 2}
{cmd:clear}{p_end}
{p 8 8 2}
{cmd:set obs 200}{p_end}
{p 8 8 2}
{cmd:gen int cl=ceil(_n/2)}{p_end}
{p 8 8 2}
{cmd:gen byte state=mod(_n-1,2)}{p_end}
{p 8 8 2}
{cmd:gen byte grp=1}{p_end}
{p 8 8 2}
{cmd:gen double share=mod(cl+state,2)}{p_end}
{p 8 8 2}
{cmd:tempfile m}{p_end}
{p 8 8 2}
{cmd:ecobounds clusterbands, group(grp) state(state) cluster(cl) ///}{p_end}
{p 8 8 2}
{cmd:    share(share) saving("`m'") level(97.5) replace}{p_end}
{p 8 8 2}
{cmd:assert r(events)==1}{p_end}
{p 8 8 2}
{cmd:use "`m'", clear}{p_end}
{p 8 8 2}
{cmd:assert _N==2}{p_end}
{p 8 8 2}
{cmd:assert abs(center-.5)<1e-10}{p_end}
{p 8 8 2}
{cmd:assert abs(radius-sqrt(ln(80)/200))<1e-10}{p_end}
{p 8 8 2}
{cmd:assert nclusters==100}{p_end}
{pstd}
The same scripts are included in the Phase 13A validation package. The Phase 13A native example suite passed; the author confirmed correct Viewer rendering.{p_end}

{marker stored_results}{...}
{title:Stored results}

{phang}
{bf:r(events)} Number of Bonferroni events J.{p_end}
{phang}
{bf:r(level)} Percent confidence level.{p_end}
{phang}
{bf:r(method)} Macro independent_cluster_Hoeffding.{p_end}

{marker limitations}{...}
{title:Limitations}

{pstd}
No random weights, random domain denominators, design-based svy result or arbitrary dependence between clusters. A cluster share fixture only checks arithmetic. Align output group-state keys with the target allocation roster.{p_end}

{marker troubleshooting}{...}
{title:Troubleshooting}

{pstd}
Verify the stated keys, data ranges, option values, output paths and model assumptions. A nonzero return code is not an interval. See {help ecobounds_troubleshooting}.{p_end}

{marker references}{...}
{title:References}

{pstd}
Hoeffding, W. 1963. Probability inequalities for sums of bounded random variables. Journal of the American Statistical Association 58:13-30. {browse "https://doi.org/10.1080/01621459.1963.10500830":DOI}.{p_end}

{marker also_see}{...}
{title:Also see}

{pstd}
{help ecobounds}; {help ecobounds_costbands}; {help ecobounds_bandinfer}; {help ecobounds_gapbands}; {help ecobounds_methods}; {help ecobounds_examples}; {help ecobounds_references}.{p_end}

{marker author}{...}
{title:Author}

{pstd}
Badreddine (Badr) Aboufarasse, PhD. Bordeaux School of Economics (affiliated researcher), France. {browse "https://orcid.org/0009-0001-1209-8872":ORCID}.{p_end}
{pstd}
{browse "https://aboufarasse.github.io/ecobounds/":Official website and manual}; {browse "https://github.com/ABOUFARASSE/ecobounds":repository}; {browse "https://doi.org/10.5281/zenodo.25656569":software DOI for computational release 0.7.1}.{p_end}
{pstd}
Documentation revision 0.7.2-doc; computational build 0.7.1. No algorithm has been changed. Phase 13A native tests passed on Stata 17 IC for Windows; Viewer rendering was confirmed by the author. MIT license.{p_end}
