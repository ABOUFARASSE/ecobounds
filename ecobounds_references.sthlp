{smcl}
{* *! version 0.7.2 26dec2026}{...}
{vieweralsosee "ecobounds" "help ecobounds"}{...}
{vieweralsosee "ecobounds_methods" "help ecobounds_methods"}{...}
{vieweralsosee "ecobounds_getting_started" "help ecobounds_getting_started"}{...}
{vieweralsosee "ecobounds_examples" "help ecobounds_examples"}{...}
{viewerjumpto "Software citation" "ecobounds_references##software_citation"}{...}
{viewerjumpto "Partial identification" "ecobounds_references##partial_identification"}{...}
{viewerjumpto "Optimization" "ecobounds_references##optimization"}{...}
{viewerjumpto "Confidence bands" "ecobounds_references##confidence_bands"}{...}
{viewerjumpto "Further reading" "ecobounds_references##further_reading"}{...}
{viewerjumpto "Also see" "ecobounds_references##also_see"}{...}
{viewerjumpto "Author" "ecobounds_references##author"}{...}

{title:ECOBOUNDS -- References and citation}

{pstd}
Software build 0.7.2 | Stata 17 or later.{p_end}
{marker software_citation}{...}
{title:Software citation}

{pstd}
Aboufarasse, B. 2026. ecobounds: Partial Identification for Policy Microsimulation. Version v0.7.1. Zenodo. {browse "https://doi.org/10.5281/zenodo.25656569":DOI}. Historical release. Cite version 0.7.2 via its fixed GitHub tag until its own DOI is assigned.{p_end}

{marker partial_identification}{...}
{title:Partial identification}

{pstd}
Manski, C. F. 2003. Partial Identification of Probability Distributions. Springer. {browse "https://doi.org/10.1007/b97478":DOI}.{p_end}
{pstd}
Tamer, E. 2010. Partial identification in econometrics. Annual Review of Economics 2:167-195. {browse "https://doi.org/10.1146/annurev.economics.050708.143401":DOI}.{p_end}
{pstd}
Fan, Y., E. Guerre, and D. Zhu. 2017. Partial identification of functionals of the joint distribution of potential outcomes. Journal of Econometrics 197:42-59. {browse "https://doi.org/10.1016/j.jeconom.2016.10.005":DOI}.{p_end}
{pstd}
Imbens, G. W., and C. F. Manski. 2004. Confidence intervals for partially identified parameters. Econometrica 72:1845-1857. {browse "https://doi.org/10.1111/j.1468-0262.2004.00555.x":DOI}.{p_end}

{marker optimization}{...}
{title:Optimization}

{pstd}
Hitchcock, F. L. 1941. The distribution of a product from several sources to numerous localities. Journal of Mathematics and Physics 20:224-230. {browse "https://doi.org/10.1002/sapm1941201224":DOI}.{p_end}
{pstd}
StataCorp. Mata Reference Manual, LinearProgram(): linear programming. {browse "https://www.stata.com/manuals/m.pdf":Manual}.{p_end}

{marker confidence_bands}{...}
{title:Confidence bands}

{pstd}
Clopper, C. J., and E. S. Pearson. 1934. The use of confidence or fiducial limits illustrated in the case of the binomial. Biometrika 26:404-413. {browse "https://doi.org/10.1093/biomet/26.4.404":DOI}.{p_end}
{pstd}
Hoeffding, W. 1963. Probability inequalities for sums of bounded random variables. Journal of the American Statistical Association 58:13-30. {browse "https://doi.org/10.1080/01621459.1963.10500830":DOI}.{p_end}

{marker further_reading}{...}
{title:Further reading}

{pstd}
The sources motivate the methods; they do not imply that ECOBOUNDS implements every procedure in those works. The user manual is available on the official project website.{p_end}

{marker also_see}{...}
{title:Also see}

{pstd}
{help ecobounds}; {help ecobounds_methods}; {help ecobounds_getting_started}; {help ecobounds_examples}.{p_end}

{marker author}{...}
{title:Author}

{pstd}
Badreddine (Badr) Aboufarasse, PhD. Bordeaux School of Economics (affiliated researcher), France. {browse "https://orcid.org/0009-0001-1209-8872":ORCID}.{p_end}
{pstd}
{browse "https://aboufarasse.github.io/ecobounds/":Official website and manual}; {browse "https://github.com/ABOUFARASSE/ecobounds":repository}; {browse "https://doi.org/10.5281/zenodo.25656569":historical software DOI (version 0.7.1)}.{p_end}
{pstd}
Version 0.7.2 incorporates positive objective normalization at all four existing scaling sites. The development build passed the native Phase 14B.2 suite on Stata 17 for Windows; see the website for release validation and limitations. MIT license.{p_end}
