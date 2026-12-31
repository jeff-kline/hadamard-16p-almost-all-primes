# AUDIT A — finite construction (189 §§2–7, 190 §2, finite imports)

Expedited referee pass, 30 December 2026. Read-only; nothing was computed, every check is by hand algebra against the manuscripts and the local source texts. Scope excludes 189 §8, 190 §§3–4 and 191 (audit B), except where they invoke a finite import.

## Verdict

The finite construction is sound for a provisional deposit: I found no fatal error and no mathematical gap in 189 §§2–7 or 190 §2.
Lemma 1 (order 16P, sign entries), both switch actions, the three incidence facts, both corrections, the matching, fold and fill, and the six-dimensional construction all check line by line, with (1) preserved on both axes throughout.
The result stands on Young's §§3–7 machinery and Farrell's Lemma 7 / Proposition 9, whose statements match the sources; I did not re-prove them.

## FATAL

FATAL: none found.

## Repairable gaps

None found. Two places are correct but argued more briefly than a reader can verify without the source open (see Fixes 1 and 2); I label them SKETCH in the manuscript and VERIFIED as mathematics.

## Minor issues

1. 189 §3.1 writes the second matrix as `[[U,V],[V,−U]]` and uses `UV^t = VU`. This is right, but V is not symmetric (`V^t = I⊗D_0 − J_p⊗D_1`); the matrix is Young's with `V' = V` because the D_i are symmetric. One clause would stop a reader from assuming symmetry.
2. Lemma 1 uses only `CC^t = PI` and zero diagonal of the Paley conference matrix. For the target class P ≡ 3 (mod 4) it is the skew one; say that the type is immaterial.
3. Symbol collisions: `a` (x² here, p+1 in [Y]); `s` (order, position); `t` (transpose, k/2); `h` (arrays in §5, the exceptional vector in §6, vertex count in the graph lemma); `F` (Walsh matrix, graphs F_*, F_0); `Z` (Lemma 1 matrix, omission indicator); `C`, `D`, `M`, `U`, `N` likewise. None causes an error; several cost me time.
4. The finite theorem should say in its statement that the column switches induce σ and τ on labels and that τ fixes E. The fill in §7 depends on exactly that stabilizer structure.
5. 190 §2: same-tag edges no longer preserve the bit (K_1, K_2 move h between halves). 189 §3.2(2)'s proof used bit preservation; 190 replaces that proof correctly, and I checked that 189 §§5–6 use only *source* bits. Say so in one sentence.
6. Header date reads 31 December 2026 UTC; confirm at deposit.

## Findings by section

### 189 §2, Lemma 1 — VERIFIED

- Transform step (rechecked independently of the critic). A cell intertwining ±J on both sides is `aI+bJ` or `a·diag(1,−1)+b·swap`; `FCF/2` is a sign matrix in both cases. Conjugation by F/√2 sends the eight 2×2 signed permutations to signed permutations (I→I, J→−J, swap↔diag(1,−1)), so the transformed second switch is a signed permutation with square −I that still intertwines. Each second pair takes one coordinate from each of two distinct first pairs, so the product of the two normalized transforms is (order-4 Hadamard)/2 on each orbit. Hence `L_*HR_*/4` is a sign matrix.
- Z. Diagonal Gram blocks `sI+4I`; cross block `HR_* − L_*^tL_*HR_*/4 = 0`; lower block `4I + R_*^tH^tHR_*/4 = (s+4)I`. Order 2s, weight s+4 = 4P.
- **Final label-filling step.** Side 1 labels = columns of H in column orbits, side 2 labels = rows of H in row orbits; P−1 points per side, four labels each. Top rows of Z see all of side 1 and one point of side 2 (full 4×4 block of `L_*^t`); bottom rows see one point of side 1 and all of side 2. Each conference summand `C⊗F⊗F` has order 4(P+1), weight 4P, on one side plus e, f. Label count 8(P−1)+8 = 8P; each label lies on exactly two columns (ordinary: Z and its side's conference; extra: the two conferences). The pairing is complementary in all three cases: (conference rows omitting x on side i) with (Z rows seeing x and all of the other side); (omit e, side 1) with (omit f, side 2), and the reverse. Paired rows lie in different direct summands, so supports are disjoint; all rows are mutually orthogonal with common weight 4P, so sums and differences are orthogonal with weight 8P and entries 0, ±1, one hit per label. F on each two-column label gives entries ±1 and Gram 16P·I.
- **Order:** rows and columns both `2s + 8(P+1) = 8(P−1)+8(P+1) = 16P`. **Entries are signs.** Confirmed.

### 189 §3.1, the two actions — VERIFIED

- First matrix: P skew, so `W = [[P,I],[I,P]]`. `J_0 = I⊗I⊗J` anticommutes with both summands of P (final factor W_2). With `S_1 = diag(J_0,−J_0)`, `T_1 = −S_1`: `S_1W = WT_1` by direct multiplication. `S_2 = T_2 = J⊗X` (X = half swap) on a copy pair: `XW = WX`, squares −I, `S_1S_2 = −S_2S_1`, `T_1T_2 = −T_2T_1`. Label actions: tag flip σ; side swap τ with E fixed (aligned positions).
- Second matrix: `D_0 = diag(P_x,P_x)`, `D_1 = [[P_y,P_z],[P_z,−P_y]]` are symmetric, commute, `D_0²+D_1² = kI`; `VV^t = kI` since `J_p+J_p^t = 0`; `UV^t = VU` since `J_pC_p = −C_pJ_p`. `S_1 = diag(J_0,−J_0)`, `J_0 = J_p⊗I`, `T_1 = −S_1`; `S_2 = J⊗I`, `T_2 = −S_2`: all of (1) by block multiplication. Label actions σ (offset is tag-independent) and τ (identical channel labels on the two sides).
- Correction copies: four relabelled copies with left multiplication by i, j on (1,i,j,ij). These are signed permutations with squares −I, anticommuting, and the copy-to-copy relabellings compose correctly (checked all eight arrows).
- Parities: `a ≡ c ≡ t (mod 2)` in both cases of k mod 4; d odd; `d ≪ L³`; `2b_* ≤ j`; p ≡ 1 (mod 4).

### 189 §3.2, incidence facts — VERIFIED

1. Counts `da`, `dc`: each channel edge fixes the source position uniquely.
2. Equal positions force equal bits (intervals of length b_* inside 2b_* ≤ j) and `z'_x − z_x ≡ z''_y − z_y (mod b_*)`. Reversing both edges is an involution on configurations; fixed points are pairs of diagonal hits; diagonal counts are `x²`, `y²` mod 2 by symmetry and odd order. Parity `x²y²b_z ≡ t`.
3. Same-bit tables coincide after absorbing the bit offset and are individually symmetric; cross-bit tables transpose; tag reversal preserves support.

