# Audit B: analytic and arithmetic parts of 189, 190, 191

30 December 2026 · Expedited referee read (about 20 minutes) · Read only, no computation, no web access

Scope: 189 §8, 190 §1 and §§3–4, 191 in full, and the imports from [Y], [F1], [F2] and Khale. The finite matrix construction (189 §§2–7, 190 §2) is taken as given; Audit A covers it.

## Verdict

1. FATAL: none found. Every exponent, logarithm and exception count I recomputed in 189 §8, 190 §§1, 3–4 and 191 came out as stated.
2. 189 §8 and 190 §§1, 3–4 are VERIFIED line by line against the local sources. 191 is correct as far as I can check, but its estimate (3) and the gap lemma are written as sketches; I verified the key local computations by hand, not a full written proof.
3. All cited statements match the local sources, Khale's Theorem 1.1 included (local PDF found). The gaps below are all gaps of exposition or citation, each with a short repair.

## FATAL

FATAL: none found.

## Findings by section

### 189 §8 (applying the prime estimates)

| Item | Label | Note |
|---|---|---|
| Eligibility of r (r ≡ 1 mod 8 with Q(2r)) from [F2, Thms 1–2] | VERIFIED | r ≡ 1 mod 8 means j ≥ 3 in F2's table, whose row gives Q(2P). Theorem 2 gives the count O((y/log y) f(y)), f with exponent 3/16. Note that this is a different eligibility rule from F2 §4 itself (which uses H(4r) from the original test, with loss exp(−√log log y)); 189's rule is the right one for the fill and is supported by the theorem statements. |
| Partial summation | VERIFIED | With E(y) ≪ y f(y)/log y, the reciprocal sum is ≪ ∫ f(y)/(y log y) dy; with t = log y this is ∫ (log t)^{3/16} t^{−1−3/16} dt < ∞. |
| Non-circularity | VERIFIED | Q(2r) is taken from F2's theorems, which are proved with ordinary real fillers and do not use the two-switch result. 189 uses it only at r ≤ X^{1/10}. |
| Size conditions | VERIFIED | u odd, 3H_R ≤ u ≤ 5H_R − 2, p = w − 2u − 1, L/u ≥ DΛ^4/5, (log u)^3 ≤ Λ^3, CB^3L^14 ≤ R^{14/100+o(1)} < r. 64 divides M since M = 128g^3. |
| u + 1 = n − p ≡ 1 − n mod 64 | VERIFIED | From Me ∣ 2n − 1 − p and 64 ∣ M. |
| Residue table mod 64 | VERIFIED | Row 1: valuation 1. Row 2: valuation 2, odd part 7 mod 8 exactly when n ≡ 5 mod 32 (two of eight classes). Row 3: n ≡ 9 mod 16 gives valuation 3 (4 classes), 33 mod 64 gives valuation 5, 49 mod 64 gives valuation 4 with odd part 1 mod 4. Counts 8, 6, 6 are right, and the table equals F2 §4's. |
| Bound (5) | VERIFIED | Six classes of density 1/32 each, on the range Λ^4000 to X^{1/10}: (6/32)(log Λ − log log Λ) − O(1). Hence exp(−S) ≪ f(X). |
| Use of [F1, §9.2, (10)] | VERIFIED | F1 states (10) for any subset T of the primes 1 mod 8 in either grid, uniformly for 2^j ≤ L^3, with S_T = Σ 1/(r−1). Applying it for fixed α before restricting m is valid. |
| Integer sample, large sieve | VERIFIED | Same argument as F2 §4 (level l^5, Markov, numerator O(X)). I did not open Farrell's [12, Thm 2.5]. |
| Bad cofactors O(X/(RΛ^4)) per scale, O(X/Λ^3) total | VERIFIED | F1 §9.1 gives the stronger O(NΛ^{−8}) on the extended grid. |
| Dyadic summation, cutoffs in ν | VERIFIED | Same as F1 §9.3. |
| Final step for ν ≥ 2 | VERIFIED | F2 Theorem 1 gives H(8P) for j ≥ 2; doubling gives 16P. |

