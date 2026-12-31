# Real Hadamard matrices of order $16P$ for almost all primes

31 December 2026 UTC · Project 5B · Local manuscript for review

## Abstract

For all but $O(x/(\log x\log\log x))$ primes $P\le x$ there is a real Hadamard matrix of order $16P$. Under Dirichlet nonvanishing to the right of the critical line for power-of-two moduli the exceptional set is $O((x/\log x)(\log\log x/\log x)^{1/4})$. We preserve two anticommuting signed symmetries in Young's construction of Hadamard matrices. They support two successive Walsh transformations and an order-four conference lift. A six-dimensional matrix construction handles gaps forbidden by the three-square theorem when the gap has a suitable prime divisor. We select this divisor separately in each populated short interval. A weighted second moment transfers the construction to the odd parts of prime predecessors.

## 1. Results

Write $H(s)$ for the existence of a real sign matrix $H$ of order $s$ with $HH^t=sI$. Superscript $t$ denotes transpose. We say the matrix has **two switches** if signed permutation matrices satisfy
$$
 S_i H=HT_i,\qquad S_i^2=T_i^2=-I\quad(i=1,2),\qquad
 S_1S_2=-S_2S_1,\qquad T_1T_2=-T_2T_1.                 \tag{1}
$$

**Theorem 1.** Put $\delta(x)=1/\log\log x$. For each odd prime $P$ write $P-1=2^\nu m$ with $m$ odd. For all but $O((x/\log x)\delta(x))$ such primes $P\le x$, a real Hadamard matrix of order $8m$ exists with (1), and the following real Hadamard orders hold for those same primes.

| Condition | Order |
|---|---:|
| $P\equiv3\bmod4$ | $16P$ |
| $P\equiv5\bmod8$ | $8P$ |
| $P\equiv1\bmod8$ | $4P$ |

In particular $H(16P)$ holds for almost all primes by doubling in the latter two classes. Among odd integers $m\le x$ there are $O(x\delta(x))$ exceptions to the assertion at $8m$ with (1).

**Theorem 2.** Under (G) of [F1], all these conclusions hold with
$$
                  \delta(x)=(\log\log x/\log x)^{1/4}.
$$
Here (G) means nonvanishing on $\Re s>1/2$ of Dirichlet $L$-functions of power-of-two modulus, including imprimitive characters, away from the pole at one. We state this input explicitly to separate the two arguments.

### Background and inputs

