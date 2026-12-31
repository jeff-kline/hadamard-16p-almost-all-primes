# The two-switch theorem without a zero hypothesis

31 December 2026 UTC · Local proof manuscript · Project 5B

This argument uses the finite construction of [189, §§2–7](SIXTEEN-189.md) and [190, §2](FULL-DIVISOR-190.md), and the adaptive choice of odd modulus in [190, §3](FULL-DIVISOR-190.md). It replaces the short-interval hypothesis by a shifted-prime second moment. We give the analytic argument here, expanding the earlier [SHIFTED](SHIFTED.md) proof and checking uniformity. References [Y], [F1] and [F2] are as in [189](SIXTEEN-189.md). We use [F2, Lemma 7 and Proposition 9] only as finite matrix results. Neither its density theorem nor (G) enters.

**Theorem.** For all but $O(x/(\log x\,\log\log x))$ odd primes $P\le x$, put $P-1=2^\nu m$ with $m$ odd. Then $H(8m)$ admits two switches as in [189, (1)]. For the same primes we have
$$
 H(16P)\quad(\nu=1),\qquad H(8P)\quad(\nu=2),\qquad H(4P)\quad(\nu\ge3).
$$
Consequently $H(16P)$ holds for almost every prime. Among all odd $m\le x$, the two-switch assertion has $O(x/\log\log x)$ exceptions. Here we use classical unconditional estimates including Siegel–Walfisz, Bombieri–Vinogradov and [Khale's Theorem 1.1](https://arxiv.org/pdf/2210.06457#page=1) as in [Y, §10]. No effective threshold is asserted.

## 1. Reducing to a moderately populated prime interval

Use precisely the grid of [Y, §8]. For $X\le m<2X$ let $L=\log X$ in the analytic argument, $B,M,D$ Young's packet parameters, $M=(\log L)^{o(1)}$ a power of two. The group length called $L$ in [189] will be denoted $L_g$. For dyadic
$$
 \exp(L^{9/10})\le R,\qquad 2R\le X^{1/10}
$$
put $N_R=X/R$, $Y_R=R^{1/100}$, $H_R=\lfloor Y_R/L^4\rfloor$, $z=H_R\lfloor n/H_R\rfloor$ and
$$
 f_R(n)=\frac{\varphi(M)}{H_R}
       \sum_{\substack{p\in[z-4H_R,z-3H_R)\ {\rm prime}\\p\equiv 2n-1\bmod M}}\log p,
 \qquad g_R(n)=f_R(n)-1.                                        \tag{1}
$$

**Gap lemma.** At each scale except for $O(N_R L^{-3/2+o(1)})$ values of $n\in[N_R/2,2N_R]$ with $f_R(n)\ge1/2$, the primes in (2) of [190] exist with $W=L^{5/2}$. This suffices for the finite construction at $m=rn$ for odd $n$ and any prime $R<r\le2R$ with $Q(2r)$.

Indeed start the proof in [190, §3] at **Choosing an odd prime within a block**. Only classes of mass at least $H_R/(2\varphi(M))$ are needed by (1). Thus there is no invocation of a mean square for primes in short intervals. In each such class within a block we may choose a prime $5\bmod8$ between $W$ and $2W$ leaving a fraction $O(\varphi(M)L\log W/W)$ of deficient residues. Summing over dyadic classes costs at most another $\varphi(M)$, giving $O(N_R L^{-3/2+o(1)})$ integers including the $O(W)$ boundary cost per class per block. The replacement of the extra divisor in [190, (4)] now saves every power of $L$ since $Y_R$ exceeds every such power. The union and threshold loss is $O(W^4)$ as there. This proves the existence assertion.

For $k=n-p$ and $L_g=De$, the new offset cost in [190, (1)] is
$$
 O\big(k L^{5/2}(1+\log L)^2(1+\log k)\big)=o(kL^4)=o(L_g)
$$
because $\log k\ll L$ and $k\asymp H_R$. All other size requirements follow from [Y, §8] and [189, §8]. For a representable three-square gap we use [189] directly. The total number of exceptional pairs $(m,r)$ in the lemma over any subset of the grid primes is $O(XL^{-3/2+o(1)})$, since the sum of their reciprocals is $O(\log L)$.

## 2. Divisors and a second moment

Let $C$ be either $M$ or 8 and $\mathcal P_R$ all primes in $(R,2R]$ congruent to $1\bmod C$. Write
$$
 \mu=\sum_R\sum_{r\in\mathcal P_R}1/r
       =\frac{(1/10)\log L+O(1)}{\varphi(C)}
$$
by Siegel–Walfisz and partial summation as in [Y, §11]. Consider both the odd integers in the block and those with $Am+1$ prime for a power of two $2\le A\le L^3$. Write $\mathcal X=X$ for the former and $\mathcal X=X/L$ for the latter.

For any fixed subset of these divisors with reciprocal sum $\mu'\asymp\mu$, all but $O(\mathcal X/\mu)$ targets have at least $\mu'/2$ divisors in the subset. For integers count odd multiples of each prime and product of two distinct primes, with error $O(1)$ each. For the prime sample, divisibility by such a product $d$ (including a single prime or 1) cuts out the reduced class $P\equiv1+Ad\bmod 2Ad$, since $P=Am+1$ and $m$ is odd. The principal count is
$$
 \frac{\operatorname{Li}(2AX+1)-\operatorname{Li}(AX+1)}{\varphi(2A)}
 \cdot\frac1{\varphi(d)}.
$$
For each fixed $A$ all moduli are distinct and at most $2L^3X^{1/5}$. Bombieri–Vinogradov at both endpoints with a sufficiently large fixed logarithmic saving bounds the total errors by $O(XL^{-6})$, uniformly in $A$. Endpoint rounding costs at most $O(X^{1/5})$. The principal count for $d=1$ is $\asymp X/L$. The variance around $\sum 1/(r-1)=\mu'+o(1)$ is therefore $O(\mathcal X\mu')$ before normalization. This proves the divisor claim.

