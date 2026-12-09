# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hyman’s explicit two-scale band for the leading digits of primes

## Original statement

    Give an explicit constant $C>0$ such that for every real cutoff $N\ge 10^{19}$ and every decimal leading digit $d\in\{1,\ldots,9\}$, the coefficients defined below give the bound
    
    $$
    \left|\frac{\pi_d(N)}{\pi(N)}-P_d(\eta)-\frac{\Phi_d(\eta)}{K}\right|
    \le \frac{C}{K^2}.
    $$
    
    Hyman asks whether Dusart’s inequalities or sharper explicit prime-counting estimates can produce such a constant. The Lean target asks for one constant that works at all the stated cutoffs and for all nine digits.

## Source or original work

    James M. Hyman, Leading Digits of Primes: Closed Forms to All Orders, Divergence and the Riemann Hypothesis, arXiv:2612.00674v1 (1 December 2026). DOI 10.48550/arXiv.2612.00674. §6.1, Open Problem 1, “An explicit two-scale band,” printed and PDF p. 22. Theorem 2.1 and equations (2)–(4), pp. 6–8, and Corollary 2.2, pp. 8–9, specify the coefficients.

## Definitions and assumptions

    Let $N$ be a real cutoff with $N\ge 10^{19}$ and let $d\in\{1,\ldots,9\}$ be a decimal digit. The function $\pi(N)$ counts primes $p\le N$, and $\pi_d(N)$ counts those primes with leading decimal digit $d$. Both counts include $N$ if it is prime and, for $\pi_d$, has the specified digit. A positive integer begins with $d$ exactly when it belongs to some interval $[d\,10^j,(d+1)10^j)$ with $j\in\mathbb Z$.
    
    Write $K=\lfloor\log_{10}N\rfloor$, $\eta=N/10^K$, $m=\lfloor\eta\rfloor$ and $f=\eta-m$. Here $\log$ denotes the natural logarithm and $\mathbf{1}$ denotes an indicator. The coefficients from equations (3)–(4) and Corollary 2.2 are
    
    $$
    \begin{aligned}
    g_d&=\mathbf{1}_{d<m}+f\mathbf{1}_{d=m}, & D_d&=\tfrac19+g_d,\\
    A_d&=(d+1)\log(d+1)-d\log d, & B&=\eta\log\eta-m\log m,\\
    c_d&=\tfrac19\left(\tfrac{10}{9}-\frac{A_d}{\log 10}\right),\\
    E_d&=\tfrac19+c_d\log 10+(1-A_d)\mathbf{1}_{d<m}+(f-B)\mathbf{1}_{d=m},\\
    P_d(\eta)&=\frac{1+9g_d}{9\eta}, &
    \Phi_d(\eta)&=\frac{P_d(\eta)}{\log 10}\left(\frac{E_d}{D_d}-(1-\log\eta)\right).
    \end{aligned}
    $$
