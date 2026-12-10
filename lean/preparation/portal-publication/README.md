# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Guo–Han Conjecture 2 on purely automatic apwenian sequences over alphabets with one odd letter

## Original statement

    Let $\Sigma\subseteq\mathbb{N}$ be a finite alphabet whose only odd element is $1$. Let $a=(a(n))_{n\ge 0}$ be a purely automatic sequence over $\Sigma$, meaning that it is a fixed point of a $p$-uniform morphism $\sigma$ on $\Sigma$ for some integer $p\ge 2$.
    
    Is $a$ apwenian if and only if it is period-doubling-like, that is,
    $$
    \bigl(a(0)=1\ \text{and}\ \forall n\ge 0,\ a(n)\equiv a(2n+1)+a(2n+2)\pmod 2\bigr)
    \quad\Longleftrightarrow\quad
    \forall n\ge 0,\ a(n)\equiv P(n)\pmod 2,
    $$
    where $P$ is the binary period-doubling sequence?

## Source or original work

    Ying-Jun Guo and Guo-Niu Han, On a family of automatic apwenian sequences, Discrete Mathematics 348 (2025), 114399. DOI 10.1016/j.disc.2025.114399. Author version dated November 30, 2024, §4, Conjecture 2, p. 11.

## Definitions and assumptions

    Here $\mathbb{N}=\{0,1,2,\ldots\}$. A $p$-uniform morphism assigns each letter $s\in\Sigma$ a word $\sigma(s)$ of length $p$ over $\Sigma$ and acts on words by concatenation. With positions indexed from zero, its fixed-point condition is
    $$
    a(pn+r)=\sigma(a(n))[r]\qquad(n\ge 0,\ 0\le r<p).
    $$
    The period-doubling sequence is the fixed point beginning with $1$ of $1\mapsto 10$, $0\mapsto 11$. Equivalently,
    $$
    P(2n)=1,\qquad P(2n+1)=1-P(n)\qquad(n\ge 0).
    $$