### 190 §1 (the 3/16 limit)

VERIFIED. Modulo 128 above n ≡ 1 mod 8: valuation 3 gives 8 classes, valuation 4 gives 4 classes of which one has odd part 7 mod 8, valuation 5 gives 2 classes; 13 of 16. The conditional probability of valuation 2a is 2^{2−2a}, the sum over a ≥ 2 is 1/3, and (1/4)(1/3) = 1/12. At n ≡ 5 mod 8 one class in four is bad at every level. So the uniform exponent of this test is (1/4)(3/4) = 3/16.

### 190 §3 (enlarged cofactor test)

| Item | Label | Note |
|---|---|---|
| Dyadic classes | VERIFIED | From F1 Prop. 2 with h = H: deficient blocks ≪ NΦ^2Λ^10/H^2, hence NΦ^3Λ^10/H ≪ NΛ^{−171}. Endpoint loss O(H/Λ^3) = o(H/Φ). |
| Estimate (3) | VERIFIED | It is the large sieve at the points l/λ, spacing ≥ 1/(4W^2), and H ≥ 4W^2 holds. Sum of squared weights ≤ ΛT. |
| Choice of λ | VERIFIED | ε_λ T^2/4 per prime, ≫ W/log W primes, so ε_λ ≪ ΦΛ log W/W. Deficient n per block and class: ε_λ H + 2W. Total O(NΛ^{−6}). Threshold f_{λ,b} ≥ 1/(4λ) ≥ 1/(8W). |
| Estimate (4) | VERIFIED | Same Fourier argument as F1 §5.2; only the squared norm of A_s enters, so the restriction p ≡ b mod λ costs nothing. Numerics: Λ^6·Y/H^{3/2} ≤ Λ^30/√Y ≤ Λ^{−70}. |
| Union over (λ, b) | VERIFIED | W^2 pairs times threshold 64W^2: NΛ^{40−70}. |
| Cofactor lemma O(NΛ^{−5}) | VERIFIED | Sum of the three bounds. |

### 190 §4 (assembly and rate)

| Item | Label | Note |
|---|---|---|
| Parity: forbidden k has a ≥ 1 | VERIFIED | n and p odd. Odd part of k/λ is 7·5 ≡ 3 mod 8. |
| Condition (1) | VERIFIED | [Y, Lemma 4.1] gives b(r) ≤ 4r^2(1+log r), so the product is ≪ kλ(1+log λ)^2(1+log k) ≪ kΛ^11(log Λ)^2, against L ≥ DkΛ^16/5. |
| Reciprocal sum (1/4)(log Λ − log log Λ) − O(1) | VERIFIED | Full progression 1 mod 8, loss finite as in 189. |
| Rate 1/4 from F1 (10) | VERIFIED | Grid is inside F1's extended grid. |
| Bad pairs O(XΛ^{−4}) | VERIFIED | |
| Conference transfer for s = 1, 2, 4 | UNCHECKED | Finite; Audit A. |

### 191 gap lemma (§1)

VERIFIED by recomputation, but the written proof is a pointer to 190 §3. With W = L^{5/2}: only blocks and classes with f_R ≥ 1/2 are used, so T ≥ H_R/(2Φ) with no short-interval hypothesis; ε_λ ≪ ΦL^{−3/2} log L; the count is N_RΦ^2L^{−3/2} log L + N_RΦW/H_R + N_RW^4L^{11}/√Y_R = O(N_R L^{−3/2+o(1)}). H_R ≥ 4W^2 holds. Offset cost kL^{7/2}(log L)^2 = o(kL^4) = o(L_g). The pair count O(XL^{−3/2+o(1)}) is below the target X/(L log L) on the prime sample, which is why W = L^{5/2} is needed.

