# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős’s reciprocal sum bound for sets avoiding equal pairwise least common multiples

## Original statement

    For every fixed $k\ge 3$ there is a constant $C_k>0$ such that for all sufficiently large $N$,
    $$f_k(N)\le C_k\frac{\log N}{\log\log N}.$$

## Source or original work

    Paul Erdős, Some Extremal Problems in Combinatorial Number Theory, 1970, printed page 127, equations (19) and (20) and the following count.

## Definitions and assumptions

    Fix an integer $k\ge 3$. For each positive integer $N$, consider subsets $A\subseteq\{1,\ldots,N\}$. A set is admissible if it contains no distinct elements $a_1,\ldots,a_k$ with
    $$\operatorname{lcm}(a_i,a_j)=\operatorname{lcm}(a_1,a_2)\qquad(1\le i<j\le k).$$
    Let $f_k(N)$ be the maximum of $\sum_{a\in A}1/a$ over all admissible sets $A$.
