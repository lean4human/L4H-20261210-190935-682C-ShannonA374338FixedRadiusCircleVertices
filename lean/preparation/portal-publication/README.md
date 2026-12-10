# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shannon’s OEIS A374338 conjecture on fixed-radius circle vertex counts

## Original statement

    Prove that for every pair of distinct starting points $a,b$ in the Euclidean plane, the total number $v_{a,b}(n)$ of retained vertices after $n$ iterations satisfies the following formulas for natural numbers $n\ge 1$ and $k$.
    
    $$
    v_{a,b}(n)=
    \begin{cases}
    (3n^2+5n+4)/3 & \text{if } n=3k+1,\ k\ge 0,\\
    (3n^2+5n)/3 & \text{if } n=3k,\ k\ge 1,\\
    (3n^2+5n+2)/3 & \text{if } n=3k-1,\ k\ge 1.
    \end{cases}
    $$

## Source or original work

    OEIS A374338, archived internal revision 21 (10 November 2026), the “Conjectured” block of %F (lines 18–21). The three clauses cover every positive iteration. The %A field (line 26) credits Scott R. Shannon on 5 July 2024. The conjecture block has no separate signature or date. The fixed TrureTuring dossier identifies it in revision 15.

## Definitions and assumptions

    Set $V_0=\{a,b\}$ and keep the radius $r=\operatorname{dist}(a,b)$ fixed. To form $V_{n+1}$, keep all of $V_n$ and simultaneously adjoin every common point of two circles of radius $r$ whose centers are distinct points in $V_n$. Count each vertex once, so $v_{a,b}(n)=|V_n|$. The first two positive iteration counts are $4$ and $8$.
