FATAL: none found

# Audit C: integrated manuscript v0.9.0 (`paper/body.tex`, abstract in `paper/main.tex`)

Cold read, files only, no computation. Scope: Sections 1, 2, 9, 11 (Lemma 4), 14, and the section openers. Sections 3–8, the text of Section 11 after Lemma 4, and Sections 12–13 were not audited; where the in-scope parts lean on them this is marked. Sources were opened only to check cited statements.

## REPAIRABLE

### R1. Section 1 and abstract: the dependence of [F1] and [F2] on (G) is not stated
Quoted (Section 1): "Farrell [F1] used Young's construction to give $H(4P)$ for almost all primes $P\equiv1\pmod8$. Farrell [F2] and the Hadamard Lab [HL] then proved quaternary results, from which they obtained the real multipliers $4$, $8$ and $32$ ..."
Quoted (abstract): "Building on his construction, Farrell and the Hadamard Lab obtained real Hadamard matrices of orders $4P$, $8P$ and $32P$ for almost all primes ..."

What is wrong: F1 Theorem 1 reads "Using the dyadic nonvanishing theorem (G) below, we have for all but o(x/log x) odd primes" (2612.11821v1, Section 1), and F2's abstract says it uses "the power-of-two case of Alpöge's Dirichlet nonvanishing theorem". Both papers treat (G) as a theorem. This paper treats the same (G) as a hypothesis (Theorem 2: "Under (G) of [F1]"). A reader of Section 1 therefore cannot tell that, on this paper's own footing, the F1 and F2 prime results are conditional, while Theorem 1 and (per F2's note, see R2) the HL results are not. The comparison with prior work is inexact as written.

Fix: in Section 1 write "Farrell [F1], using (G) below, gave ..." and "Farrell [F2], again using (G), and the Hadamard Lab [HL], without it, ...". In the abstract add "(Farrell's results use the nonvanishing hypothesis below)" or an equivalent clause.

### R2. Section 1.1: the known rows are stated without the stronger prior rate
Quoted: "The orders $8P$ and $4P$ in the last two rows were known for almost all primes in those classes [F2, HL]; we include them because the same input gives them."

What is wrong: HL Theorem 1.2 states that at most $O(X\Delta_1(X)/L)$ primes fail, with $\Delta_1(X)=(\log\log X/\log X)^{1/4}$ (lab-187.txt lines 28, 58–64), for all three classes (quaternary $2p,4p,16p$; real $4p,8p,32p$). F2's note says HL do this "without the nonvanishing theorem". So for rows 2 and 3, Theorem 1's rate $1/\log\log x$ is weaker than the published one, and Theorem 2's rate under (G) equals HL's rate for those rows. The sentence is true but lets "all these conclusions hold with $\delta=(\log\log x/\log x)^{1/4}$" in Theorem 2 read as an improvement in every row. I verified HL's statement and the definition of $\Delta_1$; I did not verify HL's hypotheses beyond F2's remark.

Fix: append "with the stronger exceptional bound $O((x/\log x)(\log\log x/\log x)^{1/4})$ in [HL]; our rates improve on the literature only in the first row." State after Theorem 2 that its rate is new only for $16P$, $P\equiv3\pmod4$ (and for the two-switch assertion at $8m$).

### R3. Section 1.2 ("What is new"): the section ranges are wrong and Section 8 is omitted
Quoted: "Sections 3--7 overcome this by splitting the mixed incidence matrix first and by changing the representatives of the exceptional counts. The prime sample needs its own analytic argument, in Sections 8--13 ..."

What is wrong: (a) Lemma 2 assumes "$k$ be a sum of three squares" (Section 3). The input for the remaining gaps is supplied by Section 8 (the six-dimensional construction) and by the extra prime $\lambda$ of (5). So Sections 3–7 alone do not "supply the input"; the Plan of proof says this correctly ("Sections 8--9 handle the other gaps"). (b) Section 8 is a finite construction, and Section 9 (Lemma 3) is the cofactor test used for both samples and for Theorem 2. The argument specific to the prime sample is the weight $\beta$ in Sections 10–13.

Fix: "Sections 3--7 overcome this ... when the gap is a sum of three squares; Section 8 treats the other gaps by a six-dimensional variant, and Section 9 shows the needed prime divisor of the gap is almost always available. The prime sample needs its own analytic argument, in Sections 10--13, ..."

