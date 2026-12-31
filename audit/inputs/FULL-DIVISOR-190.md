# Recovering the full divisor exponent for real order $16P$

31 December 2026 UTC · Local proof manuscript · Project 5B

This note strengthens [189](SIXTEEN-189.md). Its references [Y], [F1], [F2] and notation are used here. The argument only needs the dyadic nonvanishing hypothesis (G) of [F1]. All applications of a character mean square are at a power of two.

**Theorem.** Put $\delta(x)=(\log\log x/\log x)^{1/4}$. Under (G), for all but
$$
                 O\left(\frac{x}{\log x}\delta(x)\right)
$$
odd primes $P\le x$, write $P-1=2^\nu m$ with $m$ odd. There exists a real Hadamard matrix at $8m$ with two anticommuting switches as in [189, (1)]. The same primes admit real Hadamard matrices at the following orders.

| Condition | Real order |
|---|---:|
| $\nu=1$ | $16P$ |
| $\nu=2$ | $8P$ |
| $\nu\ge3$ | $4P$ |

In particular **almost every prime admits real order $16P$**. For odd integers $m\le x$ the two-switch statement at $8m$ has $O(x\delta(x))$ exceptions.

The improvement from $3/16$ to $1/4$ uses every class of the filling prime $r\equiv1\bmod8$ apart from a set of finite reciprocal sum. We introduce a second, much smaller prime $\lambda$ dividing the gap $k=n-p$. Its choice can depend on a short interval and a dyadic residue class. The point is that for a forbidden three-square gap, removing a prime $5\bmod8$ from it restores three-square representability. We then put the prime back into the matrix.

## 1. What changing the power of two alone achieves

For odd $m=nr$, $r\equiv1\bmod8$, the gap is $1-n\bmod M$ with $M$ a large power of two. Among the lifts of $n\equiv1\bmod8$ to modulus 128, the valuations $3,4,5$ of $1-n$ give respectively 8, 3 and 2 guaranteed good classes, excluding one bad class at valuation four. Thus 13 of 16 can be retained. In the limit the bad fraction in this class is
$$
   \frac14\sum_{a\ge2}2^{2-2a}=\frac1{12}.
$$
Here $2^{2-2a}$ is the probability of valuation $2a$ given divisibility by eight. At $n\equiv5\bmod8$ exactly one of four classes is bad already modulo 32. Every lift of that class remains bad. This limits the uniform exponent of this particular prime-divisor selection with a mandatory three-square gap to $(1/4)(3/4)=3/16$. It is a restriction of the test alone.

## 2. A six-dimensional construction for the missing gaps

Consider the hypotheses of [189, §3] with the three-square condition replaced by
$$
 k=4^a(8b+7),\quad a\ge1,\qquad \lambda\mid k,\quad
 \lambda\equiv5\bmod8\text{ prime}.
$$
We will state the offset size condition explicitly. Since $\lambda^{-1}\equiv5\bmod8$, the odd part of $k/\lambda$ is $3\bmod8$. By the three-square theorem and reduction modulo four, and by the two-square theorem for $\lambda$, write
$$
 \lambda=\alpha^2+\beta^2,\qquad k/\lambda=x^2+y^2+4z^2,
 \qquad x,y\text{ even}.
$$
All variables may be taken nonnegative. Use Young's symmetric square factors $P_i$ on five distinct coordinates indexed by $\alpha,\beta,x,y,z$, even when two numerical values agree. Write their odd orders as $b_i$ with $b(0)=1$. Set $b_*=\max(b_x,b_y,b_z)$ and assume
$$
                       6 b_\alpha b_\beta b_*\le j.                 \tag{1}
$$

Let $A$ be the three-by-three all-ones matrix minus the identity and put
$$
 B_0=\begin{pmatrix}0&1&-1\\-1&0&1\\1&-1&0\end{pmatrix},\quad
 K_1=\begin{pmatrix}0&I_3\\I_3&0\end{pmatrix},\quad
 K_2=\begin{pmatrix}A&B_0\\-B_0&-A\end{pmatrix}.
$$
The matrices $I_6,K_1,K_2$ have disjoint supports partitioning the square. Both $K_i$ are symmetric, $K_1^2=I$, $K_2^2=4I$ and $K_1K_2=-K_2K_1$. Indeed $AB_0=B_0A=-B_0$, $A^2=\mathbf1\mathbf1^t+I$ and $B_0^2=\mathbf1\mathbf1^t-3I$.

Suppress identities on unused coordinates and define
$$
 X_0=I_6 P_x,\qquad Y_0=K_1P_y+K_2P_z,\qquad
 D_0=P_\alpha X_0-P_\beta Y_0,\qquad
 D_1=P_\beta X_0+P_\alpha Y_0 .
