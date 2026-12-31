# Source map for frozen H16P · 31 December 2026, 05:08 UTC

I checked the local PDF page numbers (one-based) and the versions below. Statements are restated in the notation of H16P. Results cited as models for extensions must be distinguished from the extensions themselves.

## Young, 2612.10047v1

* §2.1 pp. 2–3. At sufficiently large ambient X a common dyadic B ≥ 8 works for all packet lengths through 4X, with log B = O(11^{log* X}) and the resulting M = (log log X)^{o(1)}. Use ambient 2X in H16P §9. Packet row **and** column color conditions match.
* Theorem 2.1 p. 3. For L = De, e positive odd, w = QL ≤ 4X, g | Q positive, u odd sufficiently large, p = w−2u−1 prime, min(u,L−u) ≥ 8gG², L ≥ 100(u+1), L ≥ u log³u, Young gives R(2n,4d′) with d′ odd ≪ B²L¹⁴. The strengthened switches require reconstructing the proof.
* Lemma 3.1 p. 3, proof through p. 5. If g | a and 1 ≤ a ≤ 4X there is a skew conference at a. Under the L, u and minimum conditions with L ≤ 4X there are anticommuting skew T of weight (L−u−1)/2 and symmetric Hadamard Hℓ of order ℓ = L/2. Applies also to a = (r−1)/2 for r ≡ 1 mod M.
* §§4.1–4.2 p. 5 give the shared-label layout and first matrix. Lemma 4.1 pp. 5–6 gives a symmetric weighing matrix of weight r² and odd order ≤ 4r²(1+log r) for integer r ≥ 1. Zero is handled locally by [0]. §4.4 pp. 6–7 gives symmetric Paley C and skew signed J anticommuting at p ≡ 1 mod 4, the second matrix and its offsets. §4.5 p. 7 gives the initial zero marker totals, zero point degrees, even pair degrees and transposed mixed tables.
* Lemma 5.1 pp. 7–8, parts (1),(2). On k-sets of at least k+3 points, k≥3, vanishing point degrees give O(k²‖h‖₁) rectangles. With even pair degrees one gets O(k³‖h‖₁) doubled rectangles and third differences. §5.1 p. 8 gives both signs with actual copies.
* §§6.1–6.5 pp. 9–11. Equation (6.3) p. 9 has order 4nb and width 2b, b = 8B lcm(ℓ,j). Independence across groups is explicit in §6.3 p. 10. The moves in §6.4 and count in §6.5 give the O(k³N) assertion for the hypotheses restated in H16P §4. §7.2 p. 12, (7.2) gives the balanced width-B cycle and four-copy units, costing at most 13 units per third difference and 16 per doubled rectangle in the quotient.
* §8 p. 13 sets the original scales. Lemma 9.1 p. 14 bounds the summed replacement error squared by O_A(NL^{-A}) on that grid. Lemma 9.2 pp. 14–15 gives ∑_{K≤k≤2K}|g_R(dk)|² ≪ K for d=1 or prime ≤X^{1/10}, K comparable to X/(Rd). Lemma 10.1 pp. 15–16 gives ∑ r^{iτ} ≪_A R L^{-A} over the progression 1 mod M at L^{A+12}≤|τ|≤X². Lemma 10.2 p. 16 gives the unweighted separated square ≪_A KR²L^{-A} when S≥R^{300}, s in the S progression, K=X/(RS). §11 p. 17 sums the scales. The qM and weighted estimates belong to H16P.

## Farrell, 2612.11821v1

* (G) p. 1 includes modulus one and imprimitive characters. Proposition 2 p. 2, proof pp. 3–4, equation (1) controls the integral from N/3 to 3N of the squared error of θ((x,x+h];q,a) from h/φ(q) by O(Nh log⁶N), uniformly in dyadic q≤N, reduced a and real 1≤h≤N under (G).
* §§5.1–5.2 p. 5 give the deficient-block argument and (5), normalized mean square ≪ Φ²L²Y/(ρ²H^{3/2}). §9.1 p. 8 extends to R≥L^{4000}. The extra prime restriction is proved in H16P §9.
* §9.2 p. 9, (10) gives ≍ (X/L) exp(−∑_{r∈T}1/(r−1)) for odd m in the block with 2^j m+1 prime, 2^j≤L³ in the sample, avoiding any subset T of the 1 mod 8 primes on either grid. Only the upper bound is used. §9.3 p. 10 is a precedent for the bootstrap.

## Farrell, 2612.12647v2

* Lemma 7 p. 6 gives Q(v) iff Cells(v) for all natural v and Q(v) ⇒ T(2v) ⇒ H(2v). Cells(v) uses a real order 2v and determinant +2 sign cells. Proposition 9 p. 7 gives Q((P−1)/2) ⇒ Q(2P) for prime P ≡ 1 mod 4. Neither finite result requires (G).
* §4 pp. 8–9 gives the arithmetic large sieve argument for the integer avoidance count, level floor(X^{1/10})^5 and ≥3/5 denominator mass. H16P does not import the asymptotic filler supply of this paper. Theorem 1 p. 1 gives the real table 32P, 8P, 4P for comparison. Hadamard Lab, BH4m, Theorem 1.2 p. 2 has the same real table.

Khale 2210.06457v1, p. 1, Theorem 1.1 (1.2) gives nonvanishing for every character mod q≥3, |t|≥10 and σ ≥ 1−1/(10.5 log q + 61.5(log |t|)^{2/3}(log log |t|)^{1/3}).
