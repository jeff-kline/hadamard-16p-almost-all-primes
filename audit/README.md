# Review record

All reviews below are by AI systems. None is independent expert peer review, and no independent human expert has examined the proofs.

## Inputs

Version 0.9.0 of the paper was a mechanical conversion of the integrated manuscript `inputs/H16P.md`, frozen on 31 December 2026 at 04:58 UTC, with the fix files in `reviews/fixes/` applied (FIX-16P-1 changed only the abstract and README). The conversion scripts are kept in the `v0.9.0` tag only. For version 1.0.0, `paper/body.tex` is the source and is edited directly; FIX-16P-13 onward are anchored in it. The component notes 189–191 are the texts that Fable audits A and B read.

| File | SHA-256 |
|---|---|
| `inputs/H16P.md` | `e17c89901094813064b99d9433ca35fc668f7332d0c3ebc76332f00d5ce0d583` |
| `inputs/SIXTEEN-189.md` | `0807eead97ed662a8108bc9ff6c01036e86a1d6dac9b4ea42c6fa6a0c678483b` |
| `inputs/FULL-DIVISOR-190.md` | `6bbfc9fcab46ffc38503ed3b3a4085dd56e5a402f4998f7d21cde4559498f383` |
| `inputs/NO-GRH-191.md` | `bbdde07465dafe7e4ea8a8887f6b78d820a5ff168da89096ac85d0eb9e8895be` |

## Reviews

