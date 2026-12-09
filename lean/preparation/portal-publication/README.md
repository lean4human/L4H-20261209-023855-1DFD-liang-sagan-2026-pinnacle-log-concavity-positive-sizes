# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Liang–Sagan Question 8.6(b) on log-concavity of ordered pinnacle counts for positive sizes

## Original statement

    For a positive integer $n$, let $S_n$ be the set of permutations of $[n]=\{1,\ldots,n\}$. A pinnacle of $\pi\in S_n$ is the value $\pi_j$ at an internal position $1<j<n$ with $\pi_{j-1}<\pi_j>\pi_{j+1}$.
    
    Fix a finite word $\sigma$ of pairwise distinct positive integers, allowing the empty word. Let $a_n$ be the number of permutations in $S_n$ whose pinnacle values, read from left to right, form exactly $\sigma$.
    
    Is $(a_n)_{n\ge 1}$ log-concave for every such $\sigma$? Equivalently, does
    $$
    a_{m-1}a_{m+1}\le a_m^2
    $$
    hold for every integer $m\ge 2$?

## Source or original work

    Jinting Liang and Bruce E. Sagan, Log-concavity and log-convexity via distributive lattices, arXiv:2408.02782v2 (2026). §8.2, Question 8.6(b), printed p. 35, with the definition of the ordered pinnacle class on p. 34. The authors ask, “Is the sequence (pinₙ(σ)) log-concave?” This entry takes the sequence over sizes n ≥ 1 and includes the empty word.

## Definitions and assumptions

    The same word $\sigma$ is used at every size. The word may be empty or unattainable. If no permutation of $[n]$ has the given ordered pinnacle word, then $a_n=0$. Every centre $m\ge 2$ is tested, including those for which some counts vanish.
