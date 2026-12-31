Verdict: PASS after one narrowing. Every sentence SUPPORTED except the second sentence of the paper's "Formal verification" section, which OVERSTATED and was replaced by the wording proposed below, together with the two optional precisions for README.md and ADMISSION.md. (Coordinator's summary line, added 31 December 2026. The report below is as Codex returned it, as RELEASE-16P-CODEX-0605-LEANPROSE.md.)

# Lean prose check for v1.0.0 · 31 December 2026 UTC

Checked against candidate 9230ed8, the eight source modules imported in lean/H16P.lean, the pinned toolchain and Mathlib dependency, and the review record. This is a static check of the correspondence between the statements and the prose. I saw all eight local compiled module files. I did not rerun Lean or the axiom queries. Build and provenance statements below are attributed to the coordinator's record. No project source in H16P uses sorry, admit, an added axiom or native_decide.

## paper/main.tex

- Formal verification, first sentence. SUPPORTED. The Lean 4 project imports Mathlib and covers only selected parts.
- Second sentence. OVERSTATES if read as the formal statement for arbitrary orthogonal rows. The single-row result requires disjoint support and equal squared norms. The matrix result assumes the two row Grams and both zero cross Grams. The cell identities assume the indicated cell form. Replace this sentence with the following.

It checks selected steps in Lemma 1: the Gram identity for $Z$, the zero diagonals of $S_1$, $S_2$ and $S_1S_2$ behind the free Klein four action, the transforms of two-by-two cells of the prescribed form, the Gram matrix of a conference matrix tensored with $F\otimes F$, the sum and difference of equal-weight rows with disjoint supports, and the order count.

- Third sentence. SUPPORTED. No theorem assembles the lift, supplies the input or proves the analytic argument.
- Role of AI, sentences 1 and 2. SUPPORTED as provenance and review descriptions by the review record, not propositions in Lean. Sentence 3. SUPPORTED for the compiled formal proofs alone. Sentence 4. SUPPORTED by the repository's source files, review table and dispositions.
- Release history, Lean clause. SUPPORTED. The formalization was added after v0.9.0 and is explicitly partial.

## README.md

- Lean formalization, first sentence. SUPPORTED in context of the immediately following table. The package is Lean 4 with Mathlib. For maximum precision write “formalizes selected finite steps of Lemma 1”. The no-sorry claim agrees with the source and reported build.
- Second and third sentences. SUPPORTED. The numbered results in the statement environments of paper/body.tex are listed. The definition of partial is accurate.
- Theorems 1 and 2, both “no”. SUPPORTED. No corresponding Lean statements.
- Lemma 1, “partial”. SUPPORTED. See the module checks below. No labelling, pairing or end-to-end existence theorem is formalized.
- Section 2 corollary. SUPPORTED only for the natural-number order count, as the row specifies.
- Lemmas 2, 2.1, Graph lemma, Lemma 3 and its corollary, Lemmas 4 and 5. SUPPORTED for each “no”.
- Closing paragraph. First sentence SUPPORTED as the coordinator's description of the allotted time, which the source cannot establish. Second and third sentences SUPPORTED by the scope of the eight modules. There is no formalization of the two-switch adaptation or analytic estimates.

## lean/README.md

- Opening, first and second sentences. SUPPORTED in the stated partial sense. The matrix arguments are over the reals and the order counts over the naturals. The exclusions agree with the project.
- Build paragraph. SUPPORTED by lean-toolchain, lakefile.toml, lake-manifest.json and the recorded build. Interpret “only” as an upper bound on the set of axioms. The axiom output is a build observation by the coordinator.
- ZGram. SUPPORTED. Z_gram takes the two H identities and the left Grams of L and R. Z_gram' uses the right Gram of R. The displayed Z and factor s+4 agree.
- Switch. SUPPORTED. diag_eq_zero_of_sq_neg_one uses row uniqueness and square minus identity. prod_sq_neg_one uses anticommutation and the two squares. diag_prod_eq_zero and row_unique_mul provide the product step.
- SwitchGroup. SUPPORTED. switch_group_fixed_point_free proves exactly the three zero diagonals. The final coordinate assertion is their immediate interpretation for signed switches in the generated group. The orbit decomposition is not itself formalized.
- Cells. SUPPORTED. With a, b and ε signs, cell_entries_pm_one gives the sign conclusion for FCF/2, cell_entries weakens it and half_CF_signed_perm supplies an actual permutation and signs for CF/2.
- Conference. SUPPORTED. F_gram and conference_gram prove the claimed Kronecker Gram from the assumed Gram of C. They do not construct C.
- Rows. Both sentences SUPPORTED. rows_sum_diff and stacked_gram have precisely the hypotheses indicated above.
- Count and CountGeneral. SUPPORTED for the paper's positive P. order_count, order_count_general and order_count_four assume P at least one. The general identity is for all natural block sizes.
- Last sentence. SUPPORTED as the recorded authoring and build history. Model identity is provenance, not a theorem statement.

## VERIFICATION.md and ADMISSION.md

- VERIFICATION, Lean bullet, both sentences. SUPPORTED by the version pins, source inspection and coordinator's reported successful build and axiom check. The source alone cannot attest the command date or printed output.
- ADMISSION, A1 Lean sentence. SUPPORTED in the partial scope above. “Selected finite steps of Lemma 1 build with no `sorry`” is the most precise wording.

No change to a mathematical statement is needed. The single requested prose narrowing is in the second sentence of Formal verification.
