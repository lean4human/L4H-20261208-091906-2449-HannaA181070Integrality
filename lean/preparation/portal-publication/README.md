# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s integrality conjecture for OEIS A181070

## Original statement

    Define the formal power series
    $$L(x)=\sum_{n\ge 1}\sum_{k=0}^{n}\binom{n}{k}^{k+1}\frac{x^{n+k}}{n},\qquad A(x)=\exp(L(x)).$$
    Show that every ordinary coefficient of $A(x)$, including its constant coefficient, is an integer. Explicitly, prove
    $$\forall m\in\mathbb{N},\quad \exists z\in\mathbb{Z},\quad [x^m]A(x)=\iota(z).$$

## Source or original work

    Paul D. Hanna proposed the conjecture in OEIS A181070 on October 2, 2010. OEIS A181070, Name (%N), first Comments line (%C), Offset (%O), and Author (%A).

## Definitions and assumptions

    Work in $\mathbb{Q}[[x]]$. The logarithm has zero constant term, so the formal exponential is defined degree by degree and $A(0)=1$. The indices $n,k,m$ are natural numbers with $n\ge 1$ and $0\le k\le n$ in the logarithmic sum. Here $\mathbb{N}$ includes zero, $[x^m]$ extracts the ordinary coefficient of degree $m$, and $\iota\colon \mathbb{Z}\hookrightarrow\mathbb{Q}$ is the natural inclusion.
