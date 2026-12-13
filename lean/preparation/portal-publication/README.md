# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    When Marked and Ordinary Graphical Stirling Numbers of the First Kind Agree

## Original statement

    Characterize when the first-kind graphical Stirling counts with and without marked vertices agree for every permitted block count. Prove the following explicit criterion. The equality
    $$s_r(G,k)=s(G,k)\quad\text{for every integer } k \text{ with } r\le k\le n$$
    holds if and only if no cycle of length $\ell$ with $2\le \ell\le n-r+1$ contains two distinct marked vertices.

## Source or original work

    Daniel Yaqubi and Madjid Mirzavaziri, On the Graphical r-Stirling Numbers of the First Kind for Specific Graph Families, arXiv preprint version one, Problem Six dot Four.

## Definitions and assumptions

    Let $G$ be a simple graph on the labelled vertex set $\{1,\ldots,n\}$, and fix $1\le r\le n$. The marked vertices are $1,\ldots,r$.
    
    Write $s(G,k)$ for the number of decompositions into $k$ supported cyclically ordered blocks. A singleton is allowed. An adjacent pair supports one two-cycle, which traverses its edge in both directions. In larger blocks every vertex must be adjacent to its successor, including across the closing edge. Cyclic rotations specify the same order and opposite orientations count separately. The count $s_r(G,k)$ keeps exactly those decompositions in which the marked vertices lie in distinct blocks. The cycle criterion uses the same convention for two-cycles.
