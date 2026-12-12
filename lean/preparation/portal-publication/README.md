# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Albert and coauthors’ conjecture on differential transcendence for three-pattern avoidance

## Original statement

    Let $a_n$ be the number of permutations of length $n$ that avoid all three classical patterns $4231$, $4123$, and $4312$. Let $F(x)=\sum_{n\ge 0}a_nx^n$ be their ordinary generating series, with $a_0=1$.
    
    Is $F(x)$ differentially transcendental over $\mathbb{Q}(x)$? Equivalently, does
    $$
    P\bigl(x,F^{(0)}(x),F^{(1)}(x),\ldots,F^{(r)}(x)\bigr)\ne 0
    $$
    hold in $\mathbb{Q}[[x]]$ for every integer $r\ge 0$ and every nonzero $P\in\mathbb{Q}[X,Y_0,\ldots,Y_r]$?

## Source or original work

    Albert, Homberger, Pantone, Shar, and Vatter, Generating permutations with restricted containers, 2018, Conjecture Five dot Three. Restated in Vatter’s second arXiv version, page 26, Conjecture Five dot Eight.

## Definitions and assumptions

    A permutation $\pi$ contains a pattern $p=p_1p_2p_3p_4$ if there are indices $1\le i_1<i_2<i_3<i_4\le n$ such that $\pi(i_s)<\pi(i_t)$ if and only if $p_s<p_t$ for all $s,t\in\{1,2,3,4\}$. It avoids $p$ if there are no such indices. The derivatives $F^{(j)}$ are formal derivatives, with $F^{(0)}=F$.
