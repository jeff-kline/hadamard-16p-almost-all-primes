# Verification record, version 1.0.0

- **Reading copy:** `paper/main.pdf`, built by `make paper` (three pdfLaTeX passes, `SOURCE_DATE_EPOCH` fixed, no warnings). SHA-256 `0b9b428cd4cb1724a94956a251984501e38c2761d2578dd649d0dcf75a5bc037`. A build from a clean extraction of the candidate commit is byte-identical.
- **Fonts:** every font is Type 1, with no Type 3 fonts.
- **Lean:** `lean/` builds with Lean 4.36.0 and Mathlib v4.36.0 (`lake build H16P`, run locally on 31 December 2026) with no `sorry`. `#print axioms` on every theorem lists only `propext`, `Classical.choice` and `Quot.sound`.
- **Manifest:** `make verify` checks `MANIFEST.sha256`, the SHA-256 of every other tracked file.
- **Computation:** the paper uses none.

Version 0.9.0 has no verification record. Its tag and Zenodo archive (doi:10.5281/zenodo.25823279) are identical file for file.
