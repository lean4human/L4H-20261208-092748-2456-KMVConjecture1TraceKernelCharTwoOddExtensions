# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Trace-kernel evolution algebras for odd-degree extensions in characteristic two (Kaygorodov–Martín González–Viruel Conjecture 1)

## Original statement

    Let $K$ be a field of characteristic two and let $L/K$ be any finite extension of odd degree $d=[L:K]>1$. Set $V=\ker(\operatorname{Tr}_{L/K})$ and write $\iota\colon V\hookrightarrow L$ for the inclusion.
    
    Show that $\dim_K V=d-1>0$ and that there is a $K$-bilinear product $\mu\colon V\times V\to V$ making $V$ a perfect evolution algebra. This means $\mu$ is commutative, there is a natural basis $(e_i)$ of $V$ with $\mu(e_i,e_j)=0$ for $i\ne j$, and
    $$
    \operatorname{span}_K\{\mu(x,y):x,y\in V\}=V.
    $$
    Require the same product to satisfy
    $$
    \iota(\mu(x,x))=\iota(x)^2\qquad\text{for every }x\in V
    $$
    and
    $$
    \mu(x,x)=a x\quad\Longleftrightarrow\quad x=0
    \qquad\text{for every }a\in K\text{ and }x\in V.
    $$
    The square on the right of the first identity is computed in $L$. Taking $a=1$ gives zero as the sole idempotent.

## Source or original work

    The characteristic-two family derived from arXiv:2610.22248v1, §2.3, Conjecture 1 (Fields with odd-degree extensions), p. 27. TrureTuring's problem dossier specifies the trace kernel, its dimension and the two square laws.

## Definitions and assumptions

    The base field satisfies $\operatorname{char} K=2$. The extension $L/K$ is finite of odd degree $d=[L:K]>1$. Such an extension is separable because its inseparable degree is a power of $2$ dividing $d$.
