# v1 item 6 · Claims equivalence at a3559f4 · 31 December 2026 UTC

No change to the statements, proof assumptions, or exception rates. Two introductory formulations should be narrowed as below. These concern descriptions of the method, not the theorem. No objection to dropping the provisional sentence when v1 is released and replacing the status note while keeping the scope of novelty and limitations of review.

I used git diff v0.9.0 a3559f4 -- paper/body.tex paper/main.tex. To make the inventory repeatable, numbers below refer to the nonempty added lines from that diff, including both +++ file headers as lines 1 and 283. Every sentence in a listed interval has the indicated disposition except where individually marked. The proof environments and bibliography commands have no new mathematical content. I am the originating session.

## Introduction

* 3 sentences 1–4 SUPPORTED. Definition, notation, elementary order restriction and Young's density theorem. Sentence 5 SUPPORTED as the observation that a density-one integer result alone cannot control a fixed prime family. For precision “His density bound alone does not imply an almost-all result on a family $cP$ with $c$ fixed and $P$ prime, since that family has density zero.”
* 4 sentences 1–4 SUPPORTED by F1 Theorem 1 with its stated dyadic input, F2 Theorem 1 and HL Theorem 1.2, followed by the current table. The earlier fourth-root-to-real conversion doubles the order. Our proof gives a new construction at the smaller real order. No descent of an arbitrary earlier matrix follows.
* 6, 8, 10, 12, 14 all sentences SUPPORTED. The two-switch conditions, two theorem statements and the distinction between the two rates are preserved. “The new case” is relative to the cited comparison, as stated in the scope note.
* 16 sentences 1–6 SUPPORTED subject to the same novelty scope. The explicit unsigned qualification fixes the group statement. The two transforms preserve sign entries when applied on both axes. The negative transpose accurately describes the lower block.
* 17 sentences 1, 2, 4, 5 SUPPORTED by §§3–7 and the shifted-prime argument. Sentence 3 OVERSTATES if read as a necessity for every possible correction rather than a feature of this construction. Replace “A correction must then be made together with its three translates under the switches, and dividing pattern counts by four is generally impossible.” with “We make each correction together with its three translates under the switches. The pattern counts are not assumed to be divisible by four.”
* 18, 20 all sentences SUPPORTED. Zero integer density and the scope of the imports are accurate.
* 22 sentences 1, 2, 4 SUPPORTED. Sentence 3 OVERSTATES in the same sense as line 17. Replace “The two switches act on a row pattern by interchanging tags and interchanging sides, so a correction must be realized together with three translates.” with “The two switches act on row patterns by interchanging tags and interchanging sides, respectively. We realize each correction together with its three translates.”

## Body, all sentences in each range

| Added lines | Verdict | Check |
|---|---|---|
| 23–36 | SUPPORTED | Lemma 1, unsigned action, conference banks, smaller transfers. At valuation two the size-two operation has input $2(P-1)$, and at valuation at least three the Walsh tensor gives $P-1$. |
| 37–40 | SUPPORTED | Lemma 2 hypotheses retained, order $8nr$. The statement now ends before §3.1. |
| 41–49 | SUPPORTED | Ordinary patterns, mixed counts, marker and joint moves. The numbered locators agree with Young and the cost uses the aggregate norm. |
| 50–56 | SUPPORTED | Both graph assertions and their proofs retain all parity conditions. |
| 57–62 | SUPPORTED | Ordinary corrections, exceptional projection and lift of doubled rectangles and third differences. The aggregate count is sufficient. |
| 63–67 | SUPPORTED | Matching, fold and fill, and the offset verification keep the stated conditions. |
| 68–72 | SUPPORTED | The §9 summary now states the necessary population condition and the prime filler hypothesis. |
| 73–100 | SUPPORTED | Eligible class restriction, translation, disjoint arcs and Parseval give (6). |
| 101–119 | SUPPORTED | Deficient residue contribution, prime count, selection and block union, with the endpoint allowance. |
| 120–150 | SUPPORTED | Fixed residue filter, weighted replacement, cyclic convolution and normalization. |
| 151–185 | SUPPORTED | Distinct evaluation arguments, singleton cancellation over complete periods, four-index error, frequency maximum and mean square. |
| 186–200 | SUPPORTED | The assigned threshold costs $W^2$ and union another $W^2$. The three terms fit the rate. |
| 201–207 | SUPPORTED | Oddness, parameter map and offset bound in the corollary. |
| 208–214 | SUPPORTED | Second-moment reduction and majorant statement. |
| 215–240 | SUPPORTED | Prime domination bounded above by the relevant range, period, discrepancy, product relaxation and multiplicities. |
| 241–266 | SUPPORTED | Local means, exceptional slopes, determinant factors and normalization. |
| 267–274 | SUPPORTED | The enlarged progression is an extension of Young's proof. Khale's range and the Perron cutoff are respected. |
| 275–278 | SUPPORTED | First supply, tensor scaling and arbitrary deletion after the progression estimate. |
| 279–282 | SUPPORTED | Conditional grid, avoidance sieve, finite reciprocal loss and full supply retain the old bounds. |
| 284–292 | SUPPORTED | Statement environment and bibliography. Titles and versions match the consulted sources. |

The two suggested replacements narrow procedural language. They require no changes in the mathematics. The unpublished reach extension is now in STRENGTH-8P-0550.md only, outside the v1 draft. The next numbered fix after 16 remains available.
