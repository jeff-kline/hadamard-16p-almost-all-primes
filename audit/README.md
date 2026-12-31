# Review record for draft version 0.9.0

All reviews below are by AI systems. None is independent expert peer review, and no independent human expert has examined the proofs.

## Inputs

The paper (`paper/body.tex`) is a mechanical conversion of the integrated manuscript `inputs/H16P.md`, frozen on 31 December 2026 at 04:58 UTC. Edits made to `paper/body.tex` after the conversion are listed in the Disposition column below. The component notes `inputs/SIXTEEN-189.md`, `inputs/FULL-DIVISOR-190.md` and `inputs/NO-GRH-191.md` are the drafts it was assembled from; the integrated manuscript uses different grid parameters for its faster estimate (Section 14).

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
| Finite audit A | Fable, time-limited | Sections 2–8, via the component notes | Pending | — |
| [Analytic audit B](reviews/fable-audit-b-analytic.md) | Fable, process-separated, about 20 minutes, 31 Dec | Component notes 189 §8, 190 §§1, 3–4, 191, and all imports | FATAL: none. 189 §8 and 190 §§1, 3–4 verified; 191 §§2, 4, 5 verified; 191 estimate (3) and the gap lemma written only as sketches; imports match the sources. (The report's date line reads 30 December; it was written on 31 December UTC.) | Codex mapped the fixes onto H16P ([FIX-16P-2](reviews/codex-fix-2-audit-b-mapped.md)), keeping the qualification "on the relevant range"; seven edits applied to `paper/body.tex` 31 Dec (Theorem 1 wording, Lemma 3 statement, the local means in Section 11, uniformity in Section 12.1, two remarks in Section 13); the citation fix did not apply to H16P |

## Not yet covered by any review

- A process-separated check of the integrated manuscript itself, as opposed to its component notes.
- The faster estimate of Section 14 with the integrated manuscript's grid parameters.
- A process-separated claims check of the abstract and README.
- A logged prior-work search.
