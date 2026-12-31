# Real Hadamard matrices of order 16P for almost all primes

Jeffery Kline

**Status: version 1.0.0 admitted 2026-12-31 (UTC).** Tag [`v1.0.0`](https://github.com/jeff-kline/hadamard-16p-almost-all-primes/releases/tag/v1.0.0), version DOI [10.5281/zenodo.25823568](https://doi.org/10.5281/zenodo.25823568), all versions [10.5281/zenodo.25823278](https://doi.org/10.5281/zenodo.25823278). The proofs have been checked by AI reviews, including process-separated ones; no independent human expert has examined them. Previous version: [v0.9.0](https://github.com/jeff-kline/hadamard-16p-almost-all-primes/releases/tag/v0.9.0), a provisional release. [Read the paper (PDF)](paper/main.pdf) · [Hexagon](https://hexagonmath.org/abs/2612.13205) · [Review record](audit/README.md) · [Release record](ADMISSION.md)

A Hadamard matrix of order $n$ is an $n\times n$ matrix of signs whose rows are pairwise orthogonal. Hadamard's conjecture asks for one at every multiple of four. [Young](https://hexagonmath.org/pdf/2612.10047v1) recently proved that almost every multiple of eight is a Hadamard order. Building on his construction, [Farrell](https://hexagonmath.org/pdf/2612.12647v2) and the [Hadamard Lab](https://github.com/hadamard-matrix-notes/hadamard/blob/569a714050d8bc02ae95cb0a46d81c3202256f4a/research/BH4m.pdf) obtained real Hadamard matrices of orders $4P$, $8P$ and $32P$ for almost all primes $P$ congruent to $1$ modulo $8$, $5$ modulo $8$ and $3$ modulo $4$, respectively.

We prove that for all but $O(x/(\log x\log\log x))$ primes $P\le x$ there is a real Hadamard matrix of order $16P$. The new case is $P\equiv3\pmod 4$, half of all primes, where the previous real multiplier was $32$. Under nonvanishing of Dirichlet $L$-functions of power-of-two modulus to the right of the critical line, the exceptions number $O((x/\log x)(\log\log x/\log x)^{1/4})$.

The key step preserves two anticommuting signed symmetries through Young's construction at order $8m$, where $m$ is the odd part of $P-1$. These symmetries cut the matrix into blocks of order four, and an order-four form of [Kline's paired conference lift](https://doi.org/10.5281/zenodo.24597897) then gives order $16P$. The family has density zero, so this does not increase Young's lower bound of $1/8$ for the density of real Hadamard orders.

## What is new

Young proved real Hadamard matrices of order $8m$ for almost all $m$. For primes, Farrell (using a dyadic zero hypothesis, which he treats as a theorem) and the Hadamard Lab (without it) gave real orders $4P$, $8P$ and $32P$ for almost all $P$ in the classes $1$ modulo $8$, $5$ modulo $8$ and $3$ modulo $4$. The Hadamard Lab's bound on the exceptions is $O((x/\log x)(\log\log x/\log x)^{1/4})$ in all three classes. This paper proves the following.

- **Order $16P$ for almost all primes (Theorem 1, principal result).** For all but $O(x/(\log x\log\log x))$ primes $P\le x$ there is a real Hadamard matrix of order $16P$, with no hypothesis on zeros. In the class $P\equiv3\pmod 4$ this lowers the real multiplier from $32$ to $16$. The same primes have orders $8P$ when $P\equiv5\pmod 8$ and $4P$ when $P\equiv1\pmod 8$; those two orders were known, with a better bound on the exceptions.
- **A faster rate under a zero hypothesis (Theorem 2).** Assuming nonvanishing of Dirichlet $L$-functions of power-of-two modulus on the half-plane to the right of the critical line, the number of exceptions is $O((x/\log x)(\log\log x/\log x)^{1/4})$.
- **Two anticommuting symmetries (Sections 3–9).** A real Hadamard matrix of order $8m$ with two anticommuting signed symmetries exists for all but $O(x/\log\log x)$ odd $m\le x$. Lemma 1 turns such a matrix of order $4(P-1)$ into one of order $16P$. This is the reusable step: any construction of order $4(P-1)$ with the two symmetries gives order $16P$.

Not new: we adapt Young's construction and Farrell's divisor selection, and use Farrell's finite filler results and classical analytic estimates as stated in their sources. Lemma 1 is an order-four form of the paired conference lift of [Kline's order-4792 paper](https://doi.org/10.5281/zenodo.24597897). Novelty is claimed only relative to the preprints named in Section 1 of the paper, as they stood on 31 December 2026, and to the logged searches; see [the search log](audit/P1-SEARCH-LOG.md).

## Earlier work

Young's preprint [Almost all multiples of eight are Hadamard orders](https://hexagonmath.org/pdf/2612.10047v1) supplies the construction modified here. Farrell's preprints [Hadamard orders 4P for almost all primes P congruent to 1 modulo 8 via Young's construction](https://hexagonmath.org/pdf/2612.11821v1) and [Quaternary Hadamard orders 4m for almost all odd m](https://hexagonmath.org/pdf/2612.12647v2) supply the divisor selection, the filler results (Lemma 7 and Proposition 9 of the second) and, with the zero hypothesis (G), comparison bounds for primes. The Hadamard Lab preprint [Quaternary Hadamard matrices at almost all multiples of four](https://github.com/hadamard-matrix-notes/hadamard/blob/569a714050d8bc02ae95cb0a46d81c3202256f4a/research/BH4m.pdf) gives the comparison bounds by a different method, without (G). Khale's [explicit zero-free region](https://arxiv.org/abs/2210.06457) is used in the unconditional argument.

## Lean formalization

The folder [`lean/`](lean/README.md) formalizes selected finite steps of Lemma 1 in Lean 4 with Mathlib; it builds with no `sorry`. The table lists every numbered result. "Partial" means some steps of the proof are formalized and the result itself is not.

| Result | In Lean |
|---|---|
| Theorem 1 | no |
| Theorem 2 | no |
| Lemma 1 (two switches give order $16P$) | partial: the Gram identity for $Z$, the zero diagonals behind the free action, the two-by-two cells, the conference block of Gram $4P$, the sum and difference of rows, the order count; not the labelling and pairing |
| Corollary of Section 2 | partial: the order count $2s_0(P-1)+2s_0(P+1)=4s_0P$ |
| Lemma 2, Lemma 2.1, Graph lemma | no |
| Lemma 3 and its corollary | no |
| Lemma 4, Lemma 5 | no |

Why partial: the formalization was a one-hour lane on the finite step that is new here. It covers selected finite steps. We did not formalize our two-switch adaptation of Young's construction in Sections 3–8 or the sieve and zero-free-region arguments.

## Citation

Please cite version 1.0.0 by its DOI, [10.5281/zenodo.25823568](https://doi.org/10.5281/zenodo.25823568). The concept DOI [10.5281/zenodo.25823278](https://doi.org/10.5281/zenodo.25823278) always resolves to the latest version.

The paper is also deposited on Hexagon as [hexagon:2612.13205](https://hexagonmath.org/abs/2612.13205) under CC BY 4.0. Hexagon does not assign DOIs, so please cite the version DOI.

## Reviews

See [the review record](audit/README.md). It lists each review, what it covered and what was done about each finding, and the parts that no review has covered. Changes since version 0.9.0 are in [CORRECTIONS.md](CORRECTIONS.md).

## License

GNU General Public License, version 3 only (`GPL-3.0-only`). See [LICENSE](LICENSE).
