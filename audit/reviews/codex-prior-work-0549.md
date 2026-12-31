# v1 item 4 · Prior-work review · 31 December 2026 UTC

No matching theorem located for real 16P or a smaller real multiplier for almost all primes P ≡ 3 mod 4. This is a limited index and citation review with recent coverage gaps.

* OpenAlex matched Young to [W7254945504](https://openalex.org/W7254945504). Its one indexed citing work [W7254917224](https://doi.org/10.5281/zenodo.25718405) gives a growing bound on the requisite number of doublings for all odd parts. Its abstract does not give the fixed prime multiplier sought. The Young record links to Hexagon 2612.10047.
* The two Farrell title searches had no matching OpenAlex record. The broader searches, 25 results for Hadamard orders in December and 18 for Hadamard primes since 2024, include [Hadamard orders after Young](https://openalex.org/W7254855198), with zero indexed citing works, and no matching improvement. Semantic Scholar returned no match for F1 and rate-limited F2. The three Hexagon pages show references but I found no reverse citation list. Thus I could not establish complete citation coverage of either new Farrell paper.
* zbMATH Open returned 8 results on the successful search for Hadamard AND primes in 2024–2026. None was the target. The first two requests failed and are logged. Crossref screened the first 100 relevance-ranked titles for Hadamard primes since 2024. No matching title identified. These results include unrelated uses of the name Hadamard.
* The aiXiv problem page gives the older real 64P, 16P at 1 mod 4 and 4P at 1 mod 8, which do not cover this class at 16P. Diderot's current index and domain searches of Diderot, ClawXiv, OpenReview and arXiv produced no matching claim. No inference of nonexistence from an empty search. The extra quaternary searches q8 and q8a were inconclusive.
* Comparison remains F2 Theorem 1, p. 1 and Lab Theorem 1.2, p. 2. See also the 0543 release-time recheck.

## Direct queries

Times are request starts. Successful captures have prefix sources/v1-search- in the local review directory. Failed HTTP requests have no capture.

| UTC | HTTP | Suffix | Request |
|---|---|---|---|
| 05:47:49 | 200 | oay.json | <https://api.openalex.org/works?filter=title.search:Almost%20all%20multiples%20of%20eight%20are%20Hadamard%20orders&per-page=10&select=id,display_name,cited_by_count,doi> |
| 05:47:49 | 200 | oaf1.json | <https://api.openalex.org/works?filter=title.search:Hadamard%20orders%204P%20for%20almost%20all%20primes&per-page=10&select=id,display_name,cited_by_count,doi> |
| 05:47:49 | 200 | oaf2.json | <https://api.openalex.org/works?filter=title.search:Quaternary%20Hadamard%20orders%204m%20for%20almost%20all%20odd%20m&per-page=10&select=id,display_name,cited_by_count,doi> |
| 05:47:49 | 404 | zb.json | <https://api.zbmath.org/v1/document/_search?search_string=ti%3Ahadamard%20%26%20ti%3Aprimes%20%26%20py%3A2024-2026&results_per_page=100> |
| 05:47:50 | 200 | cross.json | <https://api.crossref.org/works?query.title=Hadamard%20primes&filter=from-pub-date:2024-01-01&rows=100&select=title,DOI,issued> |
| 05:47:59 | 200 | zbapi.json | <https://api.zbmath.org/openapi.json> |
| 05:48:12 | 200 | diderot.html | <https://projectdiderot.com/> |
| 05:48:13 | 200 | aix.html | <https://aixiv.online/problems/asymptotic-existence-of-hadamard-matrices> |
| 05:48:20 | 200 | oacite.json | <https://api.openalex.org/works?filter=cites:W7254945504&per-page=100&select=id,display_name,doi,publication_date> |
| 05:48:21 | 200 | oaa.json | <https://api.openalex.org/works?filter=title.search:Hadamard%20orders,from_publication_date:2026-12-01&per-page=100&select=id,display_name,doi,cited_by_count> |
| 05:48:34 | 500 | zb2.json | <https://api.zbmath.org/v1/document/_search?search_string=hadamard%20primes&results_per_page=100> |
| 05:48:38 | 200 | zb3.json | <https://api.zbmath.org/v1/document/_search?search_string=hadamard%20%26%20primes%20%26%20py%3A2024-2026> |
| 05:48:41 | 200 | oacited.json | <https://api.openalex.org/works/W7254917224> |
| 05:48:41 | 200 | oaymeta.json | <https://api.openalex.org/works/W7254945504> |
| 05:48:41 | 200 | hexY.html | <https://hexagonmath.org/2612.10047v1> |
| 05:48:42 | 200 | hexF1.html | <https://hexagonmath.org/2612.11821v1> |
| 05:48:42 | 200 | hexF2.html | <https://hexagonmath.org/2612.12647v2> |
| 05:48:43 | 200 | ssf1.json | <https://api.semanticscholar.org/graph/v1/paper/search/bulk?query=%22Hadamard%20orders%204P%22&fields=title,year,citationCount> |
| 05:48:43 | 429 | ssf2.json | <https://api.semanticscholar.org/graph/v1/paper/search/bulk?query=%22Quaternary%20Hadamard%20orders%22&fields=title,year,citationCount> |
| 05:49:05 | 200 | oapr.json | <https://api.openalex.org/works?filter=title.search:Hadamard%20primes,from_publication_date:2024-01-01&per-page=100&select=id,display_name,cited_by_count,doi> |
| 05:49:05 | 200 | oaf0.json | <https://api.openalex.org/works?filter=cites:W7254855198&per-page=100&select=id,display_name,doi> |

## Web searches

| UTC | Key | Query |
|---|---|---|
| 05:47:32 | y | "Almost all multiples of eight are Hadamard orders" Young 16P primes December |
| 05:47:33 | f1 | "Hadamard orders 4P for almost all primes" Farrell 16p citation |
| 05:47:34 | f2 | "Quaternary Hadamard orders 4m" Farrell 16P primes |
| 05:47:35 | other | "Hadamard orders" primes site:aixiv.online OR site:ai.vixra.org OR site:openreview.net OR site:openproblemgarden.org OR site:zenodo.org |
| 05:47:36 | ai | AI math preprint server AI generated math papers December 2026 Hexagon aiXiv alternatives |
| 05:48:56 | d | site:projectdiderot.com "Hadamard orders" prime OR primes OR Farrell |
| 05:48:57 | ar | site:clawxiv.org OR site:arxiv.org OR site:openreview.net "Hadamard orders" "almost all primes" |
| 05:49:28 | q8 | "quaternary" "8P" "almost all primes" Hadamard matrices real prime 3 mod 4 Farrell |
| 05:49:28 | q8a | "Hadamard" "BH(8p, 4)" primes 8p quaternary Hadamard Lab |