We shall prove, on each of the two samples,
$$
 \sum_m\left|\sum_R\sum_{\substack{r\in\mathcal P_R\\r\mid m}}
                       g_R(m/r)\right|^2 \ll \mathcal X\mu .        \tag{2}
$$
The restriction to primes is essential here. An estimate with $X$ in place of $X/L$ on the prime sample would lose more than the gain from $\mu$.

## 3. A weight for the prime sample

Set $D_s=X^{1/1000}$ and
$$
 Z_p(y)=\frac{1-p1_{p\mid y}}{p-1},\qquad
 \beta(y)=\frac1L\left(\sum_{\substack{d\le D_s\\d\ {\rm squarefree}}}
                                  \prod_{p\mid d}Z_p(y)\right)^2.
$$
For primes $y>D_s$ the inner sum is $\sum_{d\le D_s}\mu_{\rm Mob}(d)^2/\varphi(d)\gg L$ by the positive density of squarefree integers. Thus $\beta(y)\gg L$ there. To prove (2) for shifted primes it suffices to use all odd integers with weight $\beta(Am+1)$ and bound the weighted sum by $O(X\mu)$.

For $b\le3$ primitive linear forms $a_i k+b_i$ having nonzero pair determinants, with boundedly many distinct primes in the product of slopes, one has on any interval of length $T\ge X^{7/10}$
$$
 \sum_k\prod_i\beta(a_i k+b_i)
 \ll T\prod_{i<j}G(a_i b_j-a_j b_i),\qquad
 G(v)=\prod_{p\mid v}(1+C_0/p)                                  \tag{3}
$$
for an absolute $C_0$ when the bound on the number of slope primes is fixed. Expand at most six divisor indices. The functions have absolute value at most one before summation, with common period per term at most $D_s^6$. The total discrepancy in using complete means is $O(D_s^{12})$. Take absolute values **after** taking each complete mean and factor by the Chinese remainder theorem, then relax the divisor cutoffs to $p\le D_s$. At a prime away from the slopes a single occurrence has mean zero. Two occurrences on just one form give $1/(p-1)$. For distinct roots a term involving multiple forms costs $O(1/p^2)$ by splitting into roots and nonroots. At a root collision the bound is $O(1/p)$ and is covered by $G$. A slope prime has a nonzero constant for every form whose slope it divides, so its local factor is bounded. Mertens' estimate gives $O(L^b)$ for the other factors, canceled by normalization.