GAP (exposition), 191 §1: the lemma statement is ambiguous ("except for ... values of n with f_R(n) ≥ 1/2") and the proof is not self-contained. Repair: restate as "for all n in [N_R/2, 2N_R] with f_R(n) ≥ 1/2, outside a set of size O(N_RL^{−3/2+o(1)}), primes p, e, λ as in [190, (2)] exist with W = L^{5/2}", and include the three-term count above.

### 191 §2 (divisors and second moment)

| Item | Label | Note |
|---|---|---|
| μ = ((1/10) log L + O(1))/φ(C) | VERIFIED | Matches [Y, §11]. |
| Class P ≡ 1 + Ad mod 2Ad, main term | VERIFIED | Reduced class since A is even; φ(2Ad) = φ(2A)φ(d). |
| Bombieri–Vinogradov range | VERIFIED | Moduli ≤ 2L^3X^{1/5}, far below (AX)^{1/2}; distinct d give distinct moduli. Same use as F1 §§7.1, 9.2. |
| Divisor claim for a fixed subset | VERIFIED | Chebyshev on variance O(𝒳μ′). |

### 191 §3 (the weight)

| Item | Label | Note |
|---|---|---|
| β(y) ≫ L at primes y > D_s | VERIFIED | Inner sum is Σ_{d ≤ D_s} μ(d)^2/φ(d) ≥ log D_s = L/1000. β is the Selberg weight in Ramanujan-sum form, and β ≥ 0. |
| Estimate (3) | SKETCH | I checked the local means: a single occurrence has mean 0; two on one form give 1/(p−1); two on different forms with distinct roots give −1/(p−1)^2; mixed higher patterns are O(1/p^2); a slope prime gives a bounded factor. Discrepancy D_s^12 = X^{0.012} against T ≥ X^{7/10}. The product over p ≤ D_s is ≪ L^b·ΠG. I found no defect, but the text is not a full proof. |
| Estimate (4) | VERIFIED given (3) | Determinants are −dM(Arh+1) and dM(h−h′), as stated. Equal shifts cost KL^2/U. Cubic moments: b ≤ U gives U/b + 1 solutions; tail U^{−1/2}exp(O(√L)) = o(1) since U ≥ exp(L^{9/10}/100)/L^5. Nonprimitive forms carry no primes. Interval length K/M ≥ X^{7/10}. |
| Diagonal and near scales | VERIFIED | (4) with d = 1 and d = s, r; Σ 1/s over R ≤ S < R^300 is O(1). |
| Arbitrary subset: O(X(η + η^2)) | VERIFIED | (4) holds for every prime d ≤ X^{1/10}, so no scale restriction is needed. |

GAP (exposition), 191 §3, estimate (3): hypotheses and proof are compressed. Repair: make it a numbered lemma. State that each form is primitive, that the constant depends only on b and the number of slope primes, and give the table of local means above. State explicitly that β ≥ 0 and (log y)1_{y prime} ≪ β(y) for primes y > D_s.

### 191 §4 (separated scales)