$$
The six-dimensional factor and the five odd coordinates are tensor factors. Disjointness shows the entries are $0,\pm1$. The two $D_i$ are symmetric and commute, since $X_0,Y_0$ commute with one another and with both multiplier factors. Anticommutation gives $Y_0^2=(y^2+4z^2)I$. Hence
$$
                  D_0^2+D_1^2=(\alpha^2+\beta^2)(X_0^2+Y_0^2)=kI.
$$
The order is $2d$ with $d=3b_\alpha b_\beta b_xb_yb_z$ odd. By (1), $d\le j b_*^2/2=O(L^3)$. The row weights are
$$
 a_0=\alpha^2x^2+\beta^2(y^2+4z^2),\qquad
 c_0=\beta^2x^2+\alpha^2(y^2+4z^2).
$$
Both are even, as is $t=k/2$. In [189] use these as $a,c$.

**Verification of the label conditions.** Use the halves $0,1,2$ and $3,4,5$ of the six-dimensional index $h$ for the bit. For channel coordinates $s_i$ in their natural ranges starting at zero take the offset
$$
 \big((h b_\alpha+s_\alpha)b_\beta+s_\beta\big)b_*+
          [s_x+s_y+s_z]_{b_*}.
$$
It is independent of tag, and lies in an interval of length at most $j$. Translate the physical position modulo the group length in pairs as in [189, §3.2].

* At fixed destination tag and $h$, exactly one of the three block supports is relevant. At most one small coordinate ($\alpha$ or $\beta$) and one large coordinate ($x,y$ or $z$) vary, and the offset distinguishes all resulting destinations. Each permitted channel edge has a unique physical source position for any prescribed target position. This gives the required label distinctness and the column counts $da_0,dc_0$ from each bit and specified tag.
* Simultaneous hits of two mate labels must have equal offsets by (1). Thus $h$ and both small destination coordinates agree. For the same $h$ the two tag options use different small factors, forcing both small coordinates to stay unchanged. Their factors must hit diagonally. The same large factor is used in both tags, and the sum modulo $b_*$ forces the same destination in that coordinate. For each source $h$ and fixed eligible small coordinates the number of large-coordinate choices over all large sources and destinations is
$$
 b_x b_y b_z(x^2+y^2+4z^2).
$$
There is one block of each of the first two types and four of the third in that row. This count is even. It proves precisely the simultaneous-hit parity $t\bmod2$.
* The support is symmetric in source and destination. Within each bit the two diagonal blocks have identical unsigned support after translating $h$ by three, and that change adds a constant offset absorbed into the physical position. Thus $R_1=R_0^t$ by transposing the cross-bit terms. Simultaneous tag reversal preserves both tables.

These are all three incidence facts of [189, §3.2]. Since $D_0,D_1$ are symmetric and commute, the second weighing matrix and both signed switches in [189, §3.1] work unchanged. The first matrices need just the same odd $d$ and the specified weights. The ordinary correction, exceptional correction, width estimate, equivariant matching and fill in [189, §§4–7] therefore give the same finite theorem under (1).

## 3. The enlarged cofactor test

Let $\Lambda=\log X$ and use [189, §8] with the narrower dyadic grid and shorter intervals
$$
 \Lambda^{20000}\le R,\quad 2R\le X^{1/10},\quad
 N=X/R,\quad Y=R^{1/100},\quad H=\lfloor Y/\Lambda^{16}\rfloor,
 \quad W=\Lambda^{10}.
$$
Thus $Y\ge\Lambda^{200}$, $H\gg\Lambda^{184}$. Keep the dyadic packet modulus $M$, and put $\Phi=\varphi(M)\le\Lambda$ for large $X$. For $n\in[N/2,2N]$ let $s=H\lfloor n/H\rfloor$, $I_s=[s-4H,s-3H)$.

**Cofactor lemma.** Apart from $O(N\Lambda^{-5})$ integers $n$ in this range there are primes $p,e,\lambda$ satisfying
$$
 p\in I_s,\quad Y<e\le2Y,\quad Me\mid 2n-1-p,\quad
 W<\lambda\le2W,\quad \lambda\equiv5\bmod8,\quad p\equiv n\bmod\lambda .
                                                               \tag{2}
$$
Constants are uniform in $R$.

**Dyadic classes.** By [F1, Proposition 2 and §5.1], outside $O(N\Phi^3\Lambda^{10}/H)$ integers the primes in $I_s$ congruent to $2n-1\bmod M$ have log-weight at least $H/(2\Phi)$. Indeed one deficient block for one reduced class forces an error at least $H/(4\Phi)$ on a disjoint interval of starts of length $H/\Lambda^4$. Apply the mean square $O(NH\Lambda^6)$ and sum over classes, counting $H$ possible integers per block. The endpoint loss is $O((1+H/\Lambda^4)\Lambda)=o(H/\Phi)$. The resulting exception count is $O(N\Lambda^{-171})$.