For $d=1$ or a prime up to $X^{1/10}$, $r\in\mathcal P_R$ and $K\asymp X/(Rd)$ we claim
$$
             \sum_{k\asymp K}\beta(Ardk+1)|g_R(dk)|^2\ll K .       \tag{4}
$$
Here and below dyadic ranges may be enlarged by constant factors. For the constant use (3). For $f_R^2$ split $k=k_0+Ml$ and allow all shifts $h$ in $[3H_R,5H_R]$ with $h\equiv1-dk_0\bmod M$ for the primes $dk-h$. There are $U\asymp H_R/M$ shifts and the normalizing factor is $O(1/U)$. Nonprimitive forms in $l$ cannot give primes here since their values exceed the slopes. Equal shifts cost $O(KL^2/U)$ by (3) on the first form. For distinct shifts use $(\log y)1_{y\ {\rm prime}}\ll\beta(y)$ on the relevant range and (3) on $Ardk+1,dk-h,dk-h'$. The determinant factors apart from boundedly many slope primes are
$$
                 G(Arh+1)G(Arh'+1)G(h-h').
$$
Their average is bounded by Hölder. For each cubic moment expand $G^3$ with nonnegative squarefree coefficients bounded by $C_1^{\omega(b)}/b$. Ignoring primes in the slope of the progression costs a bounded factor. For $b\le U$ there are at most $U/b+1$ solutions for one shift with the other fixed. The majorant $\sum_b C_1^{\omega(b)}/b^2$ on squarefree $b$ converges. For $b>U$ and any nonzero argument $v$ the tail is at most
$$
 U^{-1/2}\prod_{p\mid v}(1+C_1/\sqrt p)
 \le U^{-1/2}\exp(O(\sqrt L))=o(1),
$$
since $|v|\le X^{O(1)}$ uniformly for $A\le L^3$, and the distinct primes in increasing order are at least $2,3,4,\ldots$. This proves (4).

The same bound without $\beta$ is [Y, Lemma 9.2], also obtained by dropping the first form from this argument. Thus diagonal terms in the expanded moment cost $O(X\mu)$. For distinct primes $r,s$ in scales $R\le S<R^{300}$, apply Cauchy–Schwarz in the same weight to (4) in the two directions with $m=rsk$. This costs $O(X/(rs))$ per pair. The sum of $1/s$ over this range at fixed $r$ is $O(1)$ by Mertens. These bounds hold on any subset of primes. In particular, for an arbitrary subset of reciprocal mass $\eta$, applying the pair bound without limiting $S$ yields $O(X(\eta+\eta^2))$ in either the weighted or unweighted moment.

## 4. Separated scales

Fix $S\ge R^{300}$, $s\in\mathcal P_S$, $K=X/(RS)$ and write
$$
 u_r(k)=1_{X\le rsk<2X}g_S(rk).
$$
We prove
$$
 \sum_{K/4\le k\le2K}
 \left|\sum_{r\in\mathcal P_R}\beta(Asrk+1)u_r(k)\right|^2
                 \ll KR^2 L^{-10}.                               \tag{5}
$$
The sum on the left includes **all** integers in the range. This permits taking complete averages at odd moduli. Only after this estimate do we restrict to odd $k$ by nonnegativity.

### 4.1. Small denominators

For squarefree $q$ put $c_q(y)=\prod_{p\mid q}(p1_{p\mid y}-1)$. Expand
$$
 \beta(y)=\sum_{q\le D_s^2\ {\rm squarefree}} b_q c_q(y),
 \qquad |b_q|\ll L^{C_2} C_2^{\omega(q)}/q.                       \tag{6}
$$
Indeed $Z_p=-c_p/(p-1)$ and $Z_p^2=1/(p-1)+(p-2)c_p/(p-1)^2$. A prime in $q$ costs $O(1/p)$ and other primes give factors at most $1+1/(p-1)$. For any subsum of (6) the coefficient of $1_{d\mid y}$ after expansion has bound $L^{C_3}C_3^{\omega(d)}$ by summing over multiples of $d$ and using Mertens. All these exponents are independent of the cutoff below.

