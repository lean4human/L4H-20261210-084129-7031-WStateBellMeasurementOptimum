# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact Bell-state-measurement optimum for W sources in a closed network

## Original statement

    Let $\lvert W\rangle=(\lvert001\rangle+\lvert010\rangle+\lvert100\rangle)/\sqrt{3}$ and $\rho_W=\lvert W\rangle\langle W\rvert$. Write $\boldsymbol{\sigma}=(\sigma_1,\sigma_2,\sigma_3)$ for the Pauli matrices. For orthonormal frames $(e_1,e_2,e_3)$ and $(f_1,f_2,f_3)$ of $\mathbb R^3$, put $A_i=e_i\cdot\boldsymbol{\sigma}$, $C_i=f_i\cdot\boldsymbol{\sigma}$ for $i=1,2,3$, and $A_0=C_0=I_2$. Define the real correlation vector by
    $$
    (\tau_{\mu\nu})_k=\operatorname{Tr}\!\left[\rho_W(A_\mu\otimes\sigma_k\otimes C_\nu)\right],\qquad k=1,2,3.
    $$
    For $u,v\in\mathbb R^3$, set
    $$
    \Lambda(u,v)=\max_{\|n\|=\|n'\|=1,\ n\cdot n'=0}
    \bigl((u\cdot n)^2+(v\cdot n')^2\bigr).
    $$
    Prove that the variational value in Proposition 1 is
    $$
    \mathcal N_c(W)=
    \sqrt{\max_{(e_i),(f_j)}\ \max_{\mu,\nu,\mu',\nu'\in\{0,1,2,3\}}
    \Lambda(\tau_{\mu\nu},\tau_{\mu'\nu'})}
    =\frac{\sqrt{13}}{3}.
    $$

## Source or original work

    Sudip Chakrabarty and Amit Kundu, Network nonlocality with tripartite entangled sources, arXiv:2610.35838v1 (26 October 2026). DOI 10.48550/arXiv.2610.35838. §III.D, “W states”, and the caption of Table III, p. 5. The variational quantity is defined in §III.B, Proposition 1 and Eqs. (10)–(12), pp. 4–5.

## Definitions and assumptions

    The closed network uses two independent identical pure W sources. Alice and Charlie use Bell-state measurements in their respective frames, and the two outer nodes use projective qubit measurements. The frames range over all orthonormal frames of $\mathbb R^3$. The four indices vary independently, including zero and coincident pairs.
