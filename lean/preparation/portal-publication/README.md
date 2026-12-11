# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Beccaria and Hagendorf’s centre density conjecture for the open staggered fermion chain

## Original statement

    Fix any $y\in\mathbb R$. For each $n\ge 1$, take a nonzero zero-energy ground state $\Psi_n(y)$ of the open staggered fermion chain defined below, on $N=3n$ sites in the sector with $n$ particles. Set
    $$
    j_c(n)=
    \begin{cases}
    3n/2 & \text{if }n\text{ is even},\\
    3(n+1)/2 & \text{if }n\text{ is odd}.
    \end{cases}
    $$
    For every such choice of the ground states, prove that the normalized occupation probabilities at these sites converge as $n\to\infty$ and that, with $t=|y|$,
    $$
    \lim_{n\to\infty}\rho_n^{(j_c(n))}(y)=
    \begin{cases}
    \dfrac{2t^2}{1+2t^2+\sqrt{1+8t^2}} & \text{if }0\le t\le 1,\\[6pt]
    \dfrac{4t^2-1-4t\sqrt{t^2-1}}{1+8t^2} & \text{if }t>1.
    \end{cases}
    $$
    The first branch is the rationalized form of the paper's weak-coupling expression $\frac{1+2t^2-\sqrt{1+8t^2}}{2(t^2-1)}$ for $0\le t<1$. It gives $1/3$ at $t=1$, the value of the strong-coupling expression there.

## Source or original work

    Matteo Beccaria and Christian Hagendorf. A staggered fermion chain with supersymmetry on open intervals. Journal of Physics A, 2012. DOI 10.1088/1751-8113/45/36/365201. Section three, subsection two, part three, centre density paragraph on page thirteen.

## Definitions and assumptions

    Sites are numbered $1,\ldots,N$. The Hilbert space has an orthonormal occupation basis indexed by binary configurations with no two adjacent occupied sites. The inaccessible boundary sites $0$ and $N+1$ are empty. Let $c_j$ remove a fermion from site $j$ with sign $(-1)^{\sum_{k<j}a_k}$ in the occupation configuration $a$, and give zero if that site is empty. Write $\widehat n_j$ for the occupation projection at site $j$, $P_j=I-\widehat n_j$, and $P_0=P_{N+1}=I$. Define
    $$
    d_j=P_{j-1}c_jP_{j+1},\qquad Q(y)=\sum_{j=1}^{N}\lambda_j d_j,\qquad
    H(y)=Q(y)Q(y)^\dagger+Q(y)^\dagger Q(y).
    $$
    Here $\dagger$ is the Hilbert-space adjoint and the staggering of type two is $\lambda_{3p-2}=\lambda_{3p-1}=y$ and $\lambda_{3p}=1$ for $1\le p\le n$. The ground state satisfies $H(y)\Psi_n(y)=0$ and is supported on configurations with exactly $n$ occupied sites. The density is
    $$
    \rho_n^{(j)}(y)=
    \frac{\langle\Psi_n(y),\widehat n_j\Psi_n(y)\rangle}{\|\Psi_n(y)\|^2}.
    $$
    For nonzero coupling the paper gives the existence and uniqueness up to scale of this ground state by cohomology. At $y=0$ the state in this sector occupies precisely the sites $3p-1$, so $\rho_n^{(j_c(n))}(0)=0$. Changing the sign of each occupied-site basis factor on sites congruent to one or two modulo three conjugates $H(y)$ to $H(-y)$ and preserves all occupation probabilities. This gives the dependence on $|y|$.
