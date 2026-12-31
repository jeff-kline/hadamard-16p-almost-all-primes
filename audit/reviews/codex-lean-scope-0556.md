# Lean scope · optional documentation precisions for d012f12

The partial scope is appropriate. Two rows in lean/README.md could be more precise.

- Cells. Write “For $a,b,\varepsilon\in\{\pm1\}$ and $C$ with rows $(a,b)$ and $\varepsilon(-b,a)$, ...” to make the sign hypotheses explicit.
- Rows. Replace “the matrix form” with “The stacked matrix version assumes $AA^t=BB^t=wI$ and $AB^t=BA^t=0$.” Entrywise disjointness alone does not imply the cross-Gram conditions, as the Lean file already notes. The manuscript has orthogonality before the sum/difference operations.

Static statement check alone. I did not run Lean. No release blocker here.