Fix a large constant $B_1$ and $Q=L^{B_1}$. The part of (5) with $q\le Q$ has any prescribed fixed logarithmic saving. Here are the details of the extension of [Y, Lemmas 10.1–10.2]. For a given $q$ split $r,k$ into residues $\gamma,d$ modulo $qM$. Then the Ramanujan factor is constant of size at most $q$, the prime progression is reduced if nonempty, and the residue in $f_S(rk)$ is the fixed odd class $2\gamma d-1\bmod M$. For these residues form the step function
$$
 G_*(y)=1_{[X/s,2X/s)}(y)
 \left(\frac{\varphi(M)}{H_S}
 \sum_{\substack{p\in[z-4H_S,z-3H_S)\ {\rm prime}\\
           p\equiv2\gamma d-1\bmod M}}\log p-1\right),
 \qquad z=H_S\lfloor y/H_S\rfloor .
$$
It equals $u_r(k)$ at $y=rk$ on the chosen classes. Uniformly for any interval $I$, $\int_I G_*(y)\,dy\ll_J N_S L^{-J}$ for every fixed $J$, since consecutive full blocks give a single prime interval to which Siegel–Walfisz applies and the two partial blocks cost $O(H_S ML)$. The sup norm is $O(ML)$.

For each fixed $J$ and $L^{J+12}\le|\xi|\le X^2$ one has
$$
 \sum_{\substack{R<r\le2R\ {\rm prime}\\r\equiv\gamma\bmod qM}} r^{i\xi}
                 \ll_{J,B_1} R L^{-J}.
