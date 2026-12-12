# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Quaternionic Kraus Conjecture

## Original statement

    A nonzero $x\in\mathcal Q$ belongs to the common entropy domain when $\langle\tau_\alpha,x\rangle\ne 0$ for every $\alpha\in\Omega$ and $\langle\omega_\beta,x\rangle\ne 0$ for every $\beta\in\Delta$. For such a state, write $x/\|x\|$ for right multiplication by the inverse of the real norm, and define the two densities
    $$
    p_\tau(\alpha)=|\langle\tau_\alpha,x/\|x\|\rangle|^2,
    \qquad p_\omega(\beta)=|\langle\omega_\beta,x/\|x\|\rangle|^2.
    $$
    Use the natural logarithm to define the Shannon entropies, allowing $+\infty$.
    $$
    S_\tau(x)=-\int_\Omega p_\tau(\alpha)\log p_\tau(\alpha)\,d\mu(\alpha),
    \qquad
    S_\omega(x)=-\int_\Delta p_\omega(\beta)\log p_\omega(\beta)\,d\nu(\beta).
    $$
    Let the overlap be the pointwise supremum over all index pairs.
    $$
    c=\sup_{\alpha\in\Omega,\,\beta\in\Delta}
    |\langle \tau_\alpha,\omega_\beta\rangle|.
    $$
    Prove or refute that every such pair of frames and every such state satisfy
    $$
    S_\tau(x)+S_\omega(x)\ge -2\log c\ge 0.
    $$

## Source or original work

    K. Mahesh Krishna. Quaternionic Buzano-Dragomir Inequality and Deutsch Entropic Uncertainty Principle. First arXiv version, 2026. Conjecture Two dot Fourteen on page twelve.

## Definitions and assumptions

    Let $(\Omega,\mu)$ and $(\Delta,\nu)$ be arbitrary measure spaces, and let $\mathcal Q$ be a complete right quaternionic Hilbert space. Take two one-bounded continuous Parseval frames $(\tau_\alpha)_{\alpha\in\Omega}$ and $(\omega_\beta)_{\beta\in\Delta}$ for $\mathcal Q$. For each $y\in\mathcal Q$ the coefficient maps $\alpha\mapsto\langle\tau_\alpha,y\rangle$ and $\beta\mapsto\langle\omega_\beta,y\rangle$ are measurable and satisfy
    $$
    \int_\Omega |\langle \tau_\alpha,y\rangle|^2\,d\mu(\alpha)
    = \|y\|^2
    = \int_\Delta |\langle \omega_\beta,y\rangle|^2\,d\nu(\beta).
    $$
    The bounds $\|\tau_\alpha\|\le 1$ and $\|\omega_\beta\|\le 1$ hold for every index.
