# Tools

Up to version 0.9.0 the paper body `paper/body.tex` was generated from the frozen manuscript `audit/inputs/H16P.md` by `build_body.sh`, using `patch_v090.py` and `md2tex.py`. On 31 December 2026 `structure_v1.py` converted that body once to theorem environments, and since then `paper/body.tex` is the source and is edited directly. `apply_proof_fix.py` replaced the proofs of Lemmas 3 and 4 with the full proofs in FIX-16P-13 and FIX-16P-14.
