# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pick preservation of strongly infinitely divisible matrices for finitely supported measures and triangular inputs

## Original statement

    The authors ask whether Pick functions preserve strongly infinitely divisible matrices whenever the matrix function is defined. A real square matrix \(A\) is strongly infinitely divisible (SIDM) if it is entrywise nonnegative, is invertible, and for every integer \(m\ge 1\) there exists a real entrywise nonnegative matrix \(K\) of the same size with \(K^m=A\).
    
    Consider the restriction to upper-triangular SIDM matrices \(A\) with strictly positive diagonal and Pick functions given by finitely supported measures, of the form
    \[
    f(z)=a+bz+\sum_{i=1}^k w_i\frac{t_i z-1}{t_i+z},
    \]
    where \(a,b\in\mathbb R\), \(b\ge 0\), \(t_i>0\), \(w_i\ge 0\), and \(f(x)>0\) for every real \(x>0\). The eigenvalues of \(A\) are its diagonal entries, so the spectrum lies in \(\mathbb C\setminus(-\infty,0]\) and every \(A+t_iI\) is invertible. Remark 2.9 gives the matrix function
    \[
    f[A]=aI+bA+\sum_{i=1}^k w_i\bigl(t_iI-(1+t_i^2)(A+t_iI)^{-1}\bigr).
    \]
    For every finite choice of these parameters and every such \(A\), is \(f[A]\) strongly infinitely divisible? This restricted preservation assertion is the Lean target. A counterexample to it answers the broader question in the negative.

## Source or original work

    Charles R. Johnson, Samir Mondal, and Michael J. Tsatsomeros (2026). Powers, Roots, and Positivity. arXiv:2609.06298v1. Table 2, row 12 and its note, p. 22. See §1, p. 2, for the preservation question, §2.3, p. 7, for Pick functions and their calculus, and Definition 3.25, p. 17, for SIDM.

## Definitions and assumptions

    The formal target quantifies over all finite support sizes and matrix orders. The input \(A\) is real, upper triangular, has positive diagonal, and is SIDM. The weights satisfy \(w_i\ge 0\) at support points \(t_i>0\), the slope satisfies \(b\ge 0\), and \(f\) is strictly positive on \((0,\infty)\).