* [Y] C. Young, [Almost all multiples of eight are Hadamard orders](https://hexagonmath.org/pdf/2612.10047v1), §§2–11. [Local PDF](sources/Young-2612.10047v1.pdf).
* [F1] P. Farrell, [Hadamard orders $4P$ for almost all primes $P$ congruent to 1 modulo 8 via Young's construction](https://hexagonmath.org/pdf/2612.11821v1), §§3–5 and 9. [Local PDF](sources/2612.11821v1.pdf).
* [F2] P. Farrell, [Quaternary Hadamard orders $4m$ for almost all odd $m$](https://hexagonmath.org/pdf/2612.12647v2), Lemma 7 and Proposition 9. [Local PDF](sources/2612.12647v2.pdf).
* [K] J. Kline, [A Hadamard matrix of order 4792](https://doi.org/10.5281/zenodo.24597897), for the antecedent paired conference lift.
* [HL] Hadamard Lab, [Quaternary Hadamard matrices at almost all multiples of four](https://github.com/hadamard-matrix-notes/hadamard/blob/569a714050d8bc02ae95cb0a46d81c3202256f4a/research/BH4m.pdf), Theorem 1.2, for comparison.
* [Kh] T. Khale, [An explicit Vinogradov–Korobov zero-free region for Dirichlet $L$-functions](https://arxiv.org/pdf/2210.06457#page=1), Theorem 1.1.

Young gives real order $8m$ for almost all integers. The prime predecessor sample is too sparse for this alone to control its exceptions. For primes the preprints [F2] and [HL] give the real multipliers $32,8,4$ in the three rows above. In the first row their fourth-root order $16P$ yields real $32P$. The improved real multiplier in that row is the focus of this paper. The claims here concern a sparse family of orders and leave the density question at $4m$ with $m$ odd unresolved.

Write $Q(s)$ for existence of a fourth-root Hadamard matrix of order $s$. We use [F2] for the finite implications relating $Q(s)$ to real rotation cells and giving $Q(2r)$ from $Q((r-1)/2)$ at a prime $r\equiv1\bmod4$. Short-interval distribution assumptions enter only in the proof of Theorem 2. The proof of Theorem 1 uses classical unconditional estimates, including Siegel–Walfisz and Bombieri–Vinogradov. We make no assertion about effective thresholds.

### Plan of proof

Section 2 gives the final lift. Sections 3–7 construct its input for gaps that are sums of three squares. The two switches act on a row pattern by interchanging tags and interchanging sides. A correction must therefore be realized together with three translates. Dividing pattern counts by four is generally impossible. Section 5 splits the mixed incidence matrix first. Section 6 changes the representatives of the exceptional counts to remove their remaining pair parities.

Sections 8–9 handle the other gaps by introducing an odd prime divisor in the gap. Sections 10–13 prove the shifted-prime estimate without (G) and complete Theorem 1. Section 14 proves Theorem 2 using the short-interval estimate of [F1]. It uses the same prime transfer and final summation, and bypasses the weighted second moment.

## 2. From two switches to the prime order

**Lemma 1.** If $P$ is an odd prime and $H$ of order $s=4(P-1)$ satisfies (1), then $H(16P)$ holds.

**Proof.** Forgetting signs on each axis, the two switches generate a free action of the Klein four group. They commute as permutations and each of the two generators and their product squares to $-I$ before signs are forgotten, ruling out a fixed coordinate. Order the orbits consecutively.

Write $F=\left(\begin{smallmatrix}1&1\\1&-1\end{smallmatrix}\right)$. On the pairs of the first switch, the two-by-two cells intertwine signed quarter turns. Thus the two rows of a cell are $(a,b)$ and $\pm(-b,a)$ with $a,b\in\{\pm1\}$. For any such cell $C$, $FCF/2$ is a sign matrix, since $CF/2$ is a signed permutation. Apply $F/\sqrt2$ on the two axes on these pairs. Each second switch acts between distinct first pairs by two-by-two signed permutation blocks. Conjugating such a block by $F/\sqrt2$ again gives a signed permutation, as is seen on a swap and a one-coordinate negation. The transformed second switches therefore still intertwine and square to $-I$. Apply the paired transform again on their pairs.

Each second pair draws one coordinate from each first pair in its four-point orbit. Thus the product of the two normalized transforms on each axis is an order-four Hadamard matrix divided by two on each orbit. In particular there are block diagonal $L_*,R_*$ with order-four Hadamard blocks for which $L_*HR_*/4$ consists of signs. The blocks may vary, since we use only their full supports and Gram matrices.

Form
$$
 Z=\begin{pmatrix}
 H & L_*^t\\
 R_*^t & -R_*^t H^t L_*^t/4
 \end{pmatrix}.
$$
Its row Gram is $(s+4)I=4PI$, with cross block $HR_*-L_*^tL_*HR_*/4=0$. The lower right block is the negative transpose of the transformed sign matrix.

For clarity, here is the complete last step. Take two disjoint sets of $P-1$ ordinary points and two shared extra points $e,f$. Give each point four labels. The two column halves of $Z$ have one column per ordinary label on their respective sides. For each side add in direct sum a Paley conference of order $P+1$ tensored with $F\otimes F$, on that side and the two extras. Either conference type works, since we use only the zero diagonal, sign entries off the diagonal and $CC^t=PI$. Each summand has weight $4P$. Each of the $8P$ labels now occurs on two columns. Every row meets each label at most once.

Four conference rows omit each specified ordinary point on their side, seeing the rest of the side and both extras. They pair with the four rows of $Z$ that see that point and all ordinary points on the other side. The conference rows omitting $e$ on one side pair with those omitting $f$ on the other, in both directions. Each pair has complementary labels, hence disjoint column supports. Replace every row pair by its sum and difference. This doubles the weight to $8P$ and gives one hit per label per row. Right multiplication by $F$ within every label fills the entries by signs and doubles the weight again. The order is $2s+8(P+1)=16P$. $\square$

**Corollary.** If the odd part $m$ of $P-1$ admits $H(8m)$ with (1), then the corresponding entry of the table in Theorem 1 holds.

**Proof.** The construction of $Z$ and its surrounding conference matrices works for block sizes $s_0=1,2,4$ if the input has order $s_0(P-1)$ and a two-sided transform with order-$s_0$ Hadamard blocks, divided by $s_0$, giving signs. The intermediate weight is $s_0P$, there are $2s_0P$ labels with two columns each and the final real order is $4s_0P$. At $\nu=1$ use Lemma 1. At $\nu=2$, $8m=2(P-1)$ and just the first switch yields the transform of size two. At $\nu\ge3$ tensor with the Walsh matrix of order $2^{\nu-3}$ to obtain $H(P-1)$ and take scalar blocks. $\square$

## 3. Finite setup

We use packets as in [Y, §2]. A packet of length $l$ and order $B$ is a matrix polynomial $P(z)=\sum_{i=0}^{l-1}P_i z^i$ with $P(z)P(z^{-1})^t=P(z^{-1})^tP(z)=2lI_B$. There are two equally sized index colors. Each row of each coefficient has one sign in each column color, and each column has one sign in each row color, with all remaining entries zero. Use the packet hypotheses of [Y, §2] with a common dyadic order $B\ge8$ through the required lengths, and write
$$
 g=16^{6B},\quad G=64g,\quad D=2gG,\quad M=Dg.
$$
Use [Y, Theorem 2.1] with $L=De$ for odd $e$, $w=qL$ with $q>0$ divisible by $g$, and odd $u$ sufficiently large. Assume packets through $w$ as supplied by the ambient bound in that theorem. Set
$$
 n=w-u,\quad v=L-u,\quad p=w-2u-1,\quad k=u+1=2t,\quad
 \ell=L/2,\quad j=\ell-u,\quad v=\ell+j .
$$
Throughout §§3–7 the scalar $t$ means $k/2$, whereas a superscript $t$ on a matrix denotes transpose. We write $p+1$ explicitly for the side size called $a$ by Young, reserving $a,c$ for the two sparse weights. The omission table $Z$ of §5 is local to that section and distinct from the matrix in Lemma 1. The correction arrays $h$ in §§5 and 6 live on different groups and are chosen separately.

Require $p$ prime, $\min(u,v)\ge8gG^2$, $L\ge100k$ and $L\ge u(\log u)^3$. We additionally require that $k$ be a sum of three squares.

A weighing matrix of weight $n$ is a square matrix $W$ over $\{0,\pm1\}$ with $WW^t=nI$. A labelled matrix before folding has $2n$ column labels of common multiplicity called the width. Every row meets $n$ distinct labels, its pattern. A balanced collection has equal counts of every pattern and its complement. Direct sums with common labels add widths.

**Lemma 2 (finite construction).** With these hypotheses there is a balanced labelled matrix of width $4d'$ with $d'$ odd, $d'\ll B^2L^{14}$, and signed permutations satisfying (1) with this matrix in place of $H$. On column labels the switches induce respectively the tag reversal $\sigma$ and the side exchange $\tau$ of §3.1. The latter fixes the shared labels $E$ pointwise. The label orbits outside $E$ have size four, and those in $E$ have size two. For any prime $r\ge C B^3 L^{14}$ with $Q(2r)$ we obtain $H(8nr)$ with (1), where $C$ is an absolute constant.

### 3.1. The two actions

Denote the two disjoint sides of [Y, §4.1] by $A,A'$ of size $p+1$ and the shared set by $E$ of size $2u$. Split each side into $q-1$ ordinary groups of size $L$ and an exceptional group $A_0,A'_0$ of size $2j$. Adjoining $E$ on both sides completes each exceptional group to size $L$. Match the sides position by position. All groups use pairs of positions tagged 0 and 1, with aligned tags on $E$. Let $\sigma$ flip every tag and $\tau$ exchange the sides, fixing $E$ pointwise. They commute. The unsigned column actions of the two switches will induce $\sigma,\tau$ respectively.

Represent $k=x^2+y^2+z^2$ with $x,y$ odd and $z$ even when $k\equiv2\bmod4$, and all even otherwise. The choices follow by reducing squares modulo four. As in [F2, §2] use Young's four slots $(x,y,0,z)$. Use the symmetric square-weight factors $P_x,P_y,P_z$ of [Y, Lemma 4.1], acting on separate coordinates, with factor $[0]$ of order one for a zero. Write $d$ for the product of their odd orders and $b_*$ for the largest. Then $2b_*\le j$ for large $u$ and $d\ll L^3$, since each order is $O(1+u\log u)$. Put
$$
 a=x^2,\qquad c=y^2+z^2,\qquad a+c=k,\qquad a\equiv c\equiv t\pmod2 .
$$

Start with $2d$ copies of [Y, §4.2] and one matrix of [Y, §4.4] with $2d$ channels, of total width $4d$. We recall the actions explicitly.

* Write $P_0=C_q\otimes H_\ell\otimes F+I_q\otimes T_\ell\otimes F$ with the skew conference, symmetric Hadamard matrix and skew weighing matrix from [Y, Lemma 3.1]. The summands have disjoint supports and anticommute. Their weights are $(q-1)L$ and $L-k$, totaling $n-1$. The first matrix is $\left(\begin{smallmatrix}P_0&I\\I&P_0\end{smallmatrix}\right)$ since $P_0$ is skew. On its final tag factor $J=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$ anticommutes with $F$, hence its extension $J_0$ anticommutes with $P_0$. Use $S_1=\operatorname{diag}(J_0,-J_0)$ and $T_1=-S_1$. Pair the copies. For both $S_2,T_2$ use $J$ on a copy pair times the interchange of the two halves within a copy. That interchange commutes with the first matrix and anticommutes with the sign pattern of the first switch. Its label action is $\tau$, including on the aligned shared labels.
* In the second matrix let $J_p$ be the skew Paley permutation anticommuting with the symmetric conference $C_p$ of [Y, §4.4]. With identities understood on unused coordinates put
$$
 D_0=\begin{pmatrix}P_x&0\\0&P_x\end{pmatrix},\qquad
 D_1=\begin{pmatrix}P_y&P_z\\P_z&-P_y\end{pmatrix},\quad
 U=C_p\otimes I_{2d},\quad V=I\otimes D_0+J_p\otimes D_1 .
$$
The symmetric channel matrices commute and $D_0^2+D_1^2=kI$. Thus the block $V'$ of [Y, §4.4] equals $V$ because it transposes only the channel matrices. The full transpose is $V^t=I\otimes D_0-J_p\otimes D_1$, which need not equal $V$. Thus $VV^t=V^tV=kI$, $UV^t=VU$, and the matrix $\left(\begin{smallmatrix}U&V\\V&-U\end{smallmatrix}\right)$ has weight $n=p+k$. For the first switch use the same diagonal formula with $J_0=J_p\otimes I_{2d}$. It anticommutes with $U$ and commutes with $V$. For the second use $S_2=J\otimes I$, $T_2=-S_2$ on the two halves. Direct block multiplication verifies (1). Use identical labels on corresponding channels of the two sides.

The two halves of each first matrix have labels $A\cup E,A'\cup E$ respectively, aligned at corresponding positions. The dense block misses its own pair, so an identity entry on a shared label never duplicates a hit. Across the first matrices there are $2d$ columns per side-specific label and $4d$ per shared label. The second matrix adds $2d$ per side-specific label and none on $E$. Hence the total order is $8nd$ and all labels have width $4d$.

Whenever we add a labelled correction, take four copies relabelled by $1,\sigma,\tau,\sigma\tau$. On copy indices use left multiplication by quaternion units $i,j$ on the basis $1,i,j,ij$, on both axes. These are signed permutations satisfying (1) with the desired action on labels. The next sections prove that corrections restricted in this way suffice.


### 3.2. Three sparse incidence facts

For either an ordinary or the exceptional sparse group, write its positions as $(s,\delta)$ with $s$ modulo $\ell$ or $j$ and tag $\delta$. A channel consists of bit $b\in\{0,1\}$ and three factor coordinates $z_i$. Use Young's offset
$$
 (s,\delta)\longmapsto
 \big(s+b b_*+[\textstyle\sum_i z_i]_{b_*},\delta\big)
$$
with brackets giving the least nonnegative residue. Reduce the translated position in its own group. The dense omitted label is the label at the source index. The tag is independent of the offset, and the two bit intervals are disjoint even after common translation. At a given destination bit and tag only one factor coordinate can vary. This is the distinctness argument of [Y, §4.4].

1. For each source bit, a source row has $a$ sparse hits of its own tag and $c$ of the other. For any fixed destination label the counts from all source rows of a specified bit and tag are $da$ or $dc$ accordingly. Indeed for every allowed edge of channels the source position is uniquely determined by the destination label.
2. For a fixed pair of destination tags at the same position, the number of simultaneous hits from a specified source bit and tag is $t\bmod2$. To hit both, the destination bits must agree by the intervals. The same-tag edge uses $P_x$ and preserves the bit, so the opposite-tag edge must use $P_y$. Equality of offsets means that the changes of the $x$ and $y$ coordinates agree modulo $b_*$. Reversing both edges preserves this condition and uniquely redetermines the source position. Its fixed choices use two diagonal hits. For a symmetric support of odd order and row weight $x^2$, the diagonal count is $x^2\bmod2$ by pairing off-diagonal entries. The unused factor has odd order. Thus the parity is $x^2y^2\equiv t\bmod2$, including zero summands.
3. Define $R_b(X,Y)$ to count hits of destination label $X$ from rows of bit $b$ omitting dense label $Y$, identifying the sides. Then
$$
 R_1=R_0^t,\qquad \sigma R_b=R_b .
$$
Here $\sigma$ permutes both indices. Indeed $|V|$ is symmetric. The two same-bit tables are identical by shifting the source position to absorb the bit offset at both ends, and are symmetric individually. The cross-bit tables transpose. Simultaneous tag reversal preserves the support. This proves both identities.

## 4. Correction tools

All count vectors are integral until reduced modulo two. The norm is the sum of absolute coefficients. A point or pair degree sums coefficients over sets containing it. For arrays with a marker, these degrees are taken after summing over markers unless specified otherwise. The pair graph has the distinct pairs of odd degree as edges.

We use the following consequences of [Y, §§5–7].

* On $k$-sets, a rectangle is the signed difference
$$
 \Delta=e_{U+i+h}-e_{U+l+h}-e_{U+i+s}+e_{U+l+s},
$$
where $|U|=k-2$ and the four displayed points are distinct outside $U$. It has total and point degrees zero and pair graph the four-cycle between $\{i,l\}$ and $\{h,s\}$. A third difference changes one background point and subtracts. By [Y, Lemma 5.1(ii)] a vector with point degrees zero and all pair degrees even costs $O(k^3\|h\|_1)$ signed doubled rectangles and third differences when the ground set has at least $k+3$ points and $k\ge3$.
* On an ordinary group the patterns compared are
$$
 ((A\cup E)\setminus S)\cup\{b\},\qquad (A'\setminus\{b\})\cup S ,
$$
with $|S|=k$ in the unprimed group and $b$ in its primed mate. The second set is the complement of the first. Let $f(S,b)$ be the first count minus the second, and $f'$ the reverse-side array. Write $C(h)_{Xb}=\sum_{S\ni X}h(S,b)$. **Lemma 2.1 (two arrays of corrections).** In one ordinary group let $h,h'$ be integral arrays in the two directions, of combined norm $N$. Suppose that (i) each array sums to zero at every marker, (ii) after summing over markers, each array has zero point degrees and even pair degrees, and (iii) $C(h)=C(h')^t$. Then one can add $h,h'$ simultaneously to the two difference arrays using $O(k^3N)$ copies of [Y, (6.3)]. Different ordinary groups can be treated independently in the same copies, at the maximum cost over the groups. Each copy has width $2b_Y$, $b_Y=8B\,\operatorname{lcm}(\ell,j)\ll BL^2$, and $O(b_Y L)$ exceptional rows seeing one full ordinary side.

**Proof.** We give the argument of [Y, §6.5] for the stated hypotheses. Expand the zero-margin mixed matrix in rooted rank-one differences of standard basis vectors, at most $kN$ signed terms. The joint moves of §6.4(1) remove both mixed tables, preserving the vectors summed over markers. The remaining norm is $O(kN)$. Decompose each marker into rectangles by Lemma 5.1(i), then move them to one marker by §6.4(2). The vector there is the original marker sum, of norm at most $N$. Lemma 5.1(ii) and §6.4(3) finish. Reversing the target sign gives addition instead of cancellation. [Y, §5.1] realizes both signs with actual positive copies. The untouched labelling contributes zero on extra groups. $\square$

* For the final correction, counts on full patterns are taken modulo $e_S+e_{S^c}=0$. In this quotient [Y, §§5.1, 7.2] realizes either sign of a doubled rectangle or third difference on $n$-sets with a bounded number of units of width $4B$. This also applies after adjoining a common set to lift differences on smaller subsets. Zero in the quotient means exactly equal counts on each complementary pair.

**Graph lemma.** A simple graph of even degrees and even edge count on $h$ vertices is a sum modulo two of $O(h^2)$ four-cycles. If a graph $D_*$ on tag pairs has even degrees, is invariant under $\sigma$, has no edge $\{x,\sigma x\}$ and evenly many edges with both tags zero, then
$$
 D_*=(1+\sigma)F_*
$$
for an even-degree graph $F_*$ of even size.

**Proof.** Cone the edges avoiding a fixed vertex to that vertex. The missing incident edges are recovered by even degrees. The number of triangles is even by edge parity. Pair them. Two triangles sharing an edge sum to a four-cycle or zero. If they only share the cone vertex, insert twice a triangle sharing an edge with each.

For the second assertion take one edge per orbit. The two degrees in each tag pair now have equal parity because their sum is a degree of $D_*$. Join the mates where both are odd. These new edges vanish under $1+\sigma$. Their number modulo two equals the number of selected cross-tag edges by summing the initial degrees at tag zero. The final edge parity is therefore the parity of the selected same-tag edges, which is zero by hypothesis. $\square$

It follows that a vector with pair graph $D_*$ as in the second assertion can have this graph removed by adding $(1-\sigma)$ times a sum of $O(h^2)$ rectangles. Its image under $1+\sigma$ and its point degrees stay unchanged. Rectangles may be put at one marker before applying the operator. Arbitrary backgrounds exist in both applications below.

## 5. Ordinary correction

Fix one group and identify the sides. The initial arrays satisfy $f=f'$ by $\tau$, are $\sigma$-invariant, and have the properties in [Y, §4.5]. In particular marker totals and point degrees vanish and pair degrees are even. The latter also follows from the factor $2d$ on the first matrices and even intersections of distinct orthogonal sparse columns on the second, summing over labels. We seek $h,h'$ allowed by §4 with
$$
              (1+\sigma)(h+h')=f.                                    \tag{2}
$$
The four translates of $(-h,-h')$ then remove both arrays, since $\tau$ interchanges the two.

**A mixed matrix for one representative.** Let $Z_{Xb}$ be the omission indicator for destination $X$ at marker $b$ in one first matrix. It is symmetric, with $t$ omissions of each tag in every row and column, because the dense support in the group is a symmetric array of full two-by-two blocks of row weight $L-k$. By §3.2
$$
 C(f)=2dZ-R_0-R_1=M_0+M_0^t,\qquad M_0=dZ-R_0.
$$
The matrix $M_0$ is $\sigma$-invariant with zero margins. Keep just its tag-zero marker columns, zeroing the others, to form $N_0$. Its column sums are zero and its row sums $e$ on the two tags are $d(t-a), d(t-c)$, opposite and even. Put $-e/2$ in one column of a zero matrix $U_0$. It has zero column sums. Then
$$
 N=N_0+(1-\sigma)U_0,\qquad F_0=N+N^t
$$
both have zero margins, $(1+\sigma)N=M_0$ and $(1+\sigma)F_0=C(f)$. Both norms are $O(dL^2)$. This choice enforces an even diagonal on $F_0$ without a further divisibility assumption.

**An array for $F_0$.** Keep just the tag-zero marker columns of $f$ to form $h_0$, so $(1+\sigma)h_0=f$. Its point degrees are $2d(t-a)$ and $2d(t-c)$. The degree of a mate pair is even by the factor $2d$ and §3.2(2) summed over two source bits. The signed count of tag-zero pairs is
$$
 2d\ell\left(\binom t2-\binom a2\right),
$$
by counting tag-zero destinations row by row. This is even.

Any integral zero-column-sum table is $C(w)$ with zero marker totals and array norm at most the table norm. For each marker transfer units between points with differences of $k$-sets sharing $k-1$ other points. Apply this to the tag-zero marker columns of $F_0-C(h_0)$, zero elsewhere. Since that difference is anti-invariant, $h_1=h_0+(1-\sigma)w$ has mixed table $F_0$. It has zero point degrees, unchanged mate degrees and $(1+\sigma)h_1=f$.

The signed tag-zero pair count stays even. Indeed a $k$-set with $l$ tag-zero points contributes
$$
 \binom l2-\binom{k-l}2=(k-1)(l-t)
$$
under $1-\sigma$. The total of $w$ is zero. Its tag-zero degree sum is $-d\ell(t-a)$ since its tag-zero minus tag-one degree sum must cancel $2d\ell(t-a)$. This is even. Now the pair graph of $h_1$ has even degrees by zero point degrees and is $\sigma$-invariant because $f$ has even pair degrees. Apply the graph lemma with rectangles at one marker to remove it. The result $h_*$ retains $F_0$ and image $f$.

**Separating the directions.** Realize $N$ by an array $h$ of zero marker totals. Its point degrees are zero by the row sums. Its pair graph has even degrees and an even number of edges, since the total coefficient times $\binom k2$ is zero. Remove the graph by ordinary rectangles at a marker, preserving $N$. Put $h'=h_*-h$. It has mixed table $N^t$, and all other conditions follow by subtraction. This proves (2). The table realizations and $O(L^2)$ rectangles have cost $O(dL^2)$ in array norm.

By §4 the negatives can be inserted simultaneously in all groups using $O(dL^5)$ representative copies of [Y, (6.3)]. Include the other three translates of each. Ordinary counts are now balanced.


## 6. Exceptional correction

Put $A_*=A\setminus A_0$ and $\Omega=A_0\cup A'_0\cup E$, of size $2v$. Orient each exceptional pattern toward $A_*$ by replacing an opposite-side pattern by its complement with a minus sign. Removing $A_*$ then leaves a signed vector on $v$-sets of $\Omega$. In this representation $\sigma$ acts as usual and $\tau$ acts by $-\rho$, where $\rho S=\Omega\setminus\tau S$. The involutions $\rho,\sigma$ commute. Write
$$
                     \mathcal N=(1+\sigma)(1-\rho).
$$

**Projection check.** Let $\zeta$ be the oriented vector of the initial exceptional rows. Let $h_c$ denote the analogous vector of just the representative copies used in §5 before the other three translates. Both vectors have total and point degrees zero and even pair degrees.

Indeed, consider all rows in either collection separately. Each label occurs in half the rows by column weights and distinctness. Every two labels occur together an even number of times by column orthogonality. Both orders are divisible by four. Orient on a fixed ordinary label $o\in A_*$, keeping a pattern if it contains $o$ and subtracting its complement otherwise. The total is zero. The oriented point degree at $x$ is the number seeing both $x,o$ minus the number seeing neither, hence zero. For distinct exceptional $x,y$ the oriented pair degree modulo two is the sum over rows of
$$
 I_x I_y+(1-I_o)(1+I_x+I_y)
$$
with $I$ denoting presence before orientation. This is even by the preceding facts.

The ordinary-row contributions to all these tests vanish already integrally. At a fixed side and group, exceptional membership is constant on the first pattern of a complementary pair. Membership of $o$ is constant, a marker test or one minus a point test on $S$. Thus each signed test is affine in this membership, summed against the corresponding difference array. The marker totals and point degrees vanish for the initial arrays and for the representative aggregate $(-h,-h')$ in every group. This proves the assertion without assuming representative ordinary counts are balanced. In particular the exceptional contribution from all correction copies is $\mathcal N h_c$. Its representative satisfies
$$
 \|h_c\|_1\ll dL^5 b_Y L\ll dBL^8 .
$$

It remains to find $h$ of norm $O(dL^2)$ with zero point degrees and even pair degrees such that
$$
                    \mathcal N h=\zeta.                               \tag{3}
$$

### 6.1. Representatives and point degrees

In each pair of first copies use just one copy. Within it select unprimed tag-zero rows and primed tag-one rows. In the second matrix select unprimed tag-zero rows of bit zero and primed tag-one rows of bit one. These choices select one exceptional row per unsigned orbit. In the first matrices the copy change is accompanied by a side change, so in the selected copy there is a tag pair on just one side in each orbit. In the second matrix an orbit keeps the bit and ranges over sides and tags. Orient the selected rows as above. Their vector $h_{\rm pre}$ satisfies (3), and has mass zero because the two selected sides have equal counts within each matrix type.

Here is the point calculation. Entries are signed degrees divided by $d$. Subscripts on the column headings are tags within the indicated group. Primed rows are complemented and enter negatively.

| Selected rows | $(A_0)_0$ | $(A_0)_1$ | $(A'_0)_0$ | $(A'_0)_1$ | $E_0$ | $E_1$ |
|---|---:|---:|---:|---:|---:|---:|
| first, unprimed | $\ell-t$ | $\ell-t$ | $1$ | $0$ | $\ell-t+1$ | $\ell-t$ |
| first, primed | $-\ell$ | $1-\ell$ | $-t$ | $-t$ | $-t$ | $1-t$ |
| second, unprimed | $j-1$ | $j$ | $a$ | $c$ | $0$ | $0$ |
| second, primed | $c-j$ | $a-j$ | $0$ | $-1$ | $-j$ | $-j$ |

For the first matrix each dense hit takes both tags and the identity supplies a missed position of the source tag. For the second, one dense label is omitted per row and §3.2(1) gives the sparse columns. Complementation subtracts the number of selected rows from each original degree on a negative line. The sums on $A_0$ are $d(c-1-t)$ and its negative. Those on $A'_0$ are opposite to the corresponding sums on $A_0$, and both sums on $E$ vanish.

For the two members of any mate pair in $A_0$ the pair degree is
$$
 d(\ell-t)-d(\ell-1)+d(j-1)-[d(j-k)+I]=d(k-t)-I,
$$
where $I$ counts simultaneous sparse hits by the selected primed rows before complementation. The bracket follows by inclusion-exclusion. On $A'_0$ the degree is $-dt+I'$ with the opposite simultaneous count. Both are even by §3.2(2) and odd $d$. On $E$ the degree is $d(\ell-t-(t-1)-j)=0$. Here the first identity supplies just one member of a missed pair, reducing the number of rows missing both in the primed selection by one per copy.

The signed count of pairs of tag-zero points is zero. Both positive and complemented negative first rows contain $\ell-t+1$ such points, since $v-(\ell-t)=\ell-t+1$. The analogous second counts are $j-1+a=v-(j+c)$. The counts of rows on each side match.

Cancel the tag-zero degrees by differences $w_0$ of $v$-sets moving one tag-zero point to another per term. The sum of the desired changes is zero and the cost is $O(dL^2)$. Set $h_1=h_{\rm pre}+(1-\sigma)w_0$. All point degrees vanish, (3) persists and the mate degrees are unchanged. The tag-zero pair sum is unchanged since each move preserves the counts of both tags.

### 6.2. The pair graph after one switch

Let $D_1'$ be the binary pair graph of $h_1$ and let $D_*=(1+\sigma)D_1'$. For a vector of zero mass and point degrees, complementation preserves pair degrees by inclusion-exclusion. Thus $\rho$ acts on its graph by $\tau$. By (3) and the even pair degrees of $\zeta$, $D_*=\tau D_*$. To calculate $D_*$ we may use $(1+\sigma)h_{\rm pre}$, selecting both source tags on the chosen sides and bits.

Write $T$ for the unsigned first dense support inside the completed exceptional group, with the two sides identified. This symmetric $L$ by $L$ matrix has duplicated rows, column weights $L-k$ and no hit on the source pair. Use the following counts modulo two. A first-matrix count per copy is repeated $d$ times.

* On two distinct labels of $E$, the first positive incidences are the corresponding columns of $T+I_L$ and the negative incidences are their complements. Equal column weights and even length cancel the two intersections. The second negative rows all see both after complementation, in number $2dj$, and no second positive rows see them.
* For $x\in A_0,z\in E$, the first positive intersection has parity $T_{zx}$ because the $T$-column intersections are even. The negative one is $L-(L-k+1)-(1-T_{xz})$, of the same parity. The second contribution is $2dj-dk$, even. The primed case follows by $\tau$.
* For $x\in A_0,y\in A'_0$, the first positive and negative intersections are $T_{yx}$ and $k-(1-T_{xy})$, respectively. Thus the combined parity is $d\bmod2$. In the second positive rows the count is $dk-R_0(y,x)$, subtracting the dense omission. In the complemented negative rows it is $d-R_1(x,y)$, counting the omissions of $y$ that avoid $x$ in the sparse part. The two sparse entries agree by §3.2(3), so the total over both matrix types is even.
* Within $A_0$, the first positive counts are even by duplication. The first negative and second positive counts are $d(L-2)$ and $d(2j-2)$ respectively. In the second negative counts, complementation does not affect parity because there are $2dj$ rows and each column has $dk$ hits. Thus the restriction $D_A$ of $D_*$ to $A_0$ is the sparse pair graph from source bit one on both tags. Its number of edges at tag zero is congruent to
$$
 dj\left(\binom a2+\binom c2\right)
 \equiv dj(t-ac)\equiv0\pmod2 .
$$

It follows that $D_*=D_A+\tau D_A$. Since $D_1'$ has even degrees, so does $D_*$, and its two pieces are on disjoint vertices. The graph $D_A$ is $\sigma$-invariant without mate edges by construction.

### 6.3. Removing the graph and realizing the correction

The graph lemma gives $D_A=(1+\sigma)F_A$ with $F_A$ of even degrees and even size. We need a small additional precaution, since $F_A$ may contain mate edges. Fix a pair $z,\bar z$ in $E$, writing $\bar x=\sigma x$. For every mate edge $x\bar x$ in $F_A$, add the four-cycle on $x,\bar x,\bar z,z$ in that order. Each is $\sigma$-invariant. The resulting $F_*$ still maps to $D_A$, and any remaining mate edge lies in $E$.

Represent $F_*$ by a sum $w_F$ of rectangles on $v$-sets of $\Omega$. Add $(1+\rho)w_F$ to $h_1$. This preserves (3) because $(1-\rho)(1+\rho)=0$. Mass and point degrees stay zero. The change of graph is $(1+\tau)F_*$, whose image by $1+\sigma$ is $D_A+\tau D_A=D_*$. Hence the new graph is $\sigma$-invariant. It has no mate edges since $\tau$ fixes $E$ pointwise, and its tag-zero edge count is even since $\tau$ preserves the tags. Its degrees are even. Apply the graph lemma a final time, adding $(1-\sigma)$ times rectangles to remove it. The resulting $h$ proves (3), with the claimed norm since both graph steps use $O(L^2)$ rectangles.

Now apply [Y, Lemma 5.1(ii)] to $-(h+h_c)$ on $\Omega$. Adjoin $A_*$ to every background, making the sets of size $n$ since $|A_*|=n-v$. Realize the differences by [Y, §7.2] in the quotient by balanced counts. Include all four translates. On the target vectors these translates act after orientation by $\mathcal N$, so their combined class cancels $\zeta+\mathcal N h_c$. This reasoning requires no choice of exceptional support for every individual row of a realizing unit. Relabelling acts on the quotient itself. The full collection is now balanced, with actual nonnegative counts.


## 7. Width, matching and filling

Let $s_0$ be the number of representative ordinary copies, and $t_0$ the number of representative final units. We have
$$
 s_0\ll dL^5,\qquad t_0\ll v^3 dBL^8\ll dBL^{11}.
$$
Counting all four translates, the width before folding is
$$
 4d+8b_Ys_0+16Bt_0=4d',\qquad
 d'\text{ odd},\qquad d'\ll B^2L^{14}
$$
by $d\ll L^3$. The bound costs no factor $q$ from the number of groups.

Choose $0\le i<B$ with $id'\equiv r\bmod B$. For $r\ge CB^3L^{14}$ with $C$ sufficiently large, $r-id'\ge0$. Use $i$ copies of the full construction. The unexchanged cycle [Y, §7.2, (7.2)] has weight $n$, width $B$ and balanced patterns. Use $(r-id')/B$ groups of four translates of that cycle to reach width $4r$. The two switches still satisfy (1).

**Equivariant matching.** Let $\mathcal G$ be the unsigned row group of order four. It acts freely on rows by the square relations in (1), and it acts on patterns through $\sigma,\tau$. If some group element sends a pattern to its complement, pair rows with their images under that element throughout that orbit of patterns. Commutativity and exponent two make this consistent. Otherwise complementary patterns have disjoint orbits. Choose one complementary pair of classes. Their stabilizers agree and act freely on the rows. Equal class sizes give equal numbers of stabilizer orbits. Match these orbits by an equivariant bijection and transport the bijection to all other classes. This proves existence of the required matching even when some patterns have stabilizers.

**Fold.** Apply $F$ on each matched row pair. This doubles the weight to $2n$ and gives one hit per label per row. The normalized conjugation on each signed row switch still has signed permutation blocks as in Lemma 1, because the matching is equivariant. Column switches are unchanged and (1) persists.

**Fill.** By [F2, Lemma 7], $Q(2r)$ gives a real $H_0$ of order $4r$ commuting with the repeated quarter turn $J_r=I_{2r}\otimes J$. Indeed replace a fourth root by its real multiplication matrix times $F$, then swap the two columns of each pair. Every resulting cell has determinant two and commutes with $J$.

On a free orbit of labels choose a signed coordinate basis on one class and transport it by $T_1,T_2,T_1T_2$ to the other three. The switches now have blocks $\pm I$ between classes by their relations. On a shared label the second switch preserves the class and squares to $-I$, so choose a signed basis giving $J_r$ there. Transport it to the mate by the first switch. The second switch there is $-J_r$ by anticommutation. Thus in these bases the column switches commute with the block diagonal matrix of identical $H_0$ fillers. The basis changes are just signed column permutations within classes. Multiplication by the fillers gives signs because each row meets each class once, and multiplies the Gram by $4r$. It preserves (1). This proves Lemma 2. $\square$

## 8. A six-dimensional construction for the missing gaps

Taking a larger power of two in the divisor selection of [F2, §4] can improve individual residue classes, but one loss persists. When $m=nr\equiv5\bmod8$ and $r\equiv1\bmod8$, the constraint $k\equiv1-n\bmod M$ below forces valuation two. Precisely the class $n\equiv5\bmod32$ gives odd part seven modulo eight. Every lift of that class to a higher power remains forbidden. We instead arrange for the gap to have an odd prime factor whose removal makes the remaining gap a sum of three squares.

Consider the hypotheses of §3 with the three-square condition replaced by
$$
 k=4^a(8b+7),\quad a\ge1,\qquad \lambda\mid k,\quad
 \lambda\equiv5\bmod8\text{ prime}.
$$
For instance $60=4\cdot15$ is forbidden, but $60/5=2^2+2^2+4\cdot1^2$. The example $28=4\cdot7$ shows that the extra prime factor is a substantive condition. We select the gap in §9. Since $\lambda^{-1}\equiv5\bmod8$, the odd part of $k/\lambda$ is $3\bmod8$. By the three-square theorem and reduction modulo four, and by the two-square theorem for $\lambda$, write
$$
 \lambda=\alpha^2+\beta^2,\qquad k/\lambda=x^2+y^2+4z^2,
 \qquad x,y\text{ even}.
$$
All variables may be taken nonnegative. Use Young's symmetric square factors $P_i$ on five distinct coordinates indexed by $\alpha,\beta,x,y,z$, even when two numerical values agree. Write their odd orders as $b_i$ with $b(0)=1$. Set $b_*=\max(b_x,b_y,b_z)$ and assume
$$
                       6 b_\alpha b_\beta b_*\le j.                 \tag{4}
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
The order is $2d$ with $d=3b_\alpha b_\beta b_xb_yb_z$ odd. By (4), $d\le j b_*^2/2=O(L^3)$. The row weights are
$$
 a_0=\alpha^2x^2+\beta^2(y^2+4z^2),\qquad
 c_0=\beta^2x^2+\alpha^2(y^2+4z^2).
$$
Both are even, as is $t=k/2$. In §§3–7 use these as $a,c$.

**Verification of the label conditions.** Use the halves $0,1,2$ and $3,4,5$ of the six-dimensional index $h$ for the bit. For channel coordinates $s_i$ in their natural ranges starting at zero take the offset
$$
 \big((h b_\alpha+s_\alpha)b_\beta+s_\beta\big)b_*+
          [s_x+s_y+s_z]_{b_*}.
$$
It is independent of tag, and lies in an interval of length at most $j$. Translate the physical position modulo the group length in pairs as in §3.2.

* At fixed destination tag and $h$, exactly one of the three block supports is relevant. At most one small coordinate ($\alpha$ or $\beta$) and one large coordinate ($x,y$ or $z$) vary, and the offset distinguishes all resulting destinations. Each permitted channel edge has a unique physical source position for any prescribed target position. This gives the required label distinctness and the column counts $da_0,dc_0$ from each bit and specified tag.
* Simultaneous hits of two mate labels must have equal offsets by (4). Thus $h$ and both small destination coordinates agree. For the same $h$ the two tag options use different small factors, forcing both small coordinates to stay unchanged. Their factors must hit diagonally. The same large factor is used in both tags, and the sum modulo $b_*$ forces the same destination in that coordinate. For each source $h$ and fixed eligible small coordinates the number of large-coordinate choices over all large sources and destinations is
$$
 b_x b_y b_z(x^2+y^2+4z^2).
$$
There is one block of each of the first two types and four of the third in that row. This count is even. It proves precisely the simultaneous-hit parity $t\bmod2$.
* The support is symmetric in source and destination. Within each bit the two diagonal blocks have identical unsigned support after translating $h$ by three, and that change adds a constant offset absorbed into the physical position. Thus $R_1=R_0^t$ by transposing the cross-bit terms. Simultaneous tag reversal preserves both tables.

These are all three incidence facts of §3.2. Here same-tag edges may change the bit. The argument for simultaneous hits above replaces the bit-preservation argument in §3.2(2). The corrections in §§5–6 use only the counts indexed by the source bit and the transpose relation. Since $D_0,D_1$ are symmetric and commute, the second weighing matrix and both signed switches in §3.1 work unchanged. The first matrices need just the same odd $d$ and the specified weights. The ordinary correction, exceptional correction, width estimate, equivariant matching and fill in §§4–7 therefore give the conclusion of Lemma 2 under (4).

## 9. Placing the extra divisor in the gap

For the rest of the paper $L=\log X$, and the group length of §§3–8 is denoted by $L_g$. Let $X\le m<2X$ with $m$ odd. Take the packets of [Y, §2] through $8X$ and the same $B,g,G,D,M$ as in §3, with $M=(\log L)^{o(1)}$. Use dyadic scales
$$
 L^{10000}\le R,\quad 2R\le X^{1/10},\qquad
 N_R=X/R,\quad Y_R=R^{1/100},\quad H_R=\lfloor Y_R/L^4\rfloor.
$$
Write $N,Y,H$ for the scale parameters when $R$ is fixed. In particular $Y\ge L^{100}$, $H\gg L^{96}$. Put $\Phi=\varphi(M)$ and $W=L^{5/2}$. For $N/2\le n\le 2N$ let $s=H\lfloor n/H\rfloor$, $I_s=[s-4H,s-3H)$ and
$$
 f_R(n)=\frac{\Phi}H \sum_{\substack{p\in I_s\ {\rm prime}\\p\equiv2n-1\bmod M}}\log p,\qquad g_R(n)=f_R(n)-1.
$$

**Lemma 3.** At a fixed scale, among the integers $N/2\le n\le2N$ with $f_R(n)\ge1/2$, at most $O(NL^{-3/2+o(1)})$ fail the following condition. There exist primes $p,e,\lambda$ with
$$
 p\in I_s,\quad Y<e\le2Y,\quad Me\mid 2n-1-p,\quad
 W<\lambda\le2W,\quad \lambda\equiv5\bmod8,\quad p\equiv n\bmod\lambda .
                                                               \tag{5}
$$

**Proof.** Fix a block and a reduced dyadic class for $p$ of log-weight $T\ge H/(2\Phi)$. Let $T_{\lambda,b}$ be the weight also in residue $b\bmod\lambda$. Then
$$
 \sum_{\substack{W<\lambda\le2W\\\lambda\equiv5\bmod8\ {\rm prime}}}
 \lambda\sum_{b\bmod\lambda}|T_{\lambda,b}-T/\lambda|^2
                 \ll HL T.                               \tag{6}
$$
For a direct proof, put the weights on an interval of $H$ consecutive integers translated to start at zero, and let $S(\theta)$ be their exponential sum. Orthogonality gives the left side as the sum of $|S(l/\lambda)|^2$ over $1\le l<\lambda$. These points on the circle have spacing at least $1/(4W^2)$. Here $H\gg L^{96}$, so $H\ge4W^2$ for large $X$. Center disjoint intervals of length $1/H$ there. At each center bound $|S|^2$ by the average on its interval plus the integral of $2|SS'|$. Summing, Parseval and Cauchy–Schwarz bound the result by a constant times $H$ times the sum of squared weights, at most $O(HL T)$.

If a fraction $\epsilon_\lambda$ of residues have weight below $T/(2\lambda)$, their contribution for that prime to (6) is at least $\epsilon_\lambda T^2/4$. By the prime number theorem modulo eight there are $\gg W/\log W$ available primes. One of them has
$$
 \epsilon_\lambda\ll \Phi L\log W/W\ll L^{-3/2+o(1)}.
$$
Choose one for this block and dyadic class. At most $O(\epsilon_\lambda H+W)$ integers in the block occupy deficient residues. Summing over $\Phi$ dyadic classes and $O(N/H)$ blocks gives $O(NL^{-3/2+o(1)})$ exceptions, since $\Phi=(\log L)^{o(1)}$. Otherwise the chosen $\lambda$ gives weight at least $H/(4\Phi\lambda)$ in $b=n\bmod\lambda$.

**Restoring the divisor $e$.** We must retain this choice after imposing the remaining divisibility. Let $\mathcal E$ consist of the primes in $(Y,2Y]$ and let $\rho=\sum_{e\in\mathcal E}1/e\asymp1/\log Y$. For a *fixed* $\lambda,b$ put
$$
 f_{\lambda,b}(n)=\frac{\Phi}{H}
 \sum_{\substack{p\in I_s\ {\rm prime}\\p\equiv2n-1\bmod M\\p\equiv b\bmod\lambda}}\log p .
$$
Define $F_{\lambda,b}$ by inserting the factor $\rho^{-1}\sum_{e\in\mathcal E}1_{e\mid2n-1-p}$ inside the sum. The replacement estimate of [Y, Lemma 9.1] in the form [F1, §5.2] gives
$$
 \frac1N\sum_{N/2\le n\le2N}|F_{\lambda,b}(n)-f_{\lambda,b}(n)|^2
 \ll\frac{\Phi^2L^2Y}{\rho^2 H^{3/2}}\ll L^{-38}.       \tag{7}
$$

Here are details ensuring uniformity in the extra restriction. On the cyclic group of length $8H$ put the log-weights of the primes $p=s+i$ with $-4H\le i<-3H$ and $p\equiv b\bmod\lambda$ into a function $A_s(i)$. On $2H\le l<7H$ put
$$
 \Delta_s(l)=1_{M\mid s+l}\sum_{e\in\mathcal E}
                      (1_{e\mid s+l}-1/e),
$$
using zero elsewhere in both functions. At $2(n-s)-1$ the ordinary unnormalized convolution is $(H\rho/\Phi)(F_{\lambda,b}-f_{\lambda,b})$. There is no wrap ambiguity since $2(n-s)-1-i$ lies in the displayed range.

At any fixed frequency of the unnormalized transform, fix $s/H\bmod M$. The dyadic indicator is now fixed. Each prime $e$ contributes a mean-zero periodic function of the successive block index of period $e$, since $(HM,e)=1$. Its magnitude is at most two since $5H<e$. In the fourth power of the absolute value, any tuple with a singleton prime has mean zero over its joint period by the Chinese remainder theorem. There are $O(Y^2)$ remaining tuples, and the total incomplete-period error in the average is $O(Y^8 HM/N)=o(1)$, using $Y\le X^{1/1000}$ and $N\ge X^{9/10}$. Thus the average fourth power per frequency is $O(Y^2)$. Summing over frequencies before taking the square root gives an average of $O(Y\sqrt H)$ for the maximum squared transform. Parseval bounds the squared convolution sum on one block by $O(HL^2)$ times that maximum. This uses only the squared norm of $A_s$, so the additional restriction on $p$ incurs no loss. Summing the blocks gives the first bound in (7). The second uses $\Phi,\rho^{-1}\ll L$, $H\gg Y/L^4$ and $\sqrt Y\ge L^{50}$.

For the assigned class we have $f_{\lambda,b}\ge1/(4\lambda)\ge1/(8W)$. Failure of (5) forces $F_{\lambda,b}=0$. Sum (7) over **all** $O(W^2)$ choices of $\lambda,b$, allowing another factor $64W^2$ from the threshold. The exceptional count is $O(NW^4L^{-38})=O(NL^{-28})$. Thus the adaptive choice does not require a mean square for changing residue classes. In total the exception count is
$$
 \ll N\left(\frac{\Phi^2 L\log W}{W}+\frac{\Phi W}{H}+W^4 L^{-38}\right)
 \ll NL^{-3/2+o(1)}.
$$
This proves Lemma 3. $\square$

**Corollary.** Suppose $r$ is a prime divisor of $m$ with $R<r\le2R$ and $Q(2r)$. If $n=m/r$ satisfies (5), then $H(8m)$ exists with (1).

**Proof.** Take $u=n-1-p$, $k=u+1$, $w=2n-1-p$, $L_g=De$, $q=w/L_g$. Since $p$ is odd for large $X$, $u$ is odd, $g\mid q$ and $w\le4X$. We have
$$
 3H\le u\le5H-2,\qquad L_g/u\ge DL^4/5 .
$$
Thus $u$ and $L_g-u$ exceed $8gG^2$ and $L_g\ge\max(100k,u(\log u)^3)$ for large $X$. The padding requirement holds because
$$
 CB^3L_g^{14}\le CB^3(2D)^{14}R^{14/100}=R^{14/100+o(1)}<r .
$$
If $k$ is a sum of three squares use Lemma 2. In the remaining case $k$ is even, so Legendre's theorem gives the forbidden form of §8 with $a\ge1$, and $\lambda\mid k$ by (5). Check (4) using [Y, Lemma 4.1],
$$
 b_\alpha b_\beta\ll\lambda^2(1+\log\lambda)^2,\qquad
 b_*\ll (k/\lambda)(1+\log k).
$$
These bounds include zero factors. Thus $6b_\alpha b_\beta b_*\ll kL^{7/2}(1+\log L)^2=o(L_g)$ by $\log k\ll L$ and $\lambda\le2L^{5/2}$. This fits in $j=L_g/2-u$, completing the proof by §8. $\square$

Summed over all candidate primes $r$ on the grid, the exceptional pairs $(m,r)$ of Lemma 3 cost at most $O(XL^{-3/2+o(1)})$ even before imposing primality on a linear form in $m$. Indeed $N_R\le2X/r$ and $\sum_r 1/r=O(\log L)$. This fits both theorems.

## 10. Divisors and the reduction to a second moment

For Theorem 1 restrict to Young's original scales $\exp(L^{9/10})\le R$, $2R\le X^{1/10}$. These lie in §9's grid for sufficiently large $X$. A divisor $R<r\le 2R$ with $Q(2r)$ and $f_R(m/r)\ge1/2$ suffices by Lemma 3 and its corollary, outside the exceptional pairs already counted. We will first use only filling primes congruent to one modulo $M$ and then enlarge their supply using the first pass.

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
                       g_R(m/r)\right|^2 \ll \mathcal X\mu .        \tag{8}
$$
The restriction to primes is essential here. An estimate with $X$ in place of $X/L$ on the prime sample would lose more than the gain from $\mu$.

## 11. A weight for the prime sample

Set $D_s=X^{1/1000}$ and
$$
 Z_p(y)=\frac{1-p1_{p\mid y}}{p-1},\qquad
 \beta(y)=\frac1L\left(\sum_{\substack{d\le D_s\\d\ {\rm squarefree}}}
                                  \prod_{p\mid d}Z_p(y)\right)^2.
$$
For primes $y>D_s$ the inner sum is $\sum_{d\le D_s}\mu_{\rm Mob}(d)^2/\varphi(d)\gg L$ by the positive density of squarefree integers. Thus $\beta(y)\gg L$ there. To prove (8) for shifted primes it suffices to use all odd integers with weight $\beta(Am+1)$ and bound the weighted sum by $O(X\mu)$.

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

For $d=1$ or a prime up to $X^{1/10}$, $r\in\mathcal P_R$ and $K\asymp X/(Rd)$ we claim
$$
             \sum_{k\asymp K}\beta(Ardk+1)|g_R(dk)|^2\ll K .       \tag{10}
$$
Here and below dyadic ranges may be enlarged by constant factors. For the constant use (9). For $f_R^2$ split $k=k_0+Ml$ and allow all shifts $h$ in $[3H_R,5H_R]$ with $h\equiv1-dk_0\bmod M$ for the primes $dk-h$. There are $U\asymp H_R/M$ shifts and the normalizing factor is $O(1/U)$. Nonprimitive forms in $l$ cannot give primes here since their values exceed the slopes. Equal shifts cost $O(KL^2/U)$ by (9) on the first form. For distinct shifts use $(\log y)1_{y\ {\rm prime}}\ll\beta(y)$ on the relevant range and (9) on $Ardk+1,dk-h,dk-h'$. The determinant factors apart from boundedly many slope primes are
$$
                 G(Arh+1)G(Arh'+1)G(h-h').
$$
Their average is bounded by Hölder. For each cubic moment expand $G^3$ with nonnegative squarefree coefficients bounded by $C_1^{\omega(b)}/b$. Ignoring primes in the slope of the progression costs a bounded factor. For $b\le U$ there are at most $U/b+1$ solutions for one shift with the other fixed. The majorant $\sum_b C_1^{\omega(b)}/b^2$ on squarefree $b$ converges. For $b>U$ and any nonzero argument $v$ the tail is at most
$$
 U^{-1/2}\prod_{p\mid v}(1+C_1/\sqrt p)
 \le U^{-1/2}\exp(O(\sqrt L))=o(1),
$$
since $|v|\le X^{O(1)}$ uniformly for $A\le L^3$, and the distinct primes in increasing order are at least $2,3,4,\ldots$. This proves (10).

The same bound without $\beta$ is [Y, Lemma 9.2], also obtained by dropping the first form from this argument. Thus diagonal terms in the expanded moment cost $O(X\mu)$. For distinct primes $r,s$ in scales $R\le S<R^{300}$, apply Cauchy–Schwarz in the same weight to (10) in the two directions with $m=rsk$. This costs $O(X/(rs))$ per pair. The sum of $1/s$ over this range at fixed $r$ is $O(1)$ by Mertens. These bounds hold on any subset of primes. In particular, for an arbitrary subset of reciprocal mass $\eta$, applying the pair bound without limiting $S$ yields $O(X(\eta+\eta^2))$ in either the weighted or unweighted moment.

## 12. Separated scales

Fix $S\ge R^{300}$, $s\in\mathcal P_S$, $K=X/(RS)$ and write
$$
 u_r(k)=1_{X\le rsk<2X}g_S(rk).
$$
We prove
$$
 \sum_{K/4\le k\le2K}
 \left|\sum_{r\in\mathcal P_R}\beta(Asrk+1)u_r(k)\right|^2
                 \ll KR^2 L^{-10}.                               \tag{11}
$$
The sum on the left includes **all** integers in the range. This permits taking complete averages at odd moduli. Only after this estimate do we restrict to odd $k$ by nonnegativity.

### 12.1. Small denominators

For squarefree $q$ put $c_q(y)=\prod_{p\mid q}(p1_{p\mid y}-1)$. Expand
$$
 \beta(y)=\sum_{q\le D_s^2\ {\rm squarefree}} b_q c_q(y),
 \qquad |b_q|\ll L^{C_2} C_2^{\omega(q)}/q.                       \tag{12}
$$
Indeed $Z_p=-c_p/(p-1)$ and $Z_p^2=1/(p-1)+(p-2)c_p/(p-1)^2$. A prime in $q$ costs $O(1/p)$ and other primes give factors at most $1+1/(p-1)$. For any subsum of (12) the coefficient of $1_{d\mid y}$ after expansion has bound $L^{C_3}C_3^{\omega(d)}$ by summing over multiples of $d$ and using Mertens. All these exponents are independent of the cutoff below.

Fix a large constant $B_1$ and $Q=L^{B_1}$. The part of (11) with $q\le Q$ has any prescribed fixed logarithmic saving. Here are the details of the extension of [Y, Lemmas 10.1–10.2]. For a given $q$ split $r,k$ into residues $\gamma,d$ modulo $qM$. Then the Ramanujan factor is constant of size at most $q$, the prime progression is reduced if nonempty, and the residue in $f_S(rk)$ is the fixed odd class $2\gamma d-1\bmod M$. For these residues form the step function
$$
 G_*(y)=1_{[X/s,2X/s)}(y)
 \left(\frac{\varphi(M)}{H_S}
 \sum_{\substack{p\in[z-4H_S,z-3H_S)\ {\rm prime}\\
           p\equiv2\gamma d-1\bmod M}}\log p-1\right),
 \qquad z=H_S\lfloor y/H_S\rfloor .
$$
It equals $u_r(k)$ at $y=rk$ on the chosen classes. Uniformly for any interval $I$, $\int_I G_*(y)\,dy\ll_J N_S L^{-J}$ for every fixed $J$, since consecutive full blocks give a single prime interval to which Siegel–Walfisz applies and the two partial blocks cost $O(H_S ML)$. The sup norm is $O(ML)$.

**Lemma 5 (prime sum in an enlarged progression).** On the scales of §10, uniformly for $1\le q\le L^{B_1}$, every reduced class $\gamma\bmod qM$, each fixed $J>0$ and $L^{J+12}\le|\xi|\le X^2$, one has
$$
 \sum_{\substack{R<r\le2R\ {\rm prime}\\r\equiv\gamma\bmod qM}} r^{i\xi}
                 \ll_{J,B_1} R L^{-J}.
$$
**Proof.** We extend the proof of [Y, Lemma 10.1] to modulus $qM\le L^{B_1+1}$. By [Kh, Theorem 1.1, (1.2)] every Dirichlet character modulo $d\ge3$ has a nonvanishing $L$-function in the region
$$
 |t|\ge10,\qquad
 \sigma\ge1-\frac1{10.5\log d+61.5(\log |t|)^{2/3}(\log\log |t|)^{1/3}}.
$$
We apply this with $d=qM$. Explicitly, for the truncated Perron integral for the von Mangoldt sum with a character modulo $qM$ take height $L^{J+10}$ around frequency $-\xi$. Throughout the contour shift the absolute heights are between $|\xi|/2$ and $3X^2$. In [Khale, Theorem 1.1](https://arxiv.org/pdf/2210.06457#page=1) the added conductor logarithm is $O_{B_1}(\log L)$, absorbed by $L^{2/3}(\log L)^{1/3}$. The disks of radius $5\epsilon$ centered at $1+2\epsilon+it$, $\epsilon=cL^{-2/3}(\log L)^{-1/3}$ with small $c$, are zero-free and miss the real axis. Partial summation with character period at most $L^{B_1+1}$ still gives polynomial growth in $X$ there. Borel–Carathéodory and Cauchy's estimate as in [Y] give $O(L^2)$ for the logarithmic derivative on the contour. The horizontal and truncation costs are $O(RL^2/L^{J+10})$, the shifted vertical cost $O(R^{1-\epsilon}L^2\log L)$, and $\epsilon\log R\gg L^{7/30}(\log L)^{-1/3}$. Character averaging, removal of proper prime powers and partial summation give the assertion for primes. $\square$

For completeness, with Mellin measure $dy/y$ the transform of $G_*$ is $O(L^{-J})$ for any fixed $J$ over any fixed polylogarithmic range by partial integration in the interval bound. Its total squared integral is $O(M^2L^2)$ by Plancherel. Beyond $X^2$ its modulus is $O(N_S ML/(H_S|\xi|))$ by integration on the constant pieces. Plancherel applied to $\sum_{r\equiv\gamma}G_*(ry)$ now gives squared integral $O_{J,B_1}(R^2L^{-J})$ for arbitrary fixed $J$. For each $r$ the step function changes across at most $O(1+N_S/H_S)$ unit intervals. Replacing the continuous integral on the relevant range by a sum over $k$ costs
$$
 O(R^2(1+N_S/H_S)M^2L^2)
$$
in squared discrepancy by Cauchy–Schwarz. This is $O_J(KR^2L^{-J})$ since $N_S=RK$ and $H_S\gg R^3/L^4$. Use $dy\ll K\,dy/y$ there. For fixed residues we may bound the sum of squares over the chosen $k$ by the sum over all $k$ with this fixed function. All costs of summing the classes, coefficients and $q\le Q$ are fixed powers of $L$ once $B_1$ is chosen. This also proves the unweighted version of (11) by using the constant coefficient only.

### 12.2. Large denominators

Let $V_r(k)$ denote the part of (12) with $q>Q$ at $Asrk+1$. For fixed $r,t\in\mathcal P_R$ write $P(k)=V_r(k)V_t(k)$ and let $\overline P$ be its complete periodic mean. We claim, for every fixed $J$,
$$
 \frac1K\sum_{K/4\le k\le2K}(P(k)-\overline P)u_r(k)u_t(k)
                  \ll_J L^{-J}.                                  \tag{13}
$$
The divisor expansion following (12) expresses $P$ as a sum of single residue indicators with odd squarefree moduli $l\le D_s^4$. Indeed $Asrk+1$ is odd, any common divisor of the slope and modulus gives no solutions, and compatible pairs combine by the Chinese remainder theorem. The total absolute coefficient at modulus $l$ is bounded by $L^{C_4}C_4^{\omega(l)}$, since each prime can occur in either or both divisor indices. The normalized squared mean of $P$ on any interval of length comparable to $K$ is $O(L^{C_5})$. For two indicator terms the complete joint mean is at most $1/[l,l']$ with brackets denoting least common multiple. The majorants sum to a polylogarithm by the Euler product with local factors $1+O(1/p)$. Counting incomplete periods adds $O(L^{C_5}D_s^8/K)$.

Replace $P(k)$ by the average of $P(k+Mh)$ over $1\le h\le R$. In the sum change variables. The residue input of $u_r,u_t$ is unchanged. The proportion of changed terms from block boundaries and endpoints is $O(MR^2/H_S+MR/K)$ for each shift. This beats all powers of $1/L$. Cauchy–Schwarz with the squared-mean estimate and $|u_r|\ll ML$ bounds the resulting normalized error by $O_J(L^{-J})$.

The normalized squared mean of this average minus $\overline P$ is
$$
                 \ll L^{C_6}(R^{-1}+D_s^8/K).
$$
For two indicator terms their shifted complete joint mean is $1/[l,l']$ if the shifted residues agree modulo $(l,l')$, zero otherwise. Since $M$ is dyadic, the fraction of shift pairs giving agreement is $1/(l,l')+O(1/R)$ by counting the second shift with the first fixed. The main term cancels the product $1/(ll')$. Sum the error $O(1/(R[l,l']))$ with the same majorants. Interval endpoints have the same $D_s^8/K$ bound, also for the single means in the subtraction. This proves (13).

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
by convergence of $\sum C^{\omega(u)}\tau(u)/u^{3/2}$ and Mertens for the diagonal up to $D_s^2$. The exponents here do not depend on $B_1$. Choose $B_1$ large enough to absorb the factor $O(M^2L^2)$ from $u_r u_t$ and save $L^{-10}$. Applying (13) proves (11).

For fixed $s$ the separated contribution to the moment is an inner product over odd $k$ of the sum in (11) with $g_R(sk)$. By Cauchy–Schwarz, (11) and unweighted (10), it costs $O(KR L^{-5})$. Summing over at most $2S$ choices of $s$ and $O(L^2)$ scale pairs gives $O(XL^{-3})$. This finishes (8), using $\beta\gg L$ at primes for the weighted case. All implied constants were uniform over the stated powers $A$.

## 13. Two passes through the divisor set

**First pass.** Use $C=M$. Every $r\in\mathcal P_R$ satisfies $Q(2r)$ without a density theorem. Indeed $g\mid (r-1)/2$ in [Y, (2.2)], so [Y, Lemma 3.1(i)] gives a skew conference matrix at $(r-1)/2$. Adding the identity gives a real Hadamard matrix of that order. Here $(r-1)/2\le4X$, and every real Hadamard matrix is also a fourth-root Hadamard matrix. Apply the finite [F2, Proposition 9] at $P=r$.

Outside $O(\mathcal X/\mu)$ targets the number of divisors is at least $\mu/2$ and the absolute value of the inner sum in (8) is at most $\mu/8$. Thus the average of $f_R(m/r)$ over the available divisors is at least $3/4$. Some divisor gives a value at least $1/2$. Lemma 3 excludes at most $O(XL^{-3/2+o(1)})$ additional targets even before the prime restriction. For the rest apply the finite theorem. We have proved both block assertions with relative error
$$
             O(1/\mu)=(\log L)^{-1+o(1)}.
$$
For prime targets $P\le x$, discard $2^\nu>(\log x)^2$ at cost $O(x/(\log x)^2)$ by divisibility of $P-1$ by a common power of two. Discard $m\le\sqrt x$ on the other levels at cost $O(\sqrt x\log\log x)$. Now $L\asymp\log x$, $A=2^\nu\le L^3$ and all dyadic block lengths summed over $\nu$ total $O(x)$. This gives $O((x/\log x)(\log\log x)^{-1+o(1)})$ prime exceptions in the first pass.

**Supplying more fillers.** If $r\equiv1\bmod8$ is a prime successful in the first pass, write $r-1=2^\nu m_0$. A single switch on $H(8m_0)$ suffices to give $Q(4m_0)$. Indeed normalize each first-switch pair on both axes by a signed basis so the two skew permutations are repeated copies of the same quarter turn. The intertwinement makes every cell a rotation cell as in [F2, Lemma 7]. Tensor with the Walsh matrix of order $2^{\nu-3}$ to obtain $Q((r-1)/2)$, and use [F2, Proposition 9] again. This proves $Q(2r)$ with the first-pass error among primes $r\equiv1\bmod8$.

**Second pass.** Use $C=8$, so $\mu\asymp\log L$. Exclude from the divisor set the primes failing the first-pass filler supply just proved. Their reciprocal sum $\eta$ on this grid satisfies
$$
 \eta\ll(\log L)^{o(1)}.
$$
Indeed throughout the grid $\log\log r$ is between $(9/10)\log L$ and $\log L$ up to bounded endpoint errors. The $o(1)$ in the first-pass error can be taken uniform throughout this range, since the lower endpoint tends to infinity. By partial summation the first-pass bound costs at most $(\log L)^{-1+o(1)}$ times $O(\log L)$, including the endpoints.

An arbitrary deletion could destroy cancellation in the separated estimate. We apply (8) **before deletion**. By the last bound of §11 the deleted part alone has second moment $O(\mathcal X(\eta+\eta^2))$ on the sample, using $\beta\gg L$ for primes. This is $O(\mathcal X\mu)$ since $\eta\ll(\log L)^{o(1)}$. The squared triangle inequality therefore gives (8) on the retained set as well. Its reciprocal mass is $\mu'=\mu-\eta\sim\mu$. Use the divisor count of §10 directly on that subset. Outside $O(\mathcal X/\mu)$ exceptions the retained count is at least $\mu'/2$ and the retained centered sum is at most $\mu'/8$ in absolute value. Repeat Lemma 3 and its corollary and the dyadic summation. For the integer sample discard $m\le\sqrt x$ and sum directly over the remaining blocks.

This proves the two-switch bounds of Theorem 1. The three real prime orders follow by the corollary in §2. The first pass needed only the finite skew conference and prime transfer, so this use of the prime conclusion to improve the supply of fillers is noncircular. $\square$

## 14. A faster exceptional bound under (G)

This proof uses §§2–9 and the dyadic summation of §13. We give the details separately to record which estimates need (G). Use the entire grid of §9 with $R\ge L^{10000}$.

**Populated intervals.** By [F1, Proposition 2 and §5.1] under (G), the number of $n\in[N/2,2N]$ with $f_R(n)<1/2$ is
$$
                   O(N\Phi^3 L^{10}/H)=O(N L^{-83}).
$$
Indeed if a block $[s,s+H)$ is deficient in one reduced class, for starts from $s-4H$ to $s-4H+H/L^4$ the discrepancy from $H/\Phi$ exceeds $H/(4\Phi)$. The endpoint change costs only $O((1+H/L^4)L)=o(H/\Phi)$. The intervals of starts are disjoint at each class and lie in $[N/3,3N]$. Apply the integrated squared error bound $O(NHL^6)$, count $H$ integers per deficient block and sum over $\Phi$ classes. Combining with Lemma 3 and summing over divisors, at most $O(XL^{-3/2+o(1)})$ pairs can fail the required cofactor test. This is $o((X/L)(\log L/L)^{1/4})$.

**A divisor bound.** For any subset $\mathcal T$ of the grid primes $r\equiv1\bmod8$, the number of odd $m\in[X,2X)$ with no divisor in $\mathcal T$ is bounded by
$$
 O\left(\mathcal X\exp\left(-\sum_{r\in\mathcal T}\frac1r\right)\right),
$$
where $\mathcal X=X$ for the integer sample, and $\mathcal X=X/L$ if we also require $2^\nu m+1$ prime with $2^\nu\le L^3$. For the prime assertion use [F1, §9.2, equation (10)], which applies to any subset of the extended grid and uses $1/(r-1)$ in the exponential. For the integer assertion use the arithmetic large sieve as in [F2, §4]. At level $l^5$ with $l=\lfloor X^{1/10}\rfloor$ the numerator is $O(X+l^{10})$. The full denominator before truncation is $\prod_{r\in\mathcal T}(1+1/(r-1))$. Under normalized weights a prime enters the product with probability $1/r$. The expected logarithm is at most $\sum_{p\le l}(\log p)/p\le 2\log l$ for large $l$, hence at least $3/5$ of the mass remains at the stated level. This proves the bound.

**First supply of fillers.** Use primes $1\bmod M$ just on the original scales $\exp(L^{9/10})\le R$, $2R\le X^{1/10}$. They all have $Q(2r)$ by [Y, Lemma 3.1(i)] and [F2, Proposition 9] as in §13. Their reciprocal sum is $(\log L)^{1-o(1)}$ by Siegel–Walfisz. The preceding two bounds therefore give the two-switch assertion at odd parts of prime predecessors with at most
$$
             O\left(\frac{x}{\log x}
                       \exp(-c\sqrt{\log\log x})\right)
$$
exceptions for some $c>0$, after the dyadic summation and valuation cutoff of §13. One switch at a successful predecessor gives $Q(4m)$, hence $Q(2P)$ when $P\equiv1\bmod8$ by [F2, Proposition 9]. The failed primes in this class have finite reciprocal sum by partial summation and convergence of $\int_1^\infty e^{-c\sqrt t}\,dt$.

**Full supply.** Take every grid prime $r\equiv1\bmod8$ with $Q(2r)$. By partial summation in that fixed progression the reciprocal sum is now at least
$$
             \tfrac14(\log L-\log\log L)-O(1).
$$
The finite reciprocal loss just proved changes only the constant. Applying the divisor bound gives $O(\mathcal X(\log L/L)^{1/4})$ misses. Add the cofactor failures already bounded and sum over dyadic blocks as in §13. The corollary of §2 proves every real order in Theorem 2 for the same successful prime sample. $\square$

## Scope

Both rates count exceptions to a specific sufficient construction. Neither provides a lower bound on the number of failures of Hadamard existence. The prime family at multiplier 16 has zero density among the positive integers. No improvement to Young's lower density of $1/8$ for real Hadamard orders follows from this family.
