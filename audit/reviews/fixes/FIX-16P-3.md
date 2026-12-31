# Audit B item 1, H16P §11 · 31 December 2026, 05:13 UTC

Use this replacement once, superseding the corresponding paragraph of FIX-16P-2. Replace from “For $b\le3$ primitive linear forms” through “canceled by normalization.” Keep the existing (9) label.

**Lemma 4 (mean of the majorant).** Let $1\le b\le3$ and let $a_i k+b_i$ be primitive integer linear forms with nonzero slopes, nonzero pair determinants and at most $B_0$ distinct prime factors in the product of the slopes. On any interval of length $T\ge X^{7/10}$,
$$
 \sum_k\prod_i\beta(a_i k+b_i)
 \ll_{B_0} T\prod_{i<j}G(a_i b_j-a_j b_i),\qquad
 G(v)=\prod_{p\mid v}(1+C_0/p) \tag{9}
$$
for an absolute constant $C_0$.

**Proof.** The weight is nonnegative and satisfies $\log y\ll\beta(y)$ on primes $D_s<y\le X^2$. Expand at most six divisor indices. Each summand before normalization has absolute value at most one and period at most $D_s^6$. Replacing sums by $T$ times complete means costs $O(D_s^{12})$ in total. Take absolute values after taking each mean and factor by the Chinese remainder theorem. Dropping the size restrictions on the indices while retaining only primes $p\le D_s$ now gives an upper bound.

At a prime dividing no slope the local means are as follows, with each form occurring at most twice.

| Occurrences | Mean or bound |
|---|---|
| None | $1$ |
| One | $0$ |
| Two on a single form | $1/(p-1)$ |
| One on each of two forms with distinct roots | $-1/(p-1)^2$ |
| Other mixed terms with distinct roots | $O(p^{-2})$ |
| Mixed terms with a root collision | $O(p^{-1})$ |

Indeed each factor equals $-1$ at its root and $1/(p-1)$ elsewhere. For distinct roots in a mixed term, each root contributes at most $1/(p(p-1))$ to the absolute mean, and off the roots the product has modulus at most $(p-1)^{-2}$. With a collision the roots occupy at most $b/p$ of the residues. At slope primes the local factor is bounded by an absolute constant since there are at most $2^6$ choices. Elsewhere the sum of absolute local means is $1+b/(p-1)+O(p^{-2})$ away from collisions, with the extra cost at collisions absorbed by the factors $G$. Mertens' estimate gives $O_{B_0}(L^b)$ before normalization by $L^{-b}$. This proves (9). $\square$
