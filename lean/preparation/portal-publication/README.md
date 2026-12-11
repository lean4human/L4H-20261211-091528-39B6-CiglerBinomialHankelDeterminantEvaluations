# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s Conjecture Seventeen on binomial Hankel determinant evaluations

## Original statement

    Let $r,N$ be nonnegative integers and $s,t$ integers. Form the coefficients and determinants
    $$
    c_{r,t}=
    \begin{cases}
    \binom{2t+r}{t}, & t\ge 0,\\
    0, & t<0,
    \end{cases}
    \qquad
    d_{r,s}(N)=\det\bigl(c_{r,i+j+s}\bigr)_{0\le i,j<N}.
    $$
    Take the empty determinant to be $d_{r,s}(0)=1$.
    
    Do the following five identities hold simultaneously for every integer $k\ge 1$, every integer $m\ge -1$, and every integer $n\ge 0$, as stated in Conjecture Seventeen?
    $$
    \begin{aligned}
    d_{2k+2m+1,-m}\bigl((2k+2m+1)n\bigr)
      &= (2n+1)^k,\\
    d_{2k+2m+1,-m}\bigl((2k+2m+1)n+1+m\bigr)
      &= (-1)^{\binom{m+1}{2}}(2n+1)^k,\\
    d_{2k+2m+1,-m}\bigl((2k+2m+1)n+k+m+1\bigr)
      &= (-1)^{\binom{m+k+1}{2}}4^k(n+1)^k,\\
    d_{2k+2m,-m}\bigl((2k+2m)n\bigr)
      &= (-1)^{(k+m)n},\\
    d_{2k+2m,-m}\bigl((2k+2m)n+m+1\bigr)
      &= (-1)^{\binom{m+1}{2}+(k+m)n}.
    \end{aligned}
    $$

## Source or original work

    Johann Cigler, Some experimental observations about Hankel determinants of convolution powers of Catalan numbers, arXiv preprint, second version, 2023. Section Four, Conjecture Seventeen and the preceding determinant definition, printed page eleven.

## Definitions and assumptions

    The conjecture uses $k\ge 1$, $m\ge -1$ and $n\ge 0$ with all three parameters integral. The determinant shift is the signed integer $-m$. For a nonnegative upper index $a$, use the convention $\binom{a}{b}=0$ when $b>a$.
