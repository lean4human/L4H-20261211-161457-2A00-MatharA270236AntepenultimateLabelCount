# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s antepenultimate-label count conjecture for OEIS A270236

## Original statement

    For a positive integer $m$, let $R_m$ be the set of restricted-growth functions of length $m$, written as sequences $(f(1),\ldots,f(m))$ of positive integers. These satisfy
    $$
    f(1)=1,\qquad 1\le f(j)\le 1+\max_{1\le i<j} f(i)\quad (2\le j\le m).
    $$
    For a positive integer $p$, define the total number of occurrences of $p$ by
    $$
    T(m,p)=\sum_{f\in R_m}\#\{j\in\{1,\ldots,m\}: f(j)=p\}.
    $$
    Prove that for every natural number $n>1$,
    $$
    T(n+1,n-1)=2+\frac{n(n+1)(3n^2-5n+26)}{24}.
    $$

## Source or original work

    R. J. Mathar. The On-Line Encyclopedia of Integer Sequences, entry A270236. 13 March 2016. The second conjecture in the Formula field. The Name and Comments fields define the count.

## Definitions and assumptions

    The identity ranges over all $n\in\mathbb{N}$ with $n\ge 2$. Each position carrying the label $n-1$ contributes one to the total over words of length $n+1$. The Lean definition counts the same words in reverse order and uses natural-number division by $24$. The numerator in the displayed quotient is divisible by the denominator on this range.
