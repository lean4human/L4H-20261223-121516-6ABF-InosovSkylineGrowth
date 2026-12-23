# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the minimum total height of a skyline increase by at least two?

## Original statement

    Place $n$ buildings at positions $1,\ldots,n$ with nonnegative integer heights $h_1,\ldots,h_n$. Buildings at $i<j$ see each other when every rooftop $(k,h_k)$ with $i<k<j$ lies on or below the segment joining $(i,h_i)$ and $(j,h_j)$. A skyline is valid if each building sees exactly as many other buildings, counting both sides together, as its own height. Let $a(n)$ be the minimum of $\sum_{i=1}^n h_i$ over valid skylines.
    
    Is $a(n+1)\ge a(n)+2$ for every $n\ge 1$?
    
    The printed conjecture gives no starting index. The table starts with $a(0)=a(1)=0$, so the question here begins at $n=1$.

## Source or original work

    Dmytro Inosov proposed the inequality. We follow Sudharsan Rajendiran in stating its positive range. Danila Sukharev proved the first ten cases. Malcolm McBratney reported further finite checks.

## Definitions and assumptions

    Buildings are equally spaced. Collinear rooftops permit visibility. A building never counts itself. The positions are fixed and all heights can be chosen anew at each size.
