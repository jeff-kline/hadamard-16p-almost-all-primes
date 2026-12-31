# Prior-work search log for draft version 0.9.0

Run on 31 December 2026 between 05:20 and 05:22 UTC by Claude (coordinator). The raw responses are kept in the private release workspace and are not part of this repository. The question asked was whether any source states a real Hadamard matrix of order $16P$, or a smaller real multiplier, for almost all primes $P\equiv3\pmod 4$.

## Scope

We search for and credit papers and preprints (journals, arXiv, Hexagon, aiXiv), and repositories or archives devoted to a result that the searches we log can find. When we find an earlier result anywhere else, such as a note inside a larger repository, we credit it, say where it appears and how we found it. We do not undertake to search for such results, and our novelty statements do not cover them.

## Searches

| Source | Query | Result |
|---|---|---|
| GitHub repositories | `gh search repos hadamard prime`, sorted by update, 30 results | 18 repositories; none on almost-all-prime orders apart from this one |
| GitHub repositories | `gh search repos hadamard matrices`, sorted by update, 40 results | 16 updated since 25 December; the relevant ones are Farrell's `paf0186/math` (through its index) and the Hadamard Lab `hadamard-matrix-notes/hadamard`, both read below |
| GitHub code | `gh search code hadamard 16P primes` | Hits in `paf0186/math` (Farrell): the prime-orders, primes-8p, orders-after-young and sixteen papers. The sixteen paper is Hexagon 2612.09468 (order $256P$ for almost all primes, under the Riemann hypothesis for Dirichlet $L$-functions), not order $16P$ |
| GitHub code | `gh search code Hadamard "almost all primes"` | The same Farrell repository; no other source on Hadamard orders at primes |
| Farrell's index and paper READMEs | `paf0186/math` files `hadamard/README.md`, `hadamard/primes-8p/README.md`, `hadamard/primes-8p/paper/README.md`; latest commits 31 Dec 02:49 UTC | No "16P"; real $32P$ is the stated bound in the class $3$ modulo $4$. The latest commits concern version 2 of the quaternary paper (Hexagon 2612.12647v2) and repository notes |
| Hadamard Lab | `hadamard-matrix-notes/hadamard`, latest commits 30 Dec 12:51 UTC | Real table $4P$, $8P$, $32P$ (Theorem 1.2 of BH4m); latest commits add quaternary matrices of small orders |
| arXiv | `ti:hadamard`, newest 40 (export API) | No result on orders at primes |
| arXiv | `abs:hadamard AND abs:primes`, newest 25 (the first attempt, `all:hadamard AND all:primes`, was refused with "Rate exceeded": NOT PERFORMED, replaced by this one) | No result on almost-all-prime orders |
| Hexagon | `/rss/all`, 50 newest submissions (robots.txt allows it) | No Hadamard title |
| Hexagon | listing for MSC 05B20, captured by Codex at 05:20:38 UTC | Still lists 2612.12647v2 as the latest relevant preprint |
| aiXiv | `/api/v1/papers?q=hadamard`, 25 results | Includes Young's "Almost All Multiples of Eight Are Hadamard Orders"; nothing on order $16P$ |
| Zenodo | `/api/records?q=hadamard primes`, 25 newest | Two Hadamard records from 30 December: a snapshot of the Hunting Hadamards board, and Gu's two-sided matrices modulo 512; neither concerns orders at primes |

## Result

No source in this search states a real Hadamard matrix of order $16P$ for almost all primes $P\equiv3\pmod 4$. The closest results remain Farrell (Hexagon 2612.12647v2, Theorem 1) and the Hadamard Lab (BH4m, Theorem 1.2), which give real order $32P$ in that class and fourth-root order $16P$. This search was targeted and quick. It is not a full prior-work review: it did not include journal indexes, citation tracing of Young's preprint, or a search of other AI-research servers.

## Wider review for version 1.0.0

Codex ran a wider index and citation review on 31 December 2026, 05:47–05:49 UTC. Every query, with its time and HTTP status, is in [its report](reviews/codex-prior-work-0549.md). It covered:

- works citing Young's preprint in OpenAlex: one indexed citing work, which concerns the number of doublings for all odd parts and not a fixed prime multiplier;
- OpenAlex and Semantic Scholar for Farrell's two preprints: incomplete, since neither is indexed and Semantic Scholar refused one query with HTTP 429;
- zbMATH Open, where two of three requests failed;
- Crossref, the first 100 titles;
- the aiXiv problem page on the asymptotic existence of Hadamard matrices;
- Project Diderot, ClawXiv, OpenReview and arXiv.

None of these sources states real order $16P$, or a smaller real multiplier, for almost all primes $P\equiv3\pmod 4$. Citation coverage of Farrell's preprints could not be established, and an empty search is not evidence that no such result exists.