### R4. Section 9, Corollary after Lemma 3: parity of $u$ uses $n$ odd, which is not said
Quoted: "Since $p$ is odd for large $X$, $u$ is odd, $g\mid q$ and $w\le4X$."

What is wrong: $u=n-1-p$, so with $p$ odd, $u\equiv n\pmod 2$. Oddness of $u$ needs $n$ odd. It holds because $n=m/r$ with $m$ odd, but the corollary's statement does not say $m$ is odd, and Lemma 3 itself ranges over all integers $n$. Section 3 requires "odd $u$".

Fix: state the corollary for odd $m$ and write "Since $n\mid m$ is odd and $p$ is odd for large $X$, $u$ is odd".

### R5. Section 2, Lemma 1 proof: the identification of points with orbits is implicit
Quoted: "Take two disjoint sets of $P-1$ ordinary points ... Give each point four labels. The two column halves of $Z$ have one column per ordinary label on their respective sides." and "They pair with the four rows of $Z$ that see that point and all ordinary points on the other side."

What is wrong: the pairing needs each row of $Z$ to see, on its sparse side, exactly the four labels of one point. That holds only if the four labels of a point on the first side are a column orbit of $H$ (a block of $R_*$) and on the second side a row orbit (a block of $L_*$). The text never says so. With that identification I checked the count: top rows see all of side one and one point of side two, bottom rows the reverse, four rows per point, supports complementary to the conference rows omitting that point.

Fix: add "The four labels of a point are the columns of one diagonal block of $R_*$ (first side) or of $L_*$ (second side)."

## MINOR

### M1. Section 14 opener understates what the proof uses
Quoted: "This proof uses \S\S2--9 and the dyadic summation of \S13."
The proof also uses, by its own words, the first-pass argument of Section 13 for $Q(2r)$ ("as in \S13"), the one-switch transfer "Supplying more fillers" of Section 13, and the valuation cutoff of Section 13. The Plan of proof in Section 1 is accurate ("the same prime transfer and final summation").
Fix: "... uses \S\S2--9 and, from \S13, the filler supply at primes $1\bmod M$, the one-switch transfer and the dyadic summation."

### M2. Section 14, "First supply of fillers": the tensor step is skipped
Quoted: "One switch at a successful predecessor gives $Q(4m)$, hence $Q(2P)$ when $P\equiv1\bmod8$ by [F2, Proposition 9]."
F2 Proposition 9 needs $Q((P-1)/2)$; from $Q(4m)$ this needs the Walsh factor of order $2^{\nu-3}$, as written in Section 13.
Fix: insert "after tensoring with the Walsh matrix of order $2^{\nu-3}$".

### M3. Section 9, Corollary: "$R^{14/100+o(1)}$"
Quoted: "$CB^3(2D)^{14}R^{14/100}=R^{14/100+o(1)}<r$".
With only $R\ge L^{10000}$ and $D\le M\le L$, the factor $CB^3(2D)^{14}$ is at most $R^{0.002}$ for large $X$, not $R^{o(1)}$ uniformly on the grid in an obvious sense. The inequality $<r$ is correct either way.
Fix: write "$\le R^{14/100+1/500}<r$ for large $X$".

### M4. Section 11, lower bound for the inner sum
Quoted: "the inner sum is $\sum_{d\le D_s}\mu_{\rm Mob}(d)^2/\varphi(d)\gg L$ by the positive density of squarefree integers."
The bound is correct ($\ge\log D_s=L/1000$). The stated reason is not the usual one-line proof and, with partial summation on $1/d$ only, would need $\varphi(d)\le d$ as well. Not an error.
Fix: "since $\sum_{d\le D}\mu(d)^2/\varphi(d)\ge\log D$".

### M5. Lemma 4 statement: letter clash
Quoted: "Let $1\le b\le3$ and let $a_i k+b_i$ be primitive integer linear forms".
$b$ is the number of forms and $b_i$ the constant terms; in the text after the lemma $b$ is also a squarefree modulus. The mathematics is unaffected. Primitivity is not used in the proof (at a slope prime the bound $U_p\le4^b$ holds regardless).
Fix: use $\kappa$ for the number of forms.

