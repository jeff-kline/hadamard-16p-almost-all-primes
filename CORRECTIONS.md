# Corrections and changes

## Version 1.0.0 (31 December 2026)

**Correcting the record.** Version 0.9.0 cited Farrell's prime results ([F1], [F2]) without saying that they use the dyadic zero hypothesis (G), which Farrell treats as a theorem. It also did not say that the Hadamard Lab ([HL], Theorem 1.2) already gives the orders $8P$ and $4P$ in the second and third rows of Theorem 1, without (G), with the exception bound $O((x/\log x)(\log\log x/\log x)^{1/4})$, which beats the bound of Theorem 1 in those rows. We found these during our own review on 31 December 2026 (Fable audit C, recorded in `audit/`); none was reported to us. We are correcting the record. Farrell and the Hadamard Lab both gave the two orders. The $1/4$ exponent for these rows is due to the Hadamard Lab [HL, Theorem 1.2]. Section 1 of the paper and the README now say so.

Other changes, with no change to any theorem or rate:

- the introduction is rewritten;
- the proofs of Lemmas 3 and 4 are given in full, in place of sketches;
- citation locators are corrected ([Y, Lemma 5.1(1) and (2)], [Y, §6.4(1)–(3)], [F2, §§2 and 4]);
- clarifications are added in Lemma 1 (label blocks), in the corollary of Lemma 3 ($m$ odd, the padding bound) and in Section 14 (its dependence on Section 13, and the Walsh tensor step);
- a partial Lean formalization of the finite algebra of Lemma 1 is added.

Unchanged: Theorems 1 and 2, the abstract apart from its last sentence on draft status, the tag `v0.9.0` and its archive.