### 189 §4, correction tools — VERIFIED as logic; statements match [Y]; SKETCH in presentation

- Rectangle, third difference, Lemma 5.1(ii): as in [Y].
- Two-array extension of [Y, §6.5]: the source argument uses only zero marker totals, zero point degrees and even pair degrees after summing over markers, and a common mixed table. Joint moves cancel `C(h)` and `C(h')` together exactly when `C(h) = C(h')^t`; parts 2 and 3 then act on each side separately. Sign reversal via [Y, §5.1]. Correct, but this is where the manuscript goes beyond the literal source statement (Fix 1).
- Graph lemma: both assertions checked. Cone decomposition: triangle count `|E| − deg(o)` is even. Second assertion: mates have equal degree parity in the orbit selection; added mate edges number ≡ selected cross-tag edges; total parity = number of tag-00 edges of D_*, even by hypothesis. Removal by `(1−σ)`(rectangles) leaves the `1+σ` image and point degrees fixed.

### 189 §5, ordinary correction — VERIFIED

- `C(f) = 2dZ − R_0 − R_1 = M_0 + M_0^t`; M_0 has zero margins (row: `dk − d(a+c)`; column: `dk − dk`) and is σ-invariant.
- N_0 row sums `d(t−a)`, `d(t−c)`: opposite, even. `N = N_0 + (1−σ)U_0` has zero margins, `(1+σ)N = M_0`, `(1+σ)F_0 = C(f)`.
- h_0: point degrees `2d(t−a)`, `2d(t−c)`; mate degrees even; tag-zero pair count `2dℓ(C(t,2) − C(a,2))`.
- h_1: `F_0 − C(h_0)` is σ-anti-invariant with zero column sums, so `C(h_1) = F_0`. Identity `C(l,2) − C(k−l,2) = (k−1)(l−t)` and tag-zero degree sum `−dℓ(t−a)` (even) keep the tag-zero pair count even. Graph lemma hypotheses hold.
- Separation: `C(h) = N`, `C(h') = N^t`, so `C(h) = C(h')^t`. All §4 conditions hold for both arrays.
- Four translates contribute `−(1+σ)(h+h') = −f` in both slots. **Both switches survive**: corrections enter only as quaternion four-copy blocks.
- Cost `O(k³·dL²) = O(dL⁵)`.