| Review | By | Covered | Result | Disposition |
|---|---|---|---|---|
| Spot check of Lemma 1 | Claude (coordinator), 31 Dec | Section 2: the free Klein-four action and the Gram matrix of $Z$ | Both verified; the final label-filling step not checked | None needed |
| [Interim finite review](reviews/codex-interim-finite-0507.md) | Codex (the prover), 31 Dec 05:07 UTC | Sections 2–8 of the integrated manuscript | No blocking error | None needed. This is the prover's own rederivation, not a process-separated review |
| [Analytic review](reviews/codex-analytic-0509.md) | Codex (the prover), 31 Dec 05:09 UTC | Sections 9–14 of the integrated manuscript | No release-blocking error; lead with Theorem 1, keep Theorem 2 under (G) | None needed. The prover's own review |
| [Source map](reviews/codex-source-map-0508.md) | Codex, 31 Dec 05:08 UTC | Page locations of every imported result in Young, Farrell and Khale | Map recorded | Not yet cross-checked by a separate reader |
| [Claims check](reviews/codex-claims-fix-1.md) | Codex, 31 Dec 05:09 UTC | Abstract and README against the theorems | No theorem correction; four wording edits | All four applied 31 Dec |
| [Priority refresh](reviews/codex-priority-refresh-0510.md) | Codex, 31 Dec 05:09 UTC | Hexagon listing, Farrell and Hadamard Lab indexes | No superseding result; targeted only | Recorded; a logged P1 search is still needed |
| [Finite audit A](reviews/fable-audit-a-finite.md) | Fable, process-separated, about 20 minutes, 31 Dec | Component notes 189 §§2–7 and 190 §2, and the finite imports | FATAL: none; no mathematical gap. Lemma 1 including the label-filling step verified, all of §§3–7 and 190 §2 verified; the two-array extension of Young §6.5 should be a numbered lemma; minor notation fixes | Codex mapped the six items onto H16P ([FIX-16P-7 to 12](reviews/fixes/), [disposition](reviews/codex-audit-a-disposition-0515.md)); all applied 31 Dec: Lemma 2.1 (Section 4), the label action of the switches (Section 3), the transpose of $V$ (Section 3.1), the bit remark (Section 8), either conference type (Section 2), and a notation note (Section 3). Codex also confirmed the DOI of the order-4792 paper and rechecked the $8P$ and $4P$ transfers, which both audits had left out of scope |
| [Final targeted check](reviews/codex-final-check-0526.md) | Codex, originating session, about 15 minutes, 31 Dec | The passages edited by FIX-16P-3 to 12 in context (Lemmas 2.1, 3, 4, 5), the $8P$ and $4P$ transfers of Section 2, the use of the first-pass input in Section 13, the grid and rates of Section 14; against commit 6156257 | No errors or blocking gaps | None needed |
| [Analytic audit B](reviews/fable-audit-b-analytic.md) | Fable, process-separated, about 20 minutes, 31 Dec | Component notes 189 §8, 190 §§1, 3–4, 191, and all imports | FATAL: none. 189 §8 and 190 §§1, 3–4 verified; 191 §§2, 4, 5 verified; 191 estimate (3) and the gap lemma written only as sketches; imports match the sources. (The report's date line reads 30 December; it was written on 31 December UTC.) | Codex mapped the fixes onto H16P ([FIX-16P-2](reviews/codex-fix-2-audit-b-mapped.md), then [FIX-16P-3 to 6](reviews/fixes/)), keeping the qualification "on the relevant range". Applied 31 Dec: Theorem 1 wording, Lemma 3 with its collected bound (Section 9), Lemma 4 with the table of local means (Section 11), Lemma 5 with Khale's region (Section 12.1), two remarks (Section 13). The citation fix did not apply to H16P ([reply](reviews/codex-reply-0514.md)) |
| [Proofs of Lemmas 3 and 4](reviews/codex-v1-item1-0544.md) | Codex, 31 Dec 05:44 UTC | Full proofs of the two estimates Fable audit B called sketches | Written out ([FIX-16P-13, 14](reviews/fixes/)) | Applied for v1.0.0 |
| [Citation review](reviews/codex-citation-review-0546.md) | Codex, 31 Dec 05:46 UTC | Every imported statement against Young, Farrell, the Hadamard Lab, Khale and classical sources | No mismatch affecting the conclusions; locator fixes | Applied: [Y, Lemma 5.1(1), (2)], [Y, §6.4(1)–(3)], [F2, §§2 and 4] |
| [Integrated read](reviews/codex-integrated-read-0547.md) | Codex, originating session, 31 Dec 05:47 UTC | The whole integrated paper, including the v1 edits | No blocking defect; two overstated openers | Fixed ([FIX-16P-15, 16](reviews/fixes/)) |
| [Wider prior-work review](reviews/codex-prior-work-0549.md) | Codex, 31 Dec 05:47–05:49 UTC | Citations of Young, OpenAlex, zbMATH Open, Crossref, other servers | No matching theorem; coverage of Farrell's preprints incomplete | Recorded in the [search log](P1-SEARCH-LOG.md) |
| [Claims equivalence](reviews/codex-claims-equivalence-0551.md) | Codex, originating session, 31 Dec 05:51 UTC | Every new or changed sentence of the v1 rewrite against the old text and the proofs | All supported apart from two procedural overstatements | Narrowed as proposed |
| [Integrated audit C](reviews/fable-audit-c-integrated.md) | Fable, process-separated, about 20 minutes, 31 Dec | The integrated paper: Section 1, Lemma 1 and its corollary, Lemma 3 and its corollary, Lemma 4, Section 14, the section openers, the cited statements (its header names version 0.9.0; it read the v1 working text of about 05:57 UTC) | FATAL: none. Verified Lemma 1, the corollary of Section 2, Lemmas 3 and 4, Section 14, and the cited statements of Young, Farrell and the Hadamard Lab. Five repairable points, two of them on credit, and six minor points | Codex mapped them ([FIX-16P-17 to 24](reviews/fixes/), [dispositions](reviews/codex-audit-c-dispositions-0600.md)); all applied, with M3's objection rejected and its clarification added, and M4–M6 needing no change |
| [PDF check](reviews/codex-v1-pdf-0602.md) | Codex, 31 Dec 06:02 UTC | The v1.0.0 working PDF against the release edits | No blocking problem | None needed |
| Lean build | Claude (coordinator), 31 Dec | `lean/`, built locally with Lean 4.36.0 and Mathlib v4.36.0 | Builds; no `sorry`; axioms only `propext`, `Classical.choice`, `Quot.sound` | Statements checked against the paper by Codex ([note](reviews/codex-lean-scope-0556.md)) |

## Not yet covered by any review

- A process-separated review of the integrated text of Sections 3–8, of the proof in Section 10 (audit C checked only its opening sentence), of Section 11 after Lemma 4 and of Sections 12–13. Fable audits A and B read them in their component-note form (notes 189–191); Codex read them in the integrated paper.
- Theorem 1's unconditional rate rests on Sections 10–13, so audit C rates it plausible, not verified.
- The argument inside Kline's paired conference lift [K] (Codex checked its statement), and the claim that Lemma 1 is an order-four form of it.
- The proofs inside the imported preprints of Young and Farrell, which are unrefereed.
- Citation coverage of Farrell's preprints in the indexes, which could not be established.
- Independent expert review by a human.
