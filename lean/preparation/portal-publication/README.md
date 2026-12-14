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

## Source attribution

Authors: Yair Caro, Zsolt Tuza

Location: Yair Caro and Zsolt Tuza, The Albertson–Turán problem and degree-monotone paths, arXiv:2612.16388v1, 10 December 2026. Section 6, item 1, printed and PDF p. 11, universal equality.

Caro and Tuza establish equality above an explicit threshold. Caro, Lauri and Zarb jointly proposed a related equality in 2014. Trureturing gives a complete formal refutation of the 2026 universal equality using a connected graph on 49 vertices.

Previous manuscript commit: `c30d0c3dd7740668ba75f7f420465ce7dcbe4d5e`

## 中文题面

若一条简单路径的各顶点在原图 $G$ 中的度数沿路径顺序单调不降或单调不升，则称它为度单调路径。令 $mp(G)$ 为度单调路径所含顶点数的最大值。

令 $g(n,r+1)$ 为所有满足 $mp(G)\le r$ 的 $n$ 顶点有限无向简单图 $G$ 的最大边数，允许图不连通。令 $f(n,r+1)$ 为下列表达式在所有满足 $1\le a_1<\cdots<a_r$ 且 $\sum_{i=1}^r a_i=n$ 的整数分部大小上的最大值。

$$
\binom{n}{2}-\sum_{i=1}^{r}\binom{a_i}{2}
$$

Caro 与 Tuza 的推论 10 证明，当 $n$ 达到或超过一个显式的 $O(r^4)$ 门槛时，总有 $g(n,r+1)=f(n,r+1)$。同一项还提出一个分类问题。对每个固定的 $r$，在所述范围内求最大的或全部的阶数 $n$，使得存在一个有 $n$ 个顶点的非完全 $r$ 部图 $G$，满足 $mp(G)\le r$ 且边数严格超过 $f(n,r+1)$。

是否对下述范围内的每一对整数 $r,n$ 都有 $g(n,r+1)=f(n,r+1)$？