| Item | Label | Note |
|---|---|---|
| Expansion (6), bound on b_q | VERIFIED | Z_p^2 = 1/(p−1) + (p−2)c_p/(p−1)^2 checks at both values of c_p. |
| §4.1, residues mod qM, G_* | VERIFIED | The class 2γd − 1 mod M handles r ≢ 1 mod M, which is needed in the second pass (C = 8). Siegel–Walfisz is used only modulo M. |
| §4.1, extension of [Y, Lemma 10.1] to modulus qM ≤ L^{B_1+1} | VERIFIED | Khale's region at heights between ∣ξ∣/2 and 3X^2 has width ≫ 1/(B_1 log L + L^{2/3}(log L)^{1/3}); the disks of radius 5ε fit. No exceptional zero enters, since ∣t∣ ≥ 10. Perron, Borel–Carathéodory and the vertical cost R^{1−ε} with ε log R ≫ L^{7/30}(log L)^{−1/3} are as in Young. |
| §4.1, Plancherel and discretisation | VERIFIED | Same as [Y, Lemma 10.2]: R^2(N_S/H_S)M^2L^2 = KM^2L^6, negligible against KR^2L^{−J}. Order of constants (B_1 first, then J) is consistent. |
| §4.2, estimate (7) | VERIFIED | Shift k → k + Mh, h ≤ R, changes u_r on a proportion O(MR^2/H_S + MR/K). Agreement fraction 1/(l,l′) + O(1/R) is right, including (l,l′) > R. Error L^C(R^{−1} + D_s^8/K). |
| §4.2, complete means | VERIFIED | c_a = μ(a) for a ∣ 2sr; coefficient bound with 1_{u>Q/2} + R^{−1}; equal u forced; local mean is p − 1 or −1, so the mean is c_u(r − t); Σ∣c_u(r−t)∣ ≪ R^2τ(u) + Ru. Result R^2L^{C_8}(Q^{−1/2} + R^{−1}) with C_8 independent of B_1. |
| Estimate (5) and assembly to (2) | VERIFIED | Cauchy–Schwarz with unweighted (4): KRL^{−5} per s; 2S choices and O(L^2) scale pairs give XL^{−3}. Summing over all k before restricting to odd k is valid by nonnegativity. |

### 191 §5 (two passes)

| Item | Label | Note |
|---|---|---|
| First pass, Q(2r) for r ≡ 1 mod M | VERIFIED | 2g ∣ M, so g ∣ (r−1)/2; [Y, Lemma 3.1(i)] gives a skew conference matrix of that order; a real Hadamard matrix is a witness of Q; [F2, Prop. 9] needs only r ≡ 1 mod 4. |
| Average of f_R ≥ 3/4, so some f_R ≥ 1/2 | VERIFIED | 1 − (μ/8)/(μ/2). |
| First-pass rate (log L)^{−1+o(1)} and summation | VERIFIED | |
| Fillers from one switch | VERIFIED | S^2 = −I forces a fixed-point-free pairing; after normalising, H commutes with I ⊗ J, each cell is a ± b J with a, b = ±1, and H is the realification of (1+i) times a Q-matrix of order 4m_0. Walsh factor 2^{ν−3} gives order (r−1)/2. |
| η ≪ (log L)^{o(1)} | VERIFIED | Partial summation over log log r ∈ [(9/10) log L, log L]. |
| Deletion argument | VERIFIED | (2) before deletion, O(𝒳(η + η^2)) for the deleted part, squared triangle inequality. This is the right way to keep the cancellation in §4. |
| Final counts | VERIFIED | 𝒳/μ with μ ≍ log L: O(x/(log x log log x)) primes and O(x/log log x) odd m. The gap-lemma pairs and the cutoffs in ν are smaller. |
| Non-circularity | VERIFIED | Pass 1 uses only skew conference fillers; pass 2 uses pass 1 at primes r ≤ X^{1/10}. |
| Transfers to 16P, 8P, 4P | UNCHECKED | Finite; 189 Lemma 1 and 190 §4, Audit A. |

Minor, 191 §5: say in one line that H((r−1)/2) is a witness of Q((r−1)/2) and that (r−1)/2 ≤ 4X; say that the o(1) in the first-pass bound is uniform for y in the grid.

## Imports