$$
This follows from [Y, Lemma 10.1] with modulus $qM\le L^{B_1+1}$. Explicitly, for the truncated Perron integral for the von Mangoldt sum with a character modulo $qM$ take height $L^{J+10}$ around frequency $-\xi$. Throughout the contour shift the absolute heights are between $|\xi|/2$ and $3X^2$. In [Khale, Theorem 1.1](https://arxiv.org/pdf/2210.06457#page=1) the added conductor logarithm is $O_{B_1}(\log L)$, absorbed by $L^{2/3}(\log L)^{1/3}$. The disks of radius $5\epsilon$ centered at $1+2\epsilon+it$, $\epsilon=cL^{-2/3}(\log L)^{-1/3}$ with small $c$, are zero-free and miss the real axis. Partial summation with character period at most $L^{B_1+1}$ still gives polynomial growth in $X$ there. Borel–Carathéodory and Cauchy's estimate as in [Y] give $O(L^2)$ for the logarithmic derivative on the contour. The horizontal and truncation costs are $O(RL^2/L^{J+10})$, the shifted vertical cost $O(R^{1-\epsilon}L^2\log L)$, and $\epsilon\log R\gg L^{7/30}(\log L)^{-1/3}$. Character averaging, removal of proper prime powers and partial summation give the assertion for primes.

For completeness, with Mellin measure $dy/y$ the transform of $G_*$ is $O(L^{-J})$ for any fixed $J$ over any fixed polylogarithmic range by partial integration in the interval bound. Its total squared integral is $O(M^2L^2)$ by Plancherel. Beyond $X^2$ its modulus is $O(N_S ML/(H_S|\xi|))$ by integration on the constant pieces. Plancherel applied to $\sum_{r\equiv\gamma}G_*(ry)$ now gives squared integral $O_{J,B_1}(R^2L^{-J})$ for arbitrary fixed $J$. For each $r$ the step function changes across at most $O(1+N_S/H_S)$ unit intervals. Replacing the continuous integral on the relevant range by a sum over $k$ costs
$$
 O(R^2(1+N_S/H_S)M^2L^2)
$$
in squared discrepancy by Cauchy–Schwarz. This is $O_J(KR^2L^{-J})$ since $N_S=RK$ and $H_S\gg R^3/L^4$. Use $dy\ll K\,dy/y$ there. For fixed residues we may bound the sum of squares over the chosen $k$ by the sum over all $k$ with this fixed function. All costs of summing the classes, coefficients and $q\le Q$ are fixed powers of $L$ once $B_1$ is chosen. This also proves the unweighted version of (5) by using the constant coefficient only.

### 4.2. Large denominators

Let $V_r(k)$ denote the part of (6) with $q>Q$ at $Asrk+1$. For fixed $r,t\in\mathcal P_R$ write $P(k)=V_r(k)V_t(k)$ and let $\overline P$ be its complete periodic mean. We claim, for every fixed $J$,
$$
 \frac1K\sum_{K/4\le k\le2K}(P(k)-\overline P)u_r(k)u_t(k)
                  \ll_J L^{-J}.                                  \tag{7}
$$
The divisor expansion following (6) expresses $P$ as a sum of single residue indicators with odd squarefree moduli $l\le D_s^4$. Indeed $Asrk+1$ is odd, any common divisor of the slope and modulus gives no solutions, and compatible pairs combine by the Chinese remainder theorem. The total absolute coefficient at modulus $l$ is bounded by $L^{C_4}C_4^{\omega(l)}$, since each prime can occur in either or both divisor indices. The normalized squared mean of $P$ on any interval of length comparable to $K$ is $O(L^{C_5})$. For two indicator terms the complete joint mean is at most $1/[l,l']$ with brackets denoting least common multiple. The majorants sum to a polylogarithm by the Euler product with local factors $1+O(1/p)$. Counting incomplete periods adds $O(L^{C_5}D_s^8/K)$.

Replace $P(k)$ by the average of $P(k+Mh)$ over $1\le h\le R$. In the sum change variables. The residue input of $u_r,u_t$ is unchanged. The proportion of changed terms from block boundaries and endpoints is $O(MR^2/H_S+MR/K)$ for each shift. This beats all powers of $1/L$. Cauchy–Schwarz with the squared-mean estimate and $|u_r|\ll ML$ bounds the resulting normalized error by $O_J(L^{-J})$.

The normalized squared mean of this average minus $\overline P$ is
$$
                 \ll L^{C_6}(R^{-1}+D_s^8/K).
$$
For two indicator terms their shifted complete joint mean is $1/[l,l']$ if the shifted residues agree modulo $(l,l')$, zero otherwise. Since $M$ is dyadic, the fraction of shift pairs giving agreement is $1/(l,l')+O(1/R)$ by counting the second shift with the first fixed. The main term cancels the product $1/(ll')$. Sum the error $O(1/(R[l,l']))$ with the same majorants. Interval endpoints have the same $D_s^8/K$ bound, also for the single means in the subtraction. This proves (7).

It remains to control the complete means in aggregate. In $V_r$ factor $q=au$, $a\mid2sr$, $(u,2sr)=1$. Since $c_a(Asrk+1)=\mu_{\rm Mob}(a)$, the combined coefficient of $c_u(Asrk+1)$ is bounded by
$$
 L^{C_7}\frac{C_7^{\omega(u)}}u
            (1_{u>Q/2}+R^{-1}).
$$
Indeed for $u\le Q/2$ the condition $au>Q$ forces a factor $r$ or $s$ in $a$. In a complete joint mean the two remaining indices $u$ must be equal, since any prime occurring just once gives zero. They are now coprime to $2srt$. The mean for equal $u$ is $c_u(r-t)$, by comparing the two local roots at each prime. For all squarefree $u$,
$$
 \sum_{r,t\in\mathcal P_R}|c_u(r-t)|\ll R^2\tau(u)+Ru,
$$
where $\tau$ counts divisors. For unequal indices count integer differences divisible by each $d\mid u$ with weight $d$, and for equal indices use $\varphi(u)\le u$. Thus
$$
 \sum_{r,t\in\mathcal P_R}|\overline P|
              \ll R^2 L^{C_8}(Q^{-1/2}+R^{-1})
$$
by convergence of $\sum C^{\omega(u)}\tau(u)/u^{3/2}$ and Mertens for the diagonal up to $D_s^2$. The exponents here do not depend on $B_1$. Choose $B_1$ large enough to absorb the factor $O(M^2L^2)$ from $u_r u_t$ and save $L^{-10}$. Applying (7) proves (5).

For fixed $s$ the separated contribution to the moment is an inner product over odd $k$ of the sum in (5) with $g_R(sk)$. By Cauchy–Schwarz, (5) and unweighted (4), it costs $O(KR L^{-5})$. Summing over at most $2S$ choices of $s$ and $O(L^2)$ scale pairs gives $O(XL^{-3})$. This finishes (2), using $\beta\gg L$ at primes for the weighted case. All implied constants were uniform over the stated powers $A$.

## 5. Two passes through the divisor set

**First pass.** Use $C=M$. Every $r\in\mathcal P_R$ satisfies $Q(2r)$ without a density theorem. Indeed $g\mid (r-1)/2$ in [Y, (2.2)], so [Y, Lemma 3.1(i)] gives a skew conference matrix at $(r-1)/2$. Adding the identity gives a real Hadamard matrix of that order. Apply the finite [F2, Proposition 9] at $P=r$.

Outside $O(\mathcal X/\mu)$ targets the number of divisors is at least $\mu/2$ and the absolute value of the inner sum in (2) is at most $\mu/8$. Thus the average of $f_R(m/r)$ over the available divisors is at least $3/4$. Some divisor gives a value at least $1/2$. The gap lemma excludes at most $O(XL^{-3/2+o(1)})$ additional targets even before the prime restriction. For the rest apply the finite theorem. We have proved both block assertions with relative error
$$
             O(1/\mu)=(\log L)^{-1+o(1)}.
$$
For prime targets $P\le x$, discard $2^\nu>(\log x)^2$ at cost $O(x/(\log x)^2)$ by divisibility of $P-1$ by a common power of two. Discard $m\le\sqrt x$ on the other levels at cost $O(\sqrt x\log\log x)$. Now $L\asymp\log x$, $A=2^\nu\le L^3$ and all dyadic block lengths summed over $\nu$ total $O(x)$. This gives $O((x/\log x)(\log\log x)^{-1+o(1)})$ prime exceptions in the first pass.

**Supplying more fillers.** If $r\equiv1\bmod8$ is a prime successful in the first pass, write $r-1=2^\nu m_0$. A single switch on $H(8m_0)$ suffices to give $Q(4m_0)$. Indeed normalize each first-switch pair on both axes by a signed basis so the two skew permutations are repeated copies of the same quarter turn. The intertwinement makes every cell a rotation cell as in [F2, Lemma 7]. Tensor with the Walsh matrix of order $2^{\nu-3}$ to obtain $Q((r-1)/2)$, and use [F2, Proposition 9] again. This proves $Q(2r)$ with the first-pass error among primes $r\equiv1\bmod8$.

**Second pass.** Use $C=8$, so $\mu\asymp\log L$. Exclude from the divisor set the primes failing the first-pass filler supply just proved. Their reciprocal sum $\eta$ on this grid satisfies
$$
 \eta\ll(\log L)^{o(1)}.
$$
Indeed throughout the grid $\log\log r$ is between $(9/10)\log L$ and $\log L$ up to bounded endpoint errors. By partial summation the first-pass bound costs at most $(\log L)^{-1+o(1)}$ times $O(\log L)$, including the endpoints.

An arbitrary deletion could destroy cancellation in the separated estimate. We apply (2) **before deletion**. By the last bound of §3 the deleted part alone has second moment $O(\mathcal X(\eta+\eta^2))$ on the sample, using $\beta\gg L$ for primes. This is $O(\mathcal X\mu)$ since $\eta\ll(\log L)^{o(1)}$. The squared triangle inequality therefore gives (2) on the retained set as well. Its reciprocal mass is $\mu'=\mu-\eta\sim\mu$. Use the divisor count of §2 directly on that subset. Outside $O(\mathcal X/\mu)$ exceptions the retained count is at least $\mu'/2$ and the retained centered sum is at most $\mu'/8$ in absolute value. Repeat the gap lemma, the finite theorem and the dyadic summation. For the integer sample discard $m\le\sqrt x$ and sum directly over the remaining blocks.

This proves the stated two-switch bounds. The three real prime orders follow by the three sizes of the conference transfer in [190, §4]. The first pass needed only the finite skew conference and prime transfer, so this use of the prime conclusion to improve the supply of fillers is noncircular. $\square$

## Reliability and distinction from the faster bound

The two proofs share [189, §§2–7] and the six-dimensional construction and adaptive divisor argument in [190, §§2–3]. The present proof uses no assertion on zeros beyond the cited classical zero-free region at large imaginary part. It has an additional weighted second-moment argument. The faster exponent $1/4$ in [190] uses (G) and does not require that weighted argument. The earlier exponent $3/16$ in [189] requires neither the six-dimensional construction nor the adaptive choice of modulus. These are paper proofs, with no claim of machine verification.
