# Lean formalization (partial)

This folder formalizes the finite linear algebra used in Lemma 1 of the paper, over the real numbers. It does not formalize Lemma 1 as a whole, the construction of the input matrix (Sections 3–8) or the analytic argument (Sections 9–14).

Build with Lean 4.36.0 and Mathlib v4.36.0 (`lake build H16P`). Every theorem below compiles with no `sorry`; `#print axioms` shows only `propext`, `Classical.choice` and `Quot.sound`.

| File | Theorem | Statement |
|---|---|---|
| `H16P/ZGram.lean` | `Z_gram`, `Z_gram'` | If $HH^t=H^tH=sI$, $L^tL=4I$ and $R^tR=4I$ (or $RR^t=4I$), the block matrix $Z$ of Lemma 1 satisfies $ZZ^t=(s+4)I$. |
| `H16P/Switch.lean` | `diag_eq_zero_of_sq_neg_one`, `prod_sq_neg_one`, `diag_prod_eq_zero`, `row_unique_mul` | A matrix with at most one nonzero entry per row and square $-I$ has zero diagonal; if $S_1^2=S_2^2=-I$ and $S_1S_2=-S_2S_1$ then $(S_1S_2)^2=-I$. |
| `H16P/SwitchGroup.lean` | `switch_group_fixed_point_free` | For two switches, $S_1$, $S_2$ and $S_1S_2$ all have zero diagonal, so no element other than $\pm I$ fixes a coordinate. |
| `H16P/Cells.lean` | `cell_entries_pm_one`, `cell_entries`, `half_CF_signed_perm` | For $a,b,\varepsilon\in\lbrace\pm1\rbrace$ and $C$ with rows $(a,b)$ and $\varepsilon(-b,a)$, $CF/2$ is a signed permutation and $FCF/2$ has entries $\pm1$. |
| `H16P/Conference.lean` | `F_gram`, `conference_gram` | If $CC^t=PI$ then $C\otimes F\otimes F$ has Gram $4PI$. |
| `H16P/Rows.lean` | `rows_sum_diff`, `stacked_gram` | Sum and difference of rows of equal weight with disjoint supports double the weight and are orthogonal. The stacked matrix version assumes $AA^t=BB^t=wI$ and $AB^t=BA^t=0$. |
| `H16P/Count.lean`, `H16P/CountGeneral.lean` | `order_count`, `order_count_general`, `order_count_four` | $2s_0(P-1)+2s_0(P+1)=4s_0P$, and $16P$ when $s_0=4$. |

The formalization was written by an AI agent (Claude Sonnet) on 31 December 2026 and checked by a local build.
