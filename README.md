# Real Hadamard matrices of order 16P for almost all primes

Jeffery Kline

**Status.** Draft version 0.9.0, provisional and private, 31 December 2026 (UTC). It has not been released, tagged or archived, and it has no DOI. Its proofs have been checked only in part, by time-limited AI reviews; no independent human expert has examined them. A full review is planned before version 1.0.0. [Read the paper (PDF)](paper/main.pdf) · [Review record](audit/README.md) · [Release record](ADMISSION.md)

A Hadamard matrix of order $n$ is an $n\times n$ matrix of signs whose rows are pairwise orthogonal. Hadamard's conjecture, that one exists whenever $n$ is a multiple of four, remains open. [Young](https://hexagonmath.org/pdf/2612.10047v1) recently proved that almost every multiple of eight is a Hadamard order. Building on his construction, [Farrell](https://hexagonmath.org/pdf/2612.12647v2) and the [Hadamard Lab](https://github.com/hadamard-matrix-notes/hadamard/blob/569a714050d8bc02ae95cb0a46d81c3202256f4a/research/BH4m.pdf) obtained real Hadamard matrices of orders $4P$, $8P$ and $32P$ for almost all primes $P$ congruent to $1$ modulo $8$, $5$ modulo $8$ and $3$ modulo $4$, respectively.

We prove that for all but $O(x/(\log x\log\log x))$ primes $P\le x$ there is a real Hadamard matrix of order $16P$. The new case is $P\equiv3\pmod 4$, half of all primes, where the previous real multiplier was $32$. Under nonvanishing of Dirichlet $L$-functions of power-of-two modulus to the right of the critical line, the number of exceptions falls to $O((x/\log x)(\log\log x/\log x)^{1/4})$.

The mechanism preserves two anticommuting signed symmetries through every correction, matching and filling step of Young's construction at order $8m$, where $m$ is the odd part of $P-1$. The two symmetries support two successive Walsh transformations that cut the matrix into blocks of order four, and an order-four form of [Kline's paired conference lift](https://doi.org/10.5281/zenodo.24597897) then gives order $16P$. When the three-square theorem excludes a gap, we choose the gap to have a prime divisor congruent to $5$ modulo $8$ and use a six-dimensional construction, and a weighted second moment over shifted primes removes the hypothesis on zeros. The same argument gives matrices of order $8m$ with these two anticommuting signed symmetries for all but $O(x/\log\log x)$ odd $m\le x$. The family of orders $16P$ has density zero, so this result does not increase Young's lower bound of $1/8$ for the density of real Hadamard orders. This draft is provisional: its proofs have been only partly reviewed.

## What is new

Young proved real Hadamard matrices of order $8m$ for almost all $m$. For primes, Farrell and the Hadamard Lab gave real orders $4P$, $8P$ and $32P$ for almost all $P$ in the classes $1$ modulo $8$, $5$ modulo $8$ and $3$ modulo $4$. This draft claims the following.

- **Order $16P$ for almost all primes (Theorem 1, principal result).** For all but $O(x/(\log x\log\log x))$ primes $P\le x$ there is a real Hadamard matrix of order $16P$, with no hypothesis on zeros. In the class $P\equiv3\pmod 4$ this lowers the real multiplier from $32$ to $16$. The same primes have orders $8P$ when $P\equiv5\pmod 8$ and $4P$ when $P\equiv1\pmod 8$.
- **A faster rate under a zero hypothesis (Theorem 2).** Assuming nonvanishing of Dirichlet $L$-functions of power-of-two modulus on the half-plane to the right of the critical line, the number of exceptions is $O((x/\log x)(\log\log x/\log x)^{1/4})$.
- **Two anticommuting symmetries (Sections 3–7).** A real Hadamard matrix of order $8m$ with two anticommuting signed symmetries exists for all but $O(x/\log\log x)$ odd $m\le x$. Lemma 1 turns such a matrix of order $4(P-1)$ into one of order $16P$. This is the reusable step: any construction of order $4(P-1)$ with the two symmetries gives order $16P$.

Not new: we adapt Young's construction and Farrell's divisor selection, and use Farrell's finite filler results and classical analytic estimates as stated in their sources. Lemma 1 is an order-four form of the paired conference lift of [Kline's order-4792 paper](https://doi.org/10.5281/zenodo.24597897). Novelty is claimed only relative to the preprints named in Section 1 of the paper, as they stood on 31 December 2026; no systematic prior-work search has been made for this draft.

## Earlier work

Young's preprint [Almost all multiples of eight are Hadamard orders](https://hexagonmath.org/pdf/2612.10047v1) supplies the construction modified here. Farrell's preprints [Hadamard orders 4P for almost all primes P congruent to 1 modulo 8 via Young's construction](https://hexagonmath.org/pdf/2612.11821v1) and [Quaternary Hadamard orders 4m for almost all odd m](https://hexagonmath.org/pdf/2612.12647v2) supply the divisor selection, the filler results (Lemma 7 and Proposition 9 of the second) and the comparison bounds for primes. The Hadamard Lab preprint [Quaternary Hadamard matrices at almost all multiples of four](https://github.com/hadamard-matrix-notes/hadamard/blob/569a714050d8bc02ae95cb0a46d81c3202256f4a/research/BH4m.pdf) gives the comparison bounds by a different method. Khale's [explicit zero-free region](https://arxiv.org/abs/2210.06457) is used in the unconditional argument.

## Reviews

See [the review record](audit/README.md). It lists each review, what it covered and what was done about each finding, and the parts that no review has covered.

## License

GNU General Public License, version 3 only (`GPL-3.0-only`). See [LICENSE](LICENSE).
