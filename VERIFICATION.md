# Verification record, version 1.0.0

- **Reading copy:** `paper/main.pdf`, built by `make paper` (three pdfLaTeX passes, `SOURCE_DATE_EPOCH` fixed, no warnings). SHA-256 `a828aa977f09712380344ee7b45d2027d3af4889ded88e5db9501a50c0cebca1` for the living copy, which adds the version DOI; the copy in the tag `v1.0.0` and its Zenodo archive has SHA-256 `21152e019b73ac9bfa60b6d93a58e79dde63005c54dcd41f37a95ad592724b12`. A build from a clean extraction of the tagged commit reproduced the tagged PDF byte for byte.
- **Fonts:** every font is Type 1, with no Type 3 fonts.
- **Lean:** `lean/` builds with Lean 4.36.0 and Mathlib v4.36.0 (`lake build H16P`, run locally on 31 December 2026) with no `sorry`. `#print axioms` on every theorem lists only `propext`, `Classical.choice` and `Quot.sound`.
- **Manifest:** `make verify` checks `MANIFEST.sha256`, the SHA-256 of every other tracked file.
- **Computation:** the paper uses none.

Version 0.9.0 has no verification record. Its tag and Zenodo archive (doi:10.5281/zenodo.25823279) are identical file for file.