**Choosing an odd prime within a block.** Fix a block and a reduced dyadic class for $p$ of log-weight $T\ge H/(2\Phi)$. Let $T_{\lambda,b}$ be the weight also in residue $b\bmod\lambda$. Then
$$
 \sum_{\substack{W<\lambda\le2W\\\lambda\equiv5\bmod8\ {\rm prime}}}
 \lambda\sum_{b\bmod\lambda}|T_{\lambda,b}-T/\lambda|^2
                 \ll H\Lambda T.                               \tag{3}
$$
For a direct proof, put the weights on an interval of $H$ consecutive integers translated to start at zero, and let $S(\theta)$ be their exponential sum. Orthogonality gives the left side as the sum of $|S(l/\lambda)|^2$ over $1\le l<\lambda$. These points on the circle have spacing at least $1/(4W^2)$. Center disjoint intervals of length $1/H$ there. At each center bound $|S|^2$ by the average on its interval plus the integral of $2|SS'|$. Summing, Parseval and Cauchy–Schwarz bound the result by a constant times $H$ times the sum of squared weights, at most $O(H\Lambda T)$.

If a fraction $\epsilon_\lambda$ of residues have weight below $T/(2\lambda)$, their contribution for that prime to (3) is at least $\epsilon_\lambda T^2/4$. By the prime number theorem modulo eight there are $\gg W/\log W$ available primes. One of them has
$$
 \epsilon_\lambda\ll \Phi\Lambda\log W/W\ll\Lambda^{-8}\log\Lambda.
$$
Choose one for this block and dyadic class. At most $O(\epsilon_\lambda H+W)$ integers in the block occupy deficient residues. Even summing over all $\Phi$ dyadic classes and $O(N/H)$ blocks gives $O(N\Lambda^{-6})$. Otherwise for the assigned $\lambda$ and $b=n\bmod\lambda$ the doubly restricted weight is at least $H/(4\Phi\lambda)$.

**Restoring the divisor $e$.** We must retain this choice after imposing the remaining divisibility. Let $\mathcal E$ consist of the primes in $(Y,2Y]$ and let $\rho=\sum_{e\in\mathcal E}1/e\asymp1/\log Y$. For a *fixed* $\lambda,b$ put
$$
 f_{\lambda,b}(n)=\frac{\Phi}{H}
 \sum_{\substack{p\in I_s\ {\rm prime}\\p\equiv2n-1\bmod M\\p\equiv b\bmod\lambda}}\log p .
$$
Define $F_{\lambda,b}$ by inserting the factor $\rho^{-1}\sum_{e\in\mathcal E}1_{e\mid2n-1-p}$ inside the sum. The replacement estimate of [Y, Lemma 9.1] in the form [F1, §5.2] gives
$$
 \frac1N\sum_{N/2\le n\le2N}|F_{\lambda,b}(n)-f_{\lambda,b}(n)|^2
 \ll\frac{\Phi^2\Lambda^2Y}{\rho^2 H^{3/2}}\ll\Lambda^{-70}.       \tag{4}
$$

Here are details ensuring uniformity in the extra restriction. On the cyclic group of length $8H$ put the log-weights of the primes $p=s+i$ with $-4H\le i<-3H$ and $p\equiv b\bmod\lambda$ into a function $A_s(i)$. On $2H\le l<7H$ put
$$
 \Delta_s(l)=1_{M\mid s+l}\sum_{e\in\mathcal E}
                      (1_{e\mid s+l}-1/e),
$$
using zero elsewhere in both functions. At $2(n-s)-1$ the ordinary unnormalized convolution is $(H\rho/\Phi)(F_{\lambda,b}-f_{\lambda,b})$. There is no wrap ambiguity since $2(n-s)-1-i$ lies in the displayed range.

At any fixed frequency of the unnormalized transform, fix $s/H\bmod M$. The dyadic indicator is now fixed. Each prime $e$ contributes a mean-zero periodic function of the successive block index of period $e$, since $(HM,e)=1$. Its magnitude is at most two since $5H<e$. In the fourth power of the absolute value, any tuple with a singleton prime has mean zero over its joint period by the Chinese remainder theorem. There are $O(Y^2)$ remaining tuples, and the total incomplete-period error in the average is $O(Y^8 HM/N)=o(1)$, using $Y\le X^{1/1000}$ and $N\ge X^{9/10}$. Thus the average fourth power per frequency is $O(Y^2)$. Summing over frequencies before taking the square root gives an average of $O(Y\sqrt H)$ for the maximum squared transform. Parseval bounds the squared convolution sum on one block by $O(H\Lambda^2)$ times that maximum. This uses only the squared norm of $A_s$, so the additional restriction on $p$ incurs no loss. Summing the blocks gives the first bound in (4). The second uses $\Phi,\rho^{-1}\ll\Lambda$, $H\gg Y/\Lambda^{16}$ and $\sqrt Y\ge\Lambda^{100}$.

