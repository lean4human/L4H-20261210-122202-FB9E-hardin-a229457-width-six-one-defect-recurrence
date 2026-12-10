# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s recurrence for width-six three-colour strips with one defect (OEIS A229457)

## Original statement

    For each positive integer $n$, let $a(n)$ count the $n\times 6$ arrays with entries in $\{0,1,2\}$ that have exactly one defect and introduce colours in row-major order. A defect is an unordered pair of horizontally or vertically adjacent cells with equal entries. In the scan from left to right within each row, starting at the top row, a colour may occur only after every smaller colour has occurred.
    
    Does the following recurrence hold for every integer $n\geq 16$?
    
    $$
    \begin{aligned}
    a(n)={}&60a(n-1)-1482a(n-2)+20016a(n-3)-167163a(n-4)\\
     &+924894a(n-5)-3537110a(n-6)+9593166a(n-7)-18693789a(n-8)\\
     &+26218062a(n-9)-26188161a(n-10)+18139608a(n-11)-8262712a(n-12)\\
     &+2220864a(n-13)-266256a(n-14).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A229457 (entry dated 24 September 2013), NAME, OFFSET, and the sole FORMULA line beginning “Empirical: a(n) =” and ending “for n>15”.

## Definitions and assumptions

    The grid has free boundaries. Horizontal and vertical neighbours differ by one in their column or row coordinate, respectively, and agree in the other coordinate. Colours need only obey the stated order when they occur. The recurrence is an equality in $\mathbb{Z}$.