### M6. Theorem 1 statement: "such primes"
Quoted: "For all but $O((x/\log x)\delta(x))$ such primes $P\le x$".
Fine, but $\delta$ is defined once as $1/\log\log x$ and reused in the integer statement with a different sample; Theorem 2 then says "all these conclusions". This is exact as it stands; no change required beyond R2.

## Checks that passed (detail)

**Lemma 1.** (i) $S_i^2=-I$ makes each underlying permutation a fixed-point-free involution; anticommutation makes them commute; $(S_1S_2)^2=-S_1^2S_2^2=-I$, so the product is also fixed-point-free: free Klein action. (ii) A cell on a first-switch pair satisfies $J_rC=CJ_c$ with $J_r,J_c=\pm J$, so $C=aI+bJ$ or $C=a\,\mathrm{diag}(1,-1)+b\,\mathrm{swap}$; in both cases $CF/2$ is a signed permutation and $FCF/2$ a sign matrix (checked on the four generators: $FJF/2=-J$, $F\,\mathrm{diag}(1,-1)F/2=\mathrm{swap}$, and conversely). (iii) $S_2$ maps a first pair to a different first pair because $S_1S_2$ has no fixed point; conjugation by $F/\sqrt2$ permutes the eight $2\times2$ signed permutations, so the transformed second switches are signed permutations with square $-I$ that still intertwine. (iv) The product of the two transforms on an orbit has entries $\pm1/2$ and is orthogonal. (v) Gram of $Z$: top $sI+L_*^tL_*=(s+4)I$; cross $HR_*-L_*^tL_*HR_*/4=0$; bottom $R_*^tR_*+R_*^tH^tL_*^tL_*HR_*/16=4I+sI$. (vi) Counts: labels $8(P-1)+8=8P$; each summand has weight $4P$; rows $8(P-1)+8(P+1)=16P$; each label on two columns; paired supports are complementary; sum/difference rows have weight $8P$ and one hit per label; $F$ within a label gives signs. Row orthogonality survives each step.

**Corollary of Section 2.** Weight $s_0(P-1)+s_0=s_0P$, labels $2s_0P$, order $2s_0(P-1)+2s_0(P+1)=4s_0P$. $\nu=1$: $8m=4(P-1)$, order $16P$. $\nu=2$: $8m=2(P-1)$, first switch only, order $8P$. $\nu\ge3$: $8m\cdot2^{\nu-3}=P-1$, scalar blocks, order $4P$ (this case is Miyamoto-type and consistent with F1).

**Lemma 3.** (6): the summand identity, spacing $1/(4W^2)$, $H\ge4W^2$, Gallagher's inequality on arcs of length $1/H$, $\sum w_j^2\ll LT$. Choice of $\lambda$: $\epsilon_\lambda T^2/4$ lower bound, $\gg W/\log W$ candidates, deficient integers $\le\epsilon_\lambda H+2W$, total $N(\Phi^2L\log W/W+\Phi W/H)$. (7): the convolution identity ($s+v-j=2n-1-p$, $v-j\in(3H-1,6H-1]\subset[2H,7H)$, no wraparound modulo $8H$); period $e$ and mean zero need $e\nmid HM$ and $e>5H$, both hold; no-singleton tuples $O(Y^2)$; incomplete-period error $Y^8HM/N=o(1)$; Jensen step; Parseval; final $L^{12}/\sqrt Y\le L^{-38}$. Union: $f_{\lambda,b}\ge1/(8W)$, Chebyshev gives $64W^2NL^{-38}$ per pair, $O(W^2)$ pairs, $W^4L^{-38}=L^{-28}$. Failure of (5) implies $F_{\lambda,b}(n)=0$ is correct since $(M,e)=1$ and $b=n\bmod\lambda$. Collected bound $NL^{-3/2+o(1)}$ follows.

**Corollary of Section 9.** $n=w-u$, $p=w-2u-1$, $k=n-p$, $3H\le u\le5H-2$, $L_g/u\ge DL^4/5$, $g\mid q$ from $Me\mid w$, $\lambda\mid k$, and $6b_\alpha b_\beta b_*\ll kL^{7/2}(1+\log L)^2=o(L_g)$ all check. Condition (4) and the claim of Section 8 were taken as given.

