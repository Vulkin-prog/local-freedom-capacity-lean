# Research log

## Lemma 3.1. Separation of distinct typed shifts

[Zenodo 23319030](https://doi.org/10.5281/zenodo.23319030) · `N3_publication/sections/03_local.tex`, lines 12–19 (PDF p. 10)

[`factorization`](../LocalFreedom.lean#L24) · [`divisor`](../LocalFreedom.lean#L30) · [`size`](../LocalFreedom.lean#L36) · [`nonzero`](../LocalFreedom.lean#L56) · [`separation`](../LocalFreedom.lean#L83)

Write $x=u+t$, $y=u+s$, $v=x-y$, $A=x^2-d$ and $B=y^2-e$. Direct expansion gives

$$
R_{d,e}(v)=(A-B)^2-4yvA+4xvB.
$$

This proves divisibility by every common divisor, including prime powers, for arbitrary integer parameters. The upper bound $|R_{d,e}(v)|\le(v^2+4)^2$ uses only $|d|,|e|\le 2$.

For nonvanishing we use the exact type set $\{-1,-2,2\}$ in the introduction. A zero displacement gives $(d-e)^2$, nonzero when the labels differ. For nonzero displacement and $d<0$, use

$$
R_{d,e}(v)=(v^2+d-e)^2-4dv^2>0.
$$

Symmetry handles $e<0$. The remaining case is $d=e=2$, with resultant $v^2(v^2-8)$. An integer square cannot equal eight. Thus the proof needs neither polynomial resultants in a field nor a division modulo the common prime.

## Remaining work

The argument separates prime factors inside one short window. The fibre, repair, capacity and global reconstruction results need further proofs.

See the [source concordance](concordance.md) for the other statements. The count of named Lean declarations is independent of the number of numbered results in the article.
