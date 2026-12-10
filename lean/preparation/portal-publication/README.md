# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the order-9 master Somos sequence have infinite half-diamond rank?

## Original statement

    Let $K=\mathbb{Q}(\alpha_1,\alpha_2,\alpha_3,\alpha_4,x_0,\ldots,x_8)$ be the rational function field in thirteen independent indeterminates. Let $S$ be the nonzero-term, doubly infinite master Somos sequence of order $9$ over $K$, with seed $S_j=x_j$ for $0\le j\le 8$ and recurrence
    $$
    S_kS_{k+9}=\alpha_1 S_{k+1}S_{k+8}+\alpha_2 S_{k+2}S_{k+7}
    +\alpha_3 S_{k+3}S_{k+6}+\alpha_4 S_{k+4}S_{k+5}
    \qquad(k\in\mathbb{Z}).
    $$
    
    Write $M(u,v)=S_uS_v$ for $u,v\in\mathbb{Z}$. For a nonnegative integer $r$, take integer lists $d_1,\ldots,d_{r+1}$ of diagonal offsets and $a_1,\ldots,a_{r+1}$ of anti-diagonal offsets. The entries within each list must be distinct, all offsets in both lists must have the same residue modulo $2$, and the entries of at least one of the lists must all have the same residue modulo $4$. The resulting half-diamond submatrix has entries
    $$
    H_{ij}=M\!\left(\frac{d_i+a_j}{2},\frac{a_j-d_i}{2}\right)
    =S_{(d_i+a_j)/2}\,S_{(a_j-d_i)/2},
    \qquad 1\le i,j\le r+1.
    $$
    
    Is the half-diamond rank of $M$ infinite? Equivalently, for every nonnegative integer $r$, can the offset lists be chosen so that $\det H\ne 0$?

## Source or original work

    Nikolai Beluhov, Diamond Determinants and Somos Sequences, arXiv:2602.24239v2 (17 June 2026). §10, second paragraph, second question, master-sequence case, printed and PDF p. 23. The master sequence and half-diamond minors are defined in §2, pp. 5–6.

## Definitions and assumptions

    The sequence is indexed by all of $\mathbb{Z}$. At each step, specialization of the indeterminates to $1$ gives the corresponding positive term of the order-$9$ unit Somos sequence. Thus no term is zero in $K$, and the recurrence and seed determine the master sequence uniquely in both directions.
