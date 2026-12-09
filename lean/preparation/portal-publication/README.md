# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Meer–Weeks conjecture on the standardized fifth moment of distributions bounded on one side

## Original statement

    Let $P$ be a Borel probability law on $\mathbb{R}$, let $X(x)=x$, and write
    $$
    m=\mathbb{E}_P[X],\qquad v=\mathbb{E}_P[(X-m)^2],\qquad
    \sigma=\sqrt v,\qquad
    D_5=\frac{\mathbb{E}_P[(X-m)^5]}{\sigma^5}.
    $$
    Let $F(z)=z^3-z+z^{-1}-z^{-3}$ for $z\ne 0$. Do the following two implications hold for every such law with $\mathbb{E}_P[|X|^5]<\infty$ and $v>0$?
    
    - For every $L\in\mathbb{R}$ such that $X\ge L$ almost surely, $D_5\ge F\!\left(\frac{\sigma}{m-L}\right)$.
    - For every $U\in\mathbb{R}$ such that $X\le U$ almost surely, $D_5\le -F\!\left(\frac{\sigma}{U-m}\right)$.
    
    Reflection $X\mapsto -X$ replaces $U$ by the lower bound $-U$, preserves the standard deviation and reverses the sign of $D_5$.

## Source or original work

    David J. Meer and Eric R. Weeks, Bounded distributions place limits on skewness and larger moments, PLOS ONE 19(2), e0297862 (2024), DOI 10.1371/journal.pone.0297862, §3.3, Eq. (44) and the reflected upper bound. See also arXiv:2308.05006v2, §3.3, p. 10.

## Definitions and assumptions

    The law has finite fifth absolute moment and strictly positive variance. Each implication uses its own almost-sure bound. The relevant gap, $m-L$ or $U-m$, is positive under these hypotheses. The ratios use the distance from the mean to the endpoint and are valid when $m=0$.
