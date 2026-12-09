# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Angelinos–Chakraborty–Dymarsky conjecture on the averaged B-form code enumerator

## Original statement

    Let $p$ be a prime, $c$ a nonnegative integer, and $t\colon\mathbb{F}_p\to\mathbb{C}$ an even function, so $t_{-a}=t_a$ for every $a\in\mathbb{F}_p$, where $t_a=t(a)$.
    
    For each $c\times c$ matrix $B$ over $\mathbb{F}_p$ satisfying $B^{\mathsf T}=-B$ and $B_{ii}=0$ for every $i$, form the code $C(B)=\{(r,B^{\mathsf T}r):r\in\mathbb{F}_p^c\}$ over $\mathbb{F}_p\times\mathbb{F}_p$, pairing the two entries at each coordinate. The full enumerator evaluated at $x_{ab}=t_a t_b$ is
    $$
    P_{C(B)}(\{t_a t_b\})
    =\sum_{r\in\mathbb{F}_p^c}\prod_{i=1}^c t_{r_i}\,t_{(B^{\mathsf T}r)_i}.
    $$
    
    Show that the uniform average over the $p^{c(c-1)/2}$ such matrices is given by
    $$
    \frac{1}{p^{c(c-1)/2}}\sum_B P_{C(B)}(\{t_a t_b\})
    =t_0^{2c}
    +\frac{
    \displaystyle\sum_{k=0}^{p-1}\left(\sum_{a=0}^{p-1}\sum_{b=0}^{p-1}
    \cos\!\left(\frac{2\pi kab}{p}\right)t_a t_b\right)^{c}
    -p\,t_0^c\left(\displaystyle\sum_{a=0}^{p-1} t_a\right)^{c}
    }{p^c}.
    $$
    The integers $0,\ldots,p-1$ are the representatives of $\mathbb{F}_p$ used for $k,a,b$ in the cosine. At $c=0$ the product over coordinates is the empty product.

## Source or original work

    Nikolaos Angelinos, Debarghya Chakraborty and Anatoly Dymarsky, Optimal Narain CFTs from Codes, arXiv:2206.14825v1 (29 June 2022). Section 5, printed p. 19 (PDF p. 20), Eq. (5.5) and the paragraph starting “We conjecture the form of corresponding averaged enumerator polynomial”. The specialization is Eq. (5.4).

## Definitions and assumptions

    Let $p$ be a prime, $c$ a nonnegative integer, and $t\colon\mathbb{F}_p\to\mathbb{C}$ an even function, so $t_{-a}=t_a$ for every $a\in\mathbb{F}_p$, where $t_a=t(a)$.
