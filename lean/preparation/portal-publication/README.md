# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the degree-monotone path extremum always equal the distinct-part benchmark?

## Original statement

    A simple path in a graph $G$ is degree-monotone if the degrees of its vertices in $G$ are nondecreasing or nonincreasing in path order. Let $mp(G)$ be the largest number of vertices on such a path.
    
    Let $g(n,r+1)$ be the maximum number of edges of a finite undirected simple graph $G$ on $n$ vertices with $mp(G)\le r$, allowing disconnected graphs. Let $f(n,r+1)$ be the maximum of the following expression over integer part sizes with $1\le a_1<\cdots<a_r$ and $\sum_{i=1}^r a_i=n$.
    
    $$
    \binom{n}{2}-\sum_{i=1}^{r}\binom{a_i}{2}
    $$
    
    Corollary 10 of Caro and Tuza proves that $g(n,r+1)=f(n,r+1)$ whenever $n$ is at or above an explicit $O(r^4)$ threshold. As a separate classification problem, the same item asks, for each fixed $r$, for the largest or all orders $n$ in the stated range for which some non-complete $r$-partite graph $G$ on $n$ vertices satisfies $mp(G)\le r$ and has strictly more than $f(n,r+1)$ edges.
    
    Does $g(n,r+1)=f(n,r+1)$ hold for every integer pair $r,n$ in the range below?

## Source or original work

    Yair Caro and Zsolt Tuza, The Albertson–Turán problem and degree-monotone paths, arXiv:2612.16388v1, 10 December 2026. Section 6, item 1, printed and PDF p. 11, universal equality.

## Definitions and assumptions

    The parameters $r,n$ are integers with $r\ge 2$ and $n\ge\binom{r+1}{2}$.
