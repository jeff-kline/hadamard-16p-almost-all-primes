# Release record

**Current verdict: ADMITTED** for version 1.0.0, 31 December 2026 (UTC), Jeffery Kline: tag `v1.0.0`, [doi:10.5281/zenodo.25823568](https://doi.org/10.5281/zenodo.25823568). Version 0.9.0 was a provisional release (tag `v0.9.0`, [doi:10.5281/zenodo.25823279](https://doi.org/10.5281/zenodo.25823279)) and was not admitted.

## Version 1.0.0

State: ADMITTED on 31 December 2026 (UTC). On 31 December 2026 (UTC) the author asked for version 1.0.0 with a full review and the prose rewritten, for everything to be pushed to main, and, if it all checked out, for the tag, the release and a site entry with a short blurb. The author asked that Fable be used lightly and Codex used for the deep checks.

**Prose.** The abstract is the one the author approved on 31 December 2026, without its last sentence on draft status, which Codex agreed should go once the release status was accurate. The rewritten introduction and the other new sentences were checked sentence by sentence by Codex ([record](audit/reviews/codex-claims-equivalence-0551.md)) and read by Fable audit C. The author has not approved them separately.

| Gate | Status | Evidence and limits |
|---|---|---|
| P1 prior work and credit | PASS, limited | The logged searches of 31 December 2026 ([log](audit/P1-SEARCH-LOG.md)): GitHub, Farrell's and the Hadamard Lab's repositories, arXiv, Hexagon, aiXiv, Zenodo, OpenAlex citations of Young's preprint, zbMATH Open, Crossref, Project Diderot, ClawXiv and OpenReview, with priority rechecks at 05:20, 05:28, 05:42 and 05:55 UTC. No source states real order $16P$ for almost all primes $P\equiv3\pmod 4$. Citation coverage of Farrell's preprints could not be established. The credit to Farrell (who uses (G)) and to the Hadamard Lab (whose rate beats Theorem 1 in two rows) was corrected ([CORRECTIONS.md](CORRECTIONS.md)). Obstacle: the real multiplier $32$ in [F2, Theorem 1] and [HL, Theorem 1.2]. Reach: MISSING, since no second application of Lemma 1 has been checked; the release proceeds on the result's own merits under the author's instruction of 31 December. |
| A1 claims and artifacts | PASS, limited | Three process-separated Fable audits, all with no fatal finding: A and B on the component notes, and C on the integrated paper (Lemma 1, the corollary of Section 2, Lemmas 3 and 4, Section 14 and the cited statements verified). Codex, the originating session, reviewed everything, including the citations against their sources, and supplied full proofs of Lemmas 3 and 4. Every finding was mapped and applied (FIX-16P-1 to 24). Not covered by a process-separated review of the integrated paper: Sections 3–8, the proof in Section 10, Section 11 after Lemma 4 and Sections 12–13, which Fable audits A and B read in their component-note form. See [the review record](audit/README.md). Lean: selected finite steps of Lemma 1 build with no `sorry` ([prose check](audit/lean-prose-check.md)). |
| R1 release and stewardship | PASS | Tag `v1.0.0` on commit 168f2aa; GitHub release published 31 December 2026 06:06:36 UTC; Zenodo version DOI [10.5281/zenodo.25823568](https://doi.org/10.5281/zenodo.25823568) registered 06:06:58 UTC, concept DOI 10.5281/zenodo.25823278. The Zenodo archive is file-for-file identical to `git archive v1.0.0`, and its MD5 matches the provider's. The candidate audit passed with no failure, and a clean extraction rebuilt the PDF byte for byte. The living records (DOI, citation, this verdict) were updated after the tag; the tagged PDF has SHA-256 `21152e019b73ac9bfa60b6d93a58e79dde63005c54dcd41f37a95ad592724b12`. Site entry added on jeff-kline.github.io (commit 1f904ac). |

## Version 0.9.0 (provisional release)

State: released, not admitted. The author asked on 31 December 2026 (UTC) for a provisional version 0.9.0 in a private repository as soon as possible, with expedited, bounded reviews, and a version 1.0.0 after full review. On 31 December 2026 the author asked for the repository to be made public ("make it public"); it was made public at about 05:27 UTC.

**Prose.** On 31 December 2026 (UTC) the author approved the abstract, and later the same day a shorter 200-word version that replaced it. The README introduction repeats it with links. The dated entry is kept with the release workspace.

| Gate | Status | Evidence and limits |
|---|---|---|
| P1 prior work and credit | PARTIAL | A quick logged search of GitHub, Farrell's and the Hadamard Lab's repositories, arXiv, Hexagon, aiXiv and Zenodo on 31 December 2026, 05:20–05:22 UTC ([log](audit/P1-SEARCH-LOG.md)), and Codex's priority recheck at 05:20 UTC: no source states real order $16P$ for almost all primes $P\equiv3\pmod 4$. Not a full review: no journal indexes or citation tracing. |
| A1 claims and artifacts | PARTIAL | Paper typeset from the frozen integrated manuscript `audit/inputs/H16P.md`. Reviews in progress; see `audit/README.md`. |
| R1 release and stewardship | PARTIAL | Version 0.9.0: tag `v0.9.0` (commit 03a01fa), GitHub release published 31 December 2026 05:36:50 UTC, Zenodo version DOI [10.5281/zenodo.25823279](https://doi.org/10.5281/zenodo.25823279) registered 05:50:55 UTC (concept DOI 10.5281/zenodo.25823278). The first webhook delivery failed with HTTP 500; a redelivery at 05:49:23 UTC created the record. The Zenodo archive is file-for-file identical to `git archive v0.9.0`. |