**Lemma 4.** $|Z_p|\le1$; period and tuple count give $O(D_*^{4b})=O(X^{12/1000})$; the local table: one occurrence $0$; two on one form $\frac1p(1+\frac1{p-1})=\frac1{p-1}$; one on each of two forms $\frac1p\cdot\frac{-2(p-1)+(p-2)}{(p-1)^2}=-\frac1{(p-1)^2}$; other mixed $O(p^{-2})$; collisions $O(p^{-1})$ and only at $p\mid\Delta_{ij}$. Multiplicity of the double occurrence is $\binom22=1$, so $U_p\le(1+\frac b{p-1}+\frac{C_1}{p^2})\prod(1+C_0/p)$, and Mertens cancels $L^{-b}$.

**Section 14.** $O(N\Phi^3L^{10}/H)$ follows from F1 Proposition 2 (which is stated for real $h\le N$, dyadic $q\le N$, starts in $[N/3,3N]$) as described; $L^{-86+o(1)}\le L^{-83}$. Large sieve: numerator $X+l^{10}$, Markov with expected logarithm $\le2\log l$ leaves $3/5$. F1 (10) is stated for any subset of the primes $r\equiv1\bmod8$ "in either grid" with cutoff $L^{4000}$; this paper's grid ($R\ge L^{10000}$) and the primes $1\bmod M$ are subsets, and $a_0\le L^3$ matches. Reciprocal sum $\frac14(\log L-\log\log L)-O(1)$ is right for the grid $L^{10000}\le R\le X^{1/10}/2$. Pair failures $XL^{-3/2+o(1)}$ are below both $(X/L)\exp(-c\sqrt{\log L})$ and $(X/L)(\log L/L)^{1/4}$. The reciprocal sum of failed primes converges as claimed.

**Citations checked against sources.** Young: abstract and (1.1), density $1/8$, $M=(\log\log X)^{o(1)}$. F1: title, Theorem 1, (G) verbatim including "imprimitive", Proposition 2, Section 5.1, Section 9.2 equation (10). F2: abstract ($32P$ all primes, $8P$ for $P\equiv1\bmod4$, $4P$ retained), table with $Q(16P)$ at $j=1$, Lemma 7, Proposition 9. HL: Theorem 1.2 table ($4p$, $8p$, $32p$). The sentence "In the last class their quaternary order is $16P$, and passing from it to a real matrix doubles the order" matches both.

## Coverage

| Part | What I checked | Result |
|---|---|---|
| Abstract (main.tex) | Rates, classes, (G) wording against Theorems 1–2 and F1 | VERIFIED, subject to R1 |
| Section 1, prior work | Statements of Y, F1, F2, HL against sources | VERIFIED, with R1, R2 |
| Section 1, Theorems 1–2 vs proofs | Table vs Corollary of Section 2; rates vs Sections 13–14 | VERIFIED for the table and Theorem 2's rate; PLAUSIBLE for Theorem 1's rate (rests on Sections 10–13, read but not audited) |
| Section 1, "What is new", Plan | Section ranges and content | R3; Plan VERIFIED |
| Section 1, Kline [K] and "order-four form" | Not opened | UNCHECKED |
| Section 2, Lemma 1 | Free action, cells, two transforms, Gram of $Z$, labels, pairing, order | VERIFIED (R5 is a wording gap) |
| Section 2, Corollary | $s_0=1,2,4$ counts; $\nu=1,2,\ge3$ | VERIFIED |
| Section 9, setup and Lemma 3 | (6), choice of $\lambda$, (7), fourth moment, union, collected bound | VERIFIED |
| Section 9, Corollary | Parameter identities and size conditions | VERIFIED given Lemma 2 and Section 8 (R4, M3); condition (4) and Section 8 UNCHECKED |
| Section 9, remark after Corollary | Sum over $r$ | VERIFIED |
| Section 11, Lemma 4 | Expansion, error, local table, Euler product | VERIFIED |
| Section 11 after Lemma 4 ((10), close scales) | Read only | UNCHECKED |
| Section 14 | Populated intervals, divisor bound, both supplies, rates | VERIFIED given F1 Proposition 2 and F1 (10) as stated, and given Section 13's filler argument (M1, M2) |
| Openers, Sections 2, 9, 10, 11, 12, 13 | Against section content | No overstatement found |
| Openers, Sections 3–7 | Read; sections not audited | UNCHECKED |
| Section 8 opening | Not a one-sentence opener; section not audited | UNCHECKED |
| Section 14 opener | Against section content | Understates (M1) |