For the assigned class we have $f_{\lambda,b}\ge1/(4\lambda)\ge1/(8W)$. Failure of (2) forces $F_{\lambda,b}=0$. Sum (4) over **all** $O(W^2)$ choices of $\lambda,b$, allowing another factor $64W^2$ from the threshold. The exceptional count is $O(NW^4\Lambda^{-70})=O(N\Lambda^{-30})$. Thus the adaptive choice does not require a mean square for changing residue classes. Together the three bounds prove the cofactor lemma.

## 4. Assembly and rate

For odd $n$ satisfying (2) take $k=n-p$, $u=k-1$, $L=De$ and $w=2n-1-p$. The conditions on $u,w,p$ are as in [189, §8] with $3H\le u\le5H-2$ and $L/u\ge D\Lambda^{16}/5$. In particular the hypotheses of Young's construction and the padding inequality $CB^3L^{14}<r$ hold. If $k$ is a sum of three squares use [189] directly. Otherwise $k$ is even so its forbidden form has $a\ge1$, and (2) provides the prime needed in §2.

Check (1) uniformly. By [Y, Lemma 4.1],
$$
 b_\alpha b_\beta\ll\lambda^2(1+\log\lambda)^2,\qquad
 b_*\ll (k/\lambda)(1+\log k).
$$
These bounds also cover zero factors. Thus
$$
 6b_\alpha b_\beta b_*\ll k\Lambda^{11}(1+\log\Lambda)^2=o(L),
$$
where $k\asymp H$, $\lambda\le2\Lambda^{10}$ and $\log k\ll\Lambda$. Since $j=L/2-u$, (1) holds. This verifies that shortening the interval has paid for the extra coordinate offsets.

Take the fixed divisor set $\mathcal T$ of primes $r\equiv1\bmod8$ with $Q(2r)$ in the new grid, independently of the residue of $m$. As in [189, §8] the lost reciprocal sum is bounded by [F2, Theorems 1–2]. By partial summation over the single progression modulo eight,
$$
 \sum_{r\in\mathcal T}\frac1{r-1}\ \ge\
 \sum_{r\in\mathcal T}\frac1r
 \ \ge\ \frac14(\log\Lambda-\log\log\Lambda)-O(1).
$$
Increasing the fixed power in the lower cutoff changes only the constant. The new grid is a subset of the extended grid in [F1, §9.2], so its equation (10) applies. The upper bound for the prime sample avoiding $\mathcal T$ is $O((X/\Lambda)\delta(X))$, uniformly in $2^\nu\le\Lambda^3$. For the integer sample the arithmetic large sieve in [189, §8] gives $O(X\delta(X))$. The cofactor lemma costs $O(X\Lambda^{-4})$ bad pairs after summing $O((X/R)\Lambda^{-5})$ over the primes at each of $O(\Lambda)$ scales. The dyadic summation and truncation of $\nu$ in [189, §8] now prove both two-switch assertions with exponent $1/4$.

For the real prime conclusion the same conference proof as [189, Lemma 1] works for block sizes $s=1,2,4$ whenever the input at $s(P-1)$ has an admissible two-sided transform with order-$s$ Hadamard blocks and divisor $s$. Indeed the intermediate Gram is $sP I$, there are $2sP$ labels of width two, and the final real order is $4sP$. For $\nu=1$ use both switches at $8m=4(P-1)$. For $\nu=2$ use the first paired transform at $8m=2(P-1)$. For $\nu\ge3$ tensor by the Walsh matrix of order $2^{\nu-3}$ to obtain $H(P-1)$ and use scalar blocks. This derives every row from the same successful odd part. Invoking just the earlier $3/16$ exception bound for the upper prime classes would lose the new rate. $\square$

## Scope

This argument recovers the exponent available from the entire prime progression $1\bmod8$ in the divisor sieve. It makes no optimality claim among other methods or divisor sets. The exponent improvement is relative to [189]. The [Hadamard Lab preprint, Theorem 1.2](sources/lab-187.pdf) already reports exponent $1/4$ for the real multipliers $4,8,32$ in these three prime classes. The distinguishing order here is real $16P$ in the last remaining class $P\equiv3\bmod4$. All conclusions concern existence with a specified exceptional count. Neither all-prime real $4P$ nor positive density for real $4m$ on odd integers follows.
