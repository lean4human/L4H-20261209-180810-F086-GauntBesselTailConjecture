# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gaunt’s Conjecture 2.4 on the sharp weighted Bessel K tail bound

## Original statement

    For every real $n<1$ and $\nu\ge 1-n+\sqrt{2(1-n)}$, prove the strict bound for every $x>0$.
    
    $$
    T_{n,\nu}(x)>x^{-\nu}K_{\nu+n-\alpha_{\nu,n}}(x).
    $$
    
    The bound is sharp in the Bessel order. The identity $K_{-r}(x)=K_r(x)$ gives the same bound with $\alpha'_{\nu,n}$. For every real $\beta\notin\{\alpha_{\nu,n},\alpha'_{\nu,n}\}$, either
    
    $$
    x^{-\nu}K_{\nu+n-\beta}(x)
    <x^{-\nu}K_{\nu+n-\alpha_{\nu,n}}(x)
    $$
    
    holds for all $x>0$, or there is some $y>0$ for which
    
    $$
    T_{n,\nu}(y)<y^{-\nu}K_{\nu+n-\beta}(y).
    $$
    
    At $n=1$, prove the equality for every real $\nu$ and every $x>0$.
    
    $$
    T_{1,\nu}(x)=x^{-\nu}K_\nu(x).
    $$

## Source or original work

    Robert E. Gaunt, Inequalities for some integrals involving modified Bessel functions, Proc. Amer. Math. Soc. 147 (2019), 2937–2951. DOI 10.1090/proc/14433. arXiv:1806.00524v2 (2018). arXiv:1806.00524v2, §2, manuscript and PDF p. 7, Conjecture 2.4, equation (2.17) and the sharpness paragraph immediately after it.

## Definitions and assumptions

    For real order $r$ and $z>0$, let $K_r(z)$ be the modified Bessel function of the second kind. For real $n,\nu$ and $x>0$, define the weighted tail by $T_{n,\nu}(x)$ below.
    
    $$
    K_r(z)=\int_0^\infty e^{-z\cosh u}\cosh(ru)\,du,
    \qquad T_{n,\nu}(x)=\int_x^\infty t^{-\nu}K_{\nu+n}(t)\,dt.
    $$
    
    For $n<1$ and $\nu\ge 1-n+\sqrt{2(1-n)}$, define the two shifts by
    
    $$
    \alpha_{\nu,n}=\nu+n-\sqrt{(\nu+n)^2-2\nu-1},
    \qquad
    \alpha'_{\nu,n}=\nu+n+\sqrt{(\nu+n)^2-2\nu-1}.
    $$
