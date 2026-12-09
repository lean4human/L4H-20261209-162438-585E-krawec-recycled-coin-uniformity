# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Krawec’s uniformity conjecture for the recycled-coin quantum walk on a cycle

## Original statement

    For each $d\ge 2$, define
    $$E_d=\begin{cases}
    \{0,1,2,4,5,6\}, & 12\mid d,\\
    \{0,2,4,6\}, & 12\nmid d.
    \end{cases}$$
    Decide whether the following equality holds for every such $d$, every real $\phi\in[0,8)\setminus E_d$, every normalized initial two-coin state $\alpha$ at position $0$, and every vertex $n$.
    
    $$\lim_{T\to\infty}\frac{1}{T}\sum_{t=1}^{T}p_{\phi,\alpha}(n,t)=\frac{1}{d}$$

## Source or original work

    Walter O. Krawec, “History dependent quantum walk on the cycle with an unbalanced coin,” arXiv:1411.6298v1 (23 November 2014). Published in Physica A 428 (2015), DOI 10.1016/j.physa.2015.02.061. §IV, p. 18, paragraph ending “we leave the proof as an open problem.” §III.B, p. 12, paragraph beginning “Our next observation, and perhaps most interesting,” gives the two exceptional sets, the initial-state quantifier and the numerical test range.

## Definitions and assumptions

    Let the cycle have integer size $d\ge 2$, with vertices $n\in\mathbb Z/d\mathbb Z$. Each of the two coins has ordered basis $(\downarrow,\uparrow)$. Start at position $0$ with an arbitrary two-coin state $\alpha$, where $\sum_{i,j\in\{\downarrow,\uparrow\}}|\alpha_{ij}|^2=1$. The memory parameter is real and satisfies $0\le\phi<8$.
    
    One step $U_\phi$ first applies $C(\pi/4)$ to the second coin if the first coin is $\downarrow$, and $C(\pi(1+\phi)/4)$ if it is $\uparrow$. The coin matrix is
    $$C(\theta)=\begin{pmatrix}\cos\theta & \sin\theta\\\sin\theta & -\cos\theta\end{pmatrix}$$
    
    Next, the second coin shifts the position by $-1$ for $\downarrow$ and by $+1$ for $\uparrow$, modulo $d$. Finally, the two coins are swapped. The rules extend linearly to all states. Write $p_{\phi,\alpha}(n,t)$ for the probability of measuring position $n$ after $t$ steps, obtained by summing the squared moduli of the four coin amplitudes at $n$.
