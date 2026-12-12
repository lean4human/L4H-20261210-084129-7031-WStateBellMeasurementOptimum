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

## Source attribution

Authors: Sudip Chakrabarty, Amit Kundu

Location: §III.D, “W states”, and the caption of Table III, p. 5. The variational quantity is defined in §III.B, Proposition 1 and Eqs. (10)–(12), pp. 4–5.

Chakrabarty and Kundu obtain the lower bound using the standard frames and the index pairs (3,3) and (1,3). They report that numerical optimization finds no larger value. The Omega Institute’s TrureTuring proves the exact variational optimum, including the upper bound over arbitrary frames and its attainment, in the cited fixed Lean declaration.

Previous manuscript commit: `1c83e24ecfe8c1173928b4c6cb318bd8601dfd20`

## 中文题面

令 $\lvert W\rangle=(\lvert001\rangle+\lvert010\rangle+\lvert100\rangle)/\sqrt{3}$，$\rho_W=\lvert W\rangle\langle W\rvert$，并用 $\boldsymbol{\sigma}=(\sigma_1,\sigma_2,\sigma_3)$ 表示泡利矩阵。对于 $\mathbb R^3$ 中的正交归一标架 $(e_1,e_2,e_3)$ 和 $(f_1,f_2,f_3)$，令 $A_i=e_i\cdot\boldsymbol{\sigma}$、$C_i=f_i\cdot\boldsymbol{\sigma}$（$i=1,2,3$），并令 $A_0=C_0=I_2$。定义实关联向量
$$
(\tau_{\mu\nu})_k=\operatorname{Tr}\!\left[\rho_W(A_\mu\otimes\sigma_k\otimes C_\nu)\right],\qquad k=1,2,3.
$$
对 $u,v\in\mathbb R^3$，定义
$$
\Lambda(u,v)=\max_{\|n\|=\|n'\|=1,\ n\cdot n'=0}
\bigl((u\cdot n)^2+(v\cdot n')^2\bigr).
$$
证明命题 1 的变分量满足
$$
\mathcal N_c(W)=
\sqrt{\max_{(e_i),(f_j)}\ \max_{\mu,\nu,\mu',\nu'\in\{0,1,2,3\}}
\Lambda(\tau_{\mu\nu},\tau_{\mu'\nu'})}
=\frac{\sqrt{13}}{3}.
$$

## Mathematical value

The exact value gives a sharp bound over all Bell state measurement frames in this W state network. The white noise scaling in Appendix G gives a critical visibility of three divided by the square root of thirteen within the same measurement class.

## 中文价值说明

该精确值给出这一 W 态网络在所有贝尔态测量标架上的最佳界。由附录 G 的白噪声缩放关系可知，同一测量类的临界可见度为三除以十三的平方根。
