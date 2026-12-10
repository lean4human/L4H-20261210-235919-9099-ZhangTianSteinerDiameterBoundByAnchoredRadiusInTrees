# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhang–Tian Conjecture 5.1 on Steiner Diameter and Radius of Trees

## Original statement

    For a nonempty vertex set $S$ in $T$, let $d_T(S)$ be the minimum number of edges in a connected subgraph of $T$ whose vertex set contains $S$. Define the Steiner $k$-diameter by
    $$
    \varepsilon_k(v;T)
    = \max_{\substack{v\in S\subseteq V(T)\\ |S|=k}} d_T(S),
    \qquad
    \operatorname{Sd}_k(T) = \max_{v\in V(T)}\varepsilon_k(v;T).
    $$
    For an anchor set $B\subseteq V(T)$ with $|B|=k'$, define its Steiner eccentricity and the Steiner $(k,k')$-radius by
    $$
    \varepsilon_{k,k'}(B;T)
    = \max_{\substack{B\subseteq S\subseteq V(T)\\ |S|=k}} d_T(S),
    \qquad
    \operatorname{Sr}_{k,k'}(T)
    = \min_{\substack{B\subseteq V(T)\\ |B|=k'}} \varepsilon_{k,k'}(B;T).
    $$
    Zhang and Tian conjectured that every tree with the stated parameters satisfies
    $$
    \operatorname{Sd}_k(T) \le
    \frac{k}{k-k'}\operatorname{Sr}_{k,k'}(T) - \frac{k'(k'-1)}{k-k'}.
    $$

## Source or original work

    Qingnan Zhang and Yingzhi Tian, arXiv:2511.22492v1 (27 November 2025), Section 5, page 14, Conjecture 5.1. The parameters are defined in Section 1, page 2.

## Definitions and assumptions

    Let $n$, $k$, and $k'$ be integers with $n\ge k\ge 3$ and $k>k'\ge 1$. Let $T$ be a finite simple tree on $n$ vertices.
