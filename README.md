# ecobounds - 0.6.1-alpha

Research preview: partial identification of policy incidence and vulnerability in Stata.

## Installation
After the repository is published, replace OWNER and REPOSITORY in:

```stata
net install ecobounds, from("https://raw.githubusercontent.com/OWNER/REPOSITORY/v0.6.1-alpha")
ecobounds buildinfo
help ecobounds
```

For local installation, use the absolute path to this directory in from(). Stata 17 syntax target; native validation on Stata 18 MP. Stata 17 compatibility remains unverified.

## Example
```stata
ecobounds gap, cp(100) cn(200) dp(20) dn(10) total(60) delta(.1)
return list
```
Identification bounds are conditional on supplied assumptions; they are not automatically confidence intervals. Survey transport and complex-design inference require separate justification.

## Citation
Aboufarasse, B. (2026). ecobounds: Partial identification of policy incidence and vulnerability. Version 0.6.1-alpha [Stata software].

## Status
Publication and license approval pending. No SSC accession or DOI assigned.