### 189 §6, exceptional correction — VERIFIED

- `|Ω| = 2v`; oriented sets have size v; τ acts as −ρ; ρ and σ commute; a representative contributes `𝒩 = (1+σ)(1−ρ)` times its vector.
- Projection check: ordinary contributions to mass, point and pair tests are affine in the membership of o and vanish against arrays with zero marker totals and zero point degrees. This holds for the initial arrays and for the representative aggregate (−h, −h'), without assuming representative balance.
- §6.1: the selection takes exactly one row per unsigned orbit in both matrix types. I recomputed all 24 table entries; all agree. Column sums: `d(c−1−t)` and its negative on A_0, opposite on A'_0, zero on E. Mate degrees: `dt − I` on A_0, `−dt + I'` on A'_0 (even by §3.2(2), d odd), 0 on E. Tag-zero pair count cancels (`ℓ−t+1 = j+t`; `j−1+a = v−j−c`). The move to h_1 preserves (3), mate degrees and the tag-zero count.
- **§6.2 pair graph:** all four cases recomputed.
  - E–E: `2|∩| + L − 2(L−k+1)`, even.
  - A_0–E: parities `T_zx` and `k − 2 + T_xz` cancel; second matrix `2dj − dk`.
  - A_0–A'_0: first matrices give d (odd); second gives `dk + d − R_0(y,x) − R_1(x,y) ≡ d` by `R_1 = R_0^t`; total even.
  - Within A_0: only the bit-one sparse graph survives; its tag-zero edge count is `dj(C(a,2)+C(c,2)) ≡ dj(t−ac) ≡ 0`.
  - Hence `D_* = D_A + τD_A`, with D_A even-degree, σ-invariant, no mate edges.
- **§6.3 removal:** the E-cycle `x, x̄, z̄, z` is σ-invariant, so F_* still maps to D_A with mate edges only at `z z̄`. `(1+ρ)w_F` preserves (3) (ρ² = 1), mass and point degrees, and changes the graph by `(1+τ)F_*`. The new graph has `(1+σ)`-image `D_* + D_A + τD_A = 0`, no mate edge (τ fixes E), even tag-zero count (τ preserves tags; h_1's count is even by §6.1), even degrees. Second graph-lemma application removes it.
- Realization: Lemma 5.1(ii) on Ω (`2v ≥ v+3`), A_* adjoined, [Y, §7.2] units in four translates; total class `ζ + 𝒩h_c − 𝒩(h+h_c) = 0` in the quotient. Counts are nonnegative because only copies are added.

### 189 §7, width, matching, filling — VERIFIED

- Width `4d + 8b_Ys_0 + 16Bt_0 = 4d'`, d' odd, `d' ≪ B²L¹⁴`. Padding by four-translate groups of the (7.2) cycle (width B, n odd) reaches 4r.
- Matching: well defined and equivariant in both cases (self-complementary orbit: pair r with gr, using commutativity and exponent two; otherwise transport a stabilizer-equivariant bijection). Free action on rows is what makes it work.
- Fold: row switches map matched pairs to matched pairs, including a pair to itself (block ±J); conjugation by F/√2 keeps signed permutations, squares and anticommutation. Weight 2n, one hit per label.
- Fill: [F2, Lemma 7] gives H_0 of order 4r in rotation cells, so it commutes with `I⊗J`. Free label orbits: transported bases give ±I blocks (checked all eight). Shared labels: `T_2 = J_r` on z, `−J_r` on σz, `T_1 = ±I` between them; both commute with identical fillers. (1) holds for the final H(8nr).

### 190 §2, six-dimensional construction — VERIFIED

- `K_2` symmetric; `A² = J+I`, `B_0² = J−3I`, `AB_0 = B_0A = −B_0`; `K_2² = 4I`; `K_1K_2 = −K_2K_1`; supports of I_6, K_1, K_2 partition the square.
- `D_0, D_1` symmetric, commuting, entries 0, ±1, `D_0²+D_1² = λ·(k/λ)I = kI`; row weights a_0, c_0 even with sum k; `d = 3b_αb_βb_xb_yb_z` odd; `d ≤ jb_*²/2`.
- Arithmetic: the odd part of k/λ is 3 (mod 8), so `k/λ = x²+y²+4z²` with x, y even.
- Three incidence facts: distinctness and counts from injectivity of the offset in `(h, s_α, s_β, [·])` under (1); mate hits force diagonal hits in both small factors and a common large destination, count `b_xb_yb_z(x²+y²+4z²)` per eligible source, even = t mod 2; translation of h by three preserves support (K_2 ↦ −K_2) and shifts both offsets equally on same-bit edges, giving `R_1 = R_0^t`.
- 189 §§5–7 use only: the three facts, D_i symmetric and commuting, `a ≡ c ≡ t (mod 2)`, d odd, `d ≪ L³`. All hold. Both switches are unchanged.
- Condition (1) itself is discharged in 190 §4; the arithmetic there looks right on a quick read, but it belongs to audit B.

### Not checked

- 190 §4 transfers to 8P and 4P, and 191 beyond the two filler passages: UNCHECKED (out of scope).

## Imports

Every finite import, with what I compared.

| Import | Used in | Status |
|---|---|---|
| [Y, Thm 2.1] hypotheses and parameters (2.2) | 189 §3 | Statement matches (189 writes q for Young's Q) |
| [Y, Lemma 3.1] skew conference C, skew T, symmetric H_ℓ | first matrix; 191 §5 at order (r−1)/2 | Statement matches; proof UNCHECKED |
| [Y, §4.1–4.2] labels, first matrix | 189 §3.1, §5, §6 | Matches |
| [Y, Lemma 4.1] symmetric weighing matrix, weight r², odd order ≤ 4r²(1+log r) | 189 §3.1, 190 §2, §4 | Matches; proof UNCHECKED |
| [Y, §4.4] C_p, J_p, channel labels, distinctness | 189 §3.1–3.2 | Matches |
| [Y, §4.5] properties (1)–(3), (4.3) | 189 §5 | Matches |
| [Y, Lemma 5.1(i),(ii)] | 189 §4, §6.3 | Matches; proof UNCHECKED |
| [Y, §5.1] both signs with positive copies | 189 §4 | Matches |
| [Y, §6.2–6.5] copy (6.3), width 2b, b = 8B·lcm(ℓ,j), moves 1–3 | 189 §4–5 | Matches; internal proofs UNCHECKED |
| [Y, §7.1] half counts, even pair counts, orientation | 189 §6 | Matches |
| [Y, §7.2] cycle (7.2), units of width 4B | 189 §4, §6.3, §7 | Matches; proof UNCHECKED |
| [F2, §2] three squares in slots (x,y,0,z) | 189 §3.1 | Matches F2's D_0, D_1 |
| **[F2, Lemma 7]** Q(v) ⇔ Cells(v), Q(v) ⇒ T(2v) ⇒ H(2v) | 189 §7 fill; 191 §5 | **Stated as in the source.** 189's parenthetical reproduces its proof |
| **[F2, Prop 9]** P ≡ 1 (mod 4) prime, Q((P−1)/2) ⇒ Q(2P) | 191 §5, both passes | **Stated as in the source.** First pass: r ≡ 1 (mod M) gives g ∣ (r−1)/2 and r ≡ 1 (mod 4). Second pass: (r−1)/2 = 4m_0·2^{ν−3} needs ν ≥ 3, which r ≡ 1 (mod 8) gives |
| [F2, Thms 1–2] table rows | 189 §1, §8 | Rows quoted correctly (j ≥ 2: H(8P); j ≥ 3: Q(2P); j = 1: Q(16P), H(32P)); proofs are audit B's |
| [F1] | 189 §8 only | No finite import in §§2–7. F1 §8 (8) is the antecedent of Lemma 1's last step; 189 does not rely on it |
| [K] DOI 10.5281/zenodo.24597897 | antecedent credit | UNCHECKED (no web access) |

Inference, not verified: the three sources are unrefereed preprints. F2 states its Theorem 5 (one switch) is formal in Lean; nothing comparable covers the two-switch argument here.

## Fixes needed before deposit

None is a mathematical correction. In order of value:

1. Promote the two-array extension of [Y, §6.5] (189 §4, second bullet and the paragraph after it) to a numbered lemma with its hypotheses listed. It is the one place the argument exceeds the cited statement.
2. Add to the finite theorem statement that T_1, T_2 induce σ, τ on labels and that τ fixes E pointwise.
3. 189 §3.1: note V is not symmetric and the matrix is Young's with V' = V.
4. 190 §2: note that bit preservation of same-tag edges is dropped and that 189 §§5–6 need only source bits.
5. Lemma 1: note the conference type is immaterial.
6. Resolve the symbol collisions listed above, at least `a`, `h`, `t`, `Z`.
7. Confirm the header date and that the [K] DOI resolves.

AUDIT A COMPLETE