| Citation | Found locally | Stated as in the source |
|---|---|---|
| [Y] (2.2), Thm 2.1, §8 grid | yes | yes |
| [Y] Lemma 3.1(i) | yes | yes: g ∣ a, 1 ≤ a ≤ 4X gives a skew conference matrix of order a |
| [Y] Lemma 4.1 | yes | yes: b(r) ≤ 4r^2(1+log r), odd order |
| [Y] Lemma 9.1, 9.2 | yes | yes |
| [Y] Lemma 10.1, 10.2 | yes | yes: L^{A+12} ≤ ∣τ∣ ≤ X^2, modulus M ≤ L. 191 extends to modulus qM and says so. |
| [Y] §11 | yes | yes |
| [F1] (G), Prop. 2 | yes | yes: N h log^6 N, dyadic q ≤ N, 1 ≤ h ≤ N |
| [F1] §5.1, §5.2 (5), §9.1 | yes | yes |
| [F1] §9.2 (10) | yes | yes: any subset of primes 1 mod 8 in either grid, 2^j ≤ L^3 |
| [F2] Theorems 1–2 | yes | yes: j ≥ 3 row gives Q(2P); rate 3/16 |
| [F2] Lemma 7, Prop. 9, §4 table | yes | yes |
| Khale, Theorem 1.1 | yes, sources/Khale-2210.06457v1.pdf | yes: for q ≥ 3 and every character mod q (imprimitive included), no zero with σ ≥ 1 − 1/(10.5 log q + 61.5(log∣t∣)^{2/3}(log log∣t∣)^{1/3}), ∣t∣ ≥ 10 |
| Siegel–Walfisz, Bombieri–Vinogradov | classical; not local | used within range (modulus M for S–W; moduli ≤ 2L^3X^{1/5} for B–V) |

Not checked: the proofs inside F1 Prop. 2, F1 (10) beyond a read, F2 Theorems 1–2, Young's Theorem 2.1, Farrell's [12] sieve theorems, and all Lean claims. Y, F1 and F2 are recent Hexagon preprints, not refereed.

Minor citation points:
- 190 §4 cites "[F1, §9.2]" for the extended grid; it is defined in F1 §9.1.
- 191 links Khale by arXiv only. Young cites the journal version (Q. J. Math. 75 (2024), 299–332); cite both.
- 189 (5): name the source of the density 1/32 per class mod 64 (Siegel–Walfisz, as in F2 §4).

## Which theorem to lead with

Lead with the unconditional theorem (191), and state the rate 1/4 under (G) (190) as a second theorem. Fold 189's exponent 3/16 into a remark (190 §1 already explains it).

Reasons:
- 191 needs no hypothesis on zeros. (G) rests on a recent claimed proof of Dirichlet GRH for dyadic moduli; a lead theorem under (G) inherits that dependence.
- 191 uses fewer unrefereed analytic imports: no F1 Prop. 2, no F1 (10), no density theorem from F2. It uses only classical estimates, Khale, and Young's lemmas.
- I found no error in 191.

Cost and alternative: 191 has the most new analysis and the least expanded text, and a weaker rate. If only one proof can be brought to full detail before deposit, 189 §8 is the part I could verify completely today; leading with it would be the lower-risk choice at the price of the hypothesis. Both versions share the finite construction, so the main remaining risk sits in Audit A, not here.

## Fixes needed before deposit

1. 191 §3: turn (3) into a numbered lemma with stated hypotheses and the table of local means.
2. 191 §1: restate the gap lemma unambiguously and give the three-term count with W = L^{5/2}, including H_R ≥ 4W^2.
3. 191 §4.1: state the extension of [Y, Lemma 10.1] as a lemma (moduli qM ≤ L^{B_1+1}, every reduced class, L^{J+12} ≤ ∣ξ∣ ≤ X^2) and quote Khale's region with its conditions q ≥ 3, ∣t∣ ≥ 10.
4. 191 §5: add the two one-line remarks listed above.
5. 191 theorem statement: fix the sentence order ("put P − 1 = 2^ν m" before the quantifier) and say that "unconditional" means no zero hypothesis; the proof still relies on the preprints Y and F2 for finite results and on Young's lemmas.
6. 190 §4: correct the section number for the extended grid. 189 (5): add the citation.
7. Confirm the date line (the manuscripts say 31 December 2026 UTC).

AUDIT B COMPLETE
