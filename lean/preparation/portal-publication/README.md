# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s recurrence and D-finiteness conjecture for OEIS A386829

## Original statement

    For each natural number $n$, define
    
    $$a(n)=\sum_{k=0}^{n}3^k2^{n-k}\binom{2n+1}{k}\binom{2n-k}{n-k}.$$
    
    Prove both assertions in Richard J. Mathar’s conjecture. For every natural number $n\ge 2$, the sequence satisfies
    
    $$2n\,a(n)+(20-31n)a(n-1)+90(1-2n)a(n-2)=0.$$
    
    The ordinary formal generating series $A(z)=\sum_{n\ge 0}a(n)z^n\in\mathbb Q[[z]]$ is D-finite. That is, there exist a natural number $r$ and polynomials $p_0,\ldots,p_r\in\mathbb Q[z]$, at least one of which is nonzero, such that
    
    $$\sum_{j=0}^{r}p_j(z)A^{(j)}(z)=0.$$

## Source or original work

    Seiichi Manyama entered the sequence on August 5, 2025. Richard J. Mathar added the FORMULA conjecture on November 2, 2026. It appears in the approved OEIS revision 12. Revision 14, approved December 4, 2026, links Mathar’s subsequent derivation of the recurrence.

## Definitions and assumptions

    The sequence starts at $n=0$. The sum includes $k=0$ and $k=n$. Sequence indices, binomial arguments, and the exponents in the sum are natural numbers. The summands and recurrence are evaluated in the integers. The coefficients of the formal series are cast into the rationals. The recurrence applies from $n=2$, the first index for which all three terms are defined. The superscript $(j)$ denotes the $j$-fold formal derivative, with $A^{(0)}=A$. The polynomials are embedded into the formal series ring.
