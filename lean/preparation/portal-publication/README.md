# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s OEIS A382318 conjectures on Lambert-series cubes modulo three

## Original statement

    Prove that there exists a pair of formal power series satisfying the two defining equations. For every such pair, prove the following congruences, including that the coefficients occurring in them are integers:
    $$a(3n)\equiv b(n)\pmod{3}\qquad(n\ge0),$$
    $$a(3n+1)\equiv0\pmod{3},\qquad a(3n+2)\equiv0\pmod{3}\qquad(n\ge1).$$
    Here $n$ ranges over the natural numbers. The first congruence compares OEIS A382318 with OEIS A382319.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A382318 (entry dated April 10, 2025), A382318, COMMENTS (the sentence beginning “Conjectures:”), with OFFSET, FORMULA (1)–(3), and EXAMPLE / RELATED SERIES for the generating functions. A382319, FORMULA (1), supplies the companion equation.

## Definitions and assumptions

    Work with formal power series $A,B\in\mathbb{Q}[[x]]$ having zero constant coefficients, and write $a(n)=[x^n]A(x)$ and $b(n)=[x^n]B(x)$. For a series $F$ with zero constant coefficient, define its Lambert sum by
    $$L(F)(x)=\sum_{k\ge1}F(x^k),\qquad [x^m]L(F)=\sum_{\substack{1\le k\le m\\ k\mid m}}[x^{m/k}]F.$$
    The sum for $m=0$ is empty. A pair of solutions of the two OEIS equations must satisfy
    $$A=x+L(A)^3,\qquad B=\frac{x}{1-x}+L(B^3).$$
    In the second equation the cube is formed before taking the Lambert sum. Both OEIS entries have offset 1, so the degree-zero coefficients are zero.
