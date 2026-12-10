# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hilbert–Schmidt distance conjecture for noisy four-qubit Smolin states

## Original statement

    For every real $p\in[0,1]$, the following distances are attained minima. For each of the partitions $\{1\}:\{2,3,4\}$, $\{1\}:\{2\}:\{3,4\}$, and $\{1\}:\{2\}:\{3\}:\{4\}$,
    $$
    D_{\mathcal P}(\rho_p)=
    \begin{cases}
    0 & 0\le p\le \tfrac13,\\
    \tfrac{\sqrt{3}}4\left(p-\tfrac13\right) & \tfrac13<p\le 1.
    \end{cases}
    $$
    
    For the partition $\{1,2\}:\{3,4\}$, the distance is $D_{\mathcal P}(\rho_p)=0$ throughout $[0,1]$.

## Source or original work

    Xuanran Zhu, Keyi Huang, Chao Zhang, Xinfang Nie, Qi Zhao and Dawei Lu. Universal entanglement detection with geometrically optimal witnesses. arXiv:2610.17592v1 (2026). Phys. Rev. A 114, 042409 (2026). DOI 10.1103/82gn-78lv. Appendix G.2, “Four-qubit Smolin state”, printed and PDF p. 11, Eqs. (G4)–(G8). Eqs. (G7)–(G8) give the conjecture. Figure 10 on p. 12 plots the four partitions.

## Definitions and assumptions

    Let $I_{16}$ be the identity on four qubits and let $\sigma_x,\sigma_y,\sigma_z$ be the Pauli matrices. Define the Smolin state $\rho_S$ and its white-noise mixture $\rho_p$ by
    $$
    \rho_S=\frac{I_{16}+\sigma_x^{\otimes 4}+\sigma_y^{\otimes 4}+\sigma_z^{\otimes 4}}{16},
    \qquad
    \rho_p=p\rho_S+(1-p)\frac{I_{16}}{16}.
    $$
    
    For a partition $\mathcal P$ of the four qubits, let $\mathrm{SEP}(\mathcal P)$ consist of the finite convex mixtures of tensor products of density matrices, one density matrix for each block. Each density matrix is positive semidefinite with trace one. Write
    $$
    D_{\mathcal P}(\rho)=\min_{\tau\in\mathrm{SEP}(\mathcal P)}\|\rho-\tau\|_{\mathrm{HS}},
    \qquad
    \|X\|_{\mathrm{HS}}=\sqrt{\operatorname{Re}\operatorname{tr}(X^\dagger X)}.
    $$
