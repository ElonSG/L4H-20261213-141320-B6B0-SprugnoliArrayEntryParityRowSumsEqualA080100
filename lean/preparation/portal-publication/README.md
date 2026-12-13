# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barry’s A080100 Conjecture on the Row Sums of a Sprugnoli Array Modulo Two

## Original statement

    Let $C(x)=\sum_{j\ge 0}\operatorname{Cat}_j x^j$ be the generating function of the Catalan numbers. Consider the Sprugnoli array specified by the triple
    
    $$g(x)=\frac{1}{1-4x^2},\qquad f_1(x)=x(1+xC(x^2)),\qquad f_2(x)=xC(x^2).$$
    
    By the column convention in Section 2, its entry in row $n$ and column $k$ is
    
    $$s_{n,k}=[x^n]\,g(x)f_1(x)^{k\bmod 2}(xf_2(x))^{\lfloor k/2\rfloor},\qquad 0\le k\le n.$$
    
    Let $a_n$ be the $n$th term of OEIS A080100, with $a_0=1$. For $n>0$, let $z(n)$ count zeros in the binary expansion of $n$ without leading zeros, and set $z(0)=0$.
    
    Barry's conjecture is that for every $n\ge 0$, replacing each entry of row $n$ by its least nonnegative remainder modulo two gives the following sum in the natural numbers.
    
    $$\sum_{k=0}^{n}\bigl(s_{n,k}\bmod 2\bigr)=a_n=2^{z(n)}.$$

## Source or original work

    Paul Barry. On the vertical and horizontal halves of a Sprugnoli array. arXiv:2612.09989v1 (2026). Section 6, p. 12. Column convention in Section 2, p. 3.

## Definitions and assumptions

    The triple is interpreted in $\mathbb{Z}[[x]]$. Row and column indices start at zero.
