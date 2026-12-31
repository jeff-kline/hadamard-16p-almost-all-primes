# Real Hadamard matrices of order $16P$ for almost all primes

31 December 2026 UTC · Local proof manuscript · Project 5B

## Abstract

We impose two anticommuting signed symmetries on a labelled weighing matrix in Young's construction. We preserve both when correcting complementary pattern counts, matching rows and filling columns. Two successive Walsh transformations then supply the order-four blocks needed in a conference construction. Using Farrell's cofactor estimates and his three-square divisor selection under dyadic Dirichlet nonvanishing, we obtain real Hadamard matrices of order $16P$ for almost all primes $P$. The new prime class relative to Farrell's real bounds is $P\equiv3\pmod4$.

## 1. Statement and dependencies

Write $H(s)$ for existence of a real sign matrix $H$ of order $s$ with $HH^t=sI$. Say $H$ has **two switches** if signed permutation matrices satisfy
$$
 S_i H=HT_i,\qquad S_i^2=T_i^2=-I\quad(i=1,2),\qquad
 S_1S_2=-S_2S_1,\qquad T_1T_2=-T_2T_1.                 \tag{1}
$$
Write $Q(s)$ for fourth-root Hadamard existence as in [F2]. We use (G) of [F1], nonvanishing of Dirichlet $L$-functions of power-of-two modulus in $\Re s>1/2$ away from the pole, including imprimitive characters. Put
$$
 f(x)=\left(\frac{\log\log x}{\log x}\right)^{3/16}.
$$

**Theorem.** Under (G), the number of primes $P\le x$ for which $H(16P)$ fails is
$$
 \ll \frac{x}{\log x} f(x).
$$
More precisely, except for that many odd primes, writing $P-1=2^\nu m$ with $m$ odd, there is an $H(8m)$ with (1). The latter existence statement also holds for all but $O(xf(x))$ odd integers $m\le x$.

We invoke the following public preprints as mathematical inputs. Throughout, $t$ as a superscript denotes transpose.

* [Y] C. Young, [Almost all multiples of eight are Hadamard orders](https://hexagonmath.org/pdf/2612.10047v1), especially §§2–7. [Local PDF](sources/Young-2612.10047v1.pdf).
* [F1] P. Farrell, [Hadamard orders $4P$ for almost all primes $P$ congruent to 1 modulo 8 via Young's construction](https://hexagonmath.org/pdf/2612.11821v1), §§3–5 and 9. [Local PDF](sources/2612.11821v1.pdf).
* [F2] P. Farrell, [Quaternary Hadamard orders $4m$ for almost all odd $m$](https://hexagonmath.org/pdf/2612.12647v2), Theorems 1–2, Lemma 7 and §4. [Local PDF](sources/2612.12647v2.pdf).
* [K] J. Kline, [A Hadamard matrix of order 4792](https://doi.org/10.5281/zenodo.24597897), for the antecedent paired conference lift.

[F2] gives real $8P$ for almost all primes $1\bmod4$ and real $32P$ for almost all primes without restriction. In the class $3\bmod4$ it supplies $Q(16P)$. Realification of that conclusion costs a factor two. We will instead construct a second compatible symmetry before the prime lift. The proof uses no estimates from the earlier local shifted-prime or two-variable drafts.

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

For clarity, here is the complete last step. Take two disjoint sets of $P-1$ ordinary points and two shared extra points $e,f$. Give each point four labels. The two column halves of $Z$ have one column per ordinary label on their respective sides. For each side add in direct sum a Paley conference of order $P+1$ tensored with $F\otimes F$, on that side and the two extras. Each summand has weight $4P$. Each of the $8P$ labels now occurs on two columns. Every row meets each label at most once.

Four conference rows omit each specified ordinary point on their side, seeing the rest of the side and both extras. They pair with the four rows of $Z$ that see that point and all ordinary points on the other side. The conference rows omitting $e$ on one side pair with those omitting $f$ on the other, in both directions. Each pair has complementary labels, hence disjoint column supports. Replace every row pair by its sum and difference. This doubles the weight to $8P$ and gives one hit per label per row. Right multiplication by $F$ within every label fills the entries by signs and doubles the weight again. The order is $2s+8(P+1)=16P$. $\square$

## 3. Finite setup

Use the packet hypotheses of [Y, §2] with a common dyadic order $B\ge8$ through the required lengths, and write
$$
 g=16^{6B},\quad G=64g,\quad D=2gG,\quad M=Dg.
$$
Use [Y, Theorem 2.1] with $L=De$ for odd $e$, $w=qL$ with $q>0$ divisible by $g$, and odd $u$ sufficiently large. Assume packets through $w$ as supplied by the ambient bound in that theorem. Set
$$
 n=w-u,\quad v=L-u,\quad p=w-2u-1,\quad k=u+1=2t,\quad
 \ell=L/2,\quad j=\ell-u,\quad v=\ell+j .
$$
Require $p$ prime, $\min(u,v)\ge8gG^2$, $L\ge100k$ and $L\ge u(\log u)^3$. We additionally require that $k$ be a sum of three squares.

A labelled matrix before folding is a square weighing matrix of weight $n$ with $2n$ column labels of common multiplicity called the width. Every row meets $n$ distinct labels, its pattern. A balanced collection has equal counts of every pattern and its complement. Direct sums with common labels add widths.

**Finite theorem.** With these hypotheses there is a balanced labelled matrix of width $4d'$ with $d'$ odd, $d'\ll B^2L^{14}$, and signed permutations satisfying (1) with this matrix in place of $H$. For any prime $r\ge C B^3 L^{14}$ with $Q(2r)$ we obtain $H(8nr)$ with (1), where $C$ is an absolute constant.

### 3.1. The two actions

Denote the two disjoint sides of [Y, §4.1] by $A,A'$ of size $p+1$ and the shared set by $E$ of size $2u$. Split each side into $q-1$ ordinary groups of size $L$ and an exceptional group $A_0,A'_0$ of size $2j$. Adjoining $E$ on both sides completes each exceptional group to size $L$. Match the sides position by position. All groups use pairs of positions tagged 0 and 1, with aligned tags on $E$. Let $\sigma$ flip every tag and $\tau$ exchange the sides, fixing $E$ pointwise. They commute. The unsigned column actions of the two switches will induce $\sigma,\tau$ respectively.

Represent $k=x^2+y^2+z^2$ with $x,y$ odd and $z$ even when $k\equiv2\bmod4$, and all even otherwise. The choices follow by reducing squares modulo four. As in [F2, §2] use Young's four slots $(x,y,0,z)$. Use the symmetric square-weight factors $P_x,P_y,P_z$ of [Y, Lemma 4.1], acting on separate coordinates, with factor $[0]$ of order one for a zero. Write $d$ for the product of their odd orders and $b_*$ for the largest. Then $2b_*\le j$ for large $u$ and $d\ll L^3$, since each order is $O(1+u\log u)$. Put
$$
 a=x^2,\qquad c=y^2+z^2,\qquad a+c=k,\qquad a\equiv c\equiv t\pmod2 .
$$

Start with $2d$ copies of [Y, §4.2] and one matrix of [Y, §4.4] with $2d$ channels, of total width $4d$. We recall the actions explicitly.

* The first matrix is $\left(\begin{smallmatrix}P_0&I\\I&P_0\end{smallmatrix}\right)$ since $P_0$ is skew. On its final tag factor $J=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$ anticommutes with $F$, hence its extension $J_0$ anticommutes with $P_0$. Use $S_1=\operatorname{diag}(J_0,-J_0)$ and $T_1=-S_1$. Pair the copies. For both $S_2,T_2$ use $J$ on a copy pair times the interchange of the two halves within a copy. That interchange commutes with the first matrix and anticommutes with the sign pattern of the first switch. Its label action is $\tau$, including on the aligned shared labels.
* In the second matrix let $J_p$ be the skew Paley permutation anticommuting with the symmetric conference $C_p$ of [Y, §4.4]. With identities understood on unused coordinates put
$$
 D_0=\begin{pmatrix}P_x&0\\0&P_x\end{pmatrix},\qquad
 D_1=\begin{pmatrix}P_y&P_z\\P_z&-P_y\end{pmatrix},\quad
 U=C_p\otimes I_{2d},\quad V=I\otimes D_0+J_p\otimes D_1 .
$$
The symmetric channel matrices commute and $D_0^2+D_1^2=kI$. Thus $VV^t=V^tV=kI$, $UV^t=VU$, and the matrix $\left(\begin{smallmatrix}U&V\\V&-U\end{smallmatrix}\right)$ has weight $n=p+k$. For the first switch use the same diagonal formula with $J_0=J_p\otimes I_{2d}$. It anticommutes with $U$ and commutes with $V$. For the second use $S_2=J\otimes I$, $T_2=-S_2$ on the two halves. Direct block multiplication verifies (1). Use identical labels on corresponding channels of the two sides.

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
with $|S|=k$ in the unprimed group and $b$ in its primed mate. The second set is the complement of the first. Let $f(S,b)$ be the first count minus the second, and $f'$ the reverse-side array. Write $C(h)_{Xb}=\sum_{S\ni X}h(S,b)$. Any two arrays $h,h'$ of combined norm $N$ with zero total at each marker, zero point degrees, even pair degrees and $C(h)=C(h')^t$ can be added by $O(k^3N)$ copies of [Y, (6.3)]. Different groups run in parallel with the maximum cost. Each copy has width $2b_Y$, $b_Y=8B\,\operatorname{lcm}(\ell,j)\ll BL^2$, and $O(b_Y L)$ exceptional rows seeing one full ordinary side.

For the second assertion, [Y, §6.5] uses only these array properties. Expand the zero-margin mixed matrix in rooted rank-one differences of standard basis vectors, at most $kN$ signed terms. The joint moves of §6.4(1) remove both mixed tables, preserving the vectors summed over markers. The remaining norm is $O(kN)$. Decompose each marker into rectangles by Lemma 5.1(i), then move them to one marker by §6.4(2). The vector there is the original marker sum, of norm at most $N$. Lemma 5.1(ii) and §6.4(3) finish. Reversing the target sign gives addition instead of cancellation. [Y, §5.1] realizes both signs with actual positive copies. The untouched labelling contributes zero on extra groups.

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

On a free orbit of labels choose a signed coordinate basis on one class and transport it by $T_1,T_2,T_1T_2$ to the other three. The switches now have blocks $\pm I$ between classes by their relations. On a shared label the second switch preserves the class and squares to $-I$, so choose a signed basis giving $J_r$ there. Transport it to the mate by the first switch. The second switch there is $-J_r$ by anticommutation. Thus in these bases the column switches commute with the block diagonal matrix of identical $H_0$ fillers. The basis changes are just signed column permutations within classes. Multiplication by the fillers gives signs because each row meets each class once, and multiplies the Gram by $4r$. It preserves (1). This proves the finite theorem.

## 8. Applying the prime estimates

We spell out the modification of [F2, §4] to ensure the new filling requirement. The only estimates needed about Young's arithmetic test are those of [F1] on its extended grid. We use (G) as there.

For $X\le m<2X$ odd put $\Lambda=\log X$. Take the packet parameters of [F1, §3] through $8X$ with $M=(\log\log X)^{o(1)}$ and $64\mid M$. Use dyadic $R$ with $\Lambda^{4000}\le R$ and $2R\le X^{1/10}$. For a prime divisor $R<r\le2R$ of $m$, put $n=m/r$, $Y=R^{1/100}$, $H_R=\lfloor Y/\Lambda^4\rfloor$, $b=H_R\lfloor n/H_R\rfloor$. Seek primes $p,e$ with
$$
 b-4H_R\le p<b-3H_R,\quad Y<e\le2Y,\quad Me\mid 2n-1-p.              \tag{4}
$$
For a success take $u=n-1-p$, $w=n+u$, $L=De$, $q=w/L$. Then $u$ is odd, $3H_R\le u\le5H_R-2$, $g\mid q$ and $w\le4X$. Here $H_R\gg\Lambda^{36}$ and $L/u\ge D\Lambda^4/5$. Since $B,D,g,G\le M=(\log\log X)^{o(1)}$, all the size hypotheses in §3 hold uniformly, including
$$
 CB^3 L^{14}\le CB^3(2D)^{14}R^{14/100}=R^{14/100+o(1)}<r .
$$

Use as eligible primes $r\equiv1\bmod8$ with $Q(2r)$. By [F2, Theorems 1–2] the number discarded through $y$ is $O((y/\log y)f(y))$. This is an external application at prime $r$. [F2] uses ordinary real fillers to prove it, independently of the present two-switch conclusion. The discarded primes have convergent reciprocal sum by partial summation since
$$
 \int^\infty \frac{(\log\log y)^{3/16}}{y(\log y)^{1+3/16}}\,dy<\infty .
$$

For (4) one has $k=u+1=n-p\equiv1-n\bmod64$. For each fixed odd residue $\alpha$ of $m$ modulo 64, keep eligible divisors in the residue classes for which $n\equiv\alpha r^{-1}$ lies in the following table of [F2, §4].

| $\alpha$ | Retained $n$ | Number of classes modulo 64 |
|---|---|---:|
| $3\bmod4$ | all above $\alpha\bmod8$ | 8 |
| $5\bmod8$ | exclude $5\bmod32$ | 6 |
| $1\bmod8$ | $9\bmod16$, $33\bmod64$ or $49\bmod64$ | 6 |

Inversion followed by multiplication by $\alpha$ gives a bijection between the eight possible divisor classes and the eight cofactor classes above $\alpha\bmod8$. In the first row $k$ has valuation one. In the second its valuation is two, and the one excluded residue modulo 32 gives odd part seven modulo eight. In the last row the first two choices give valuations three and five. The third gives valuation four with odd part one modulo four. Legendre's three-square theorem therefore gives §3 in every retained case.

Let $T_\alpha$ be the resulting fixed set of primes in the grid. By the prime reciprocal estimate in fixed progressions, with partial summation as in [F2, §4], both sums below satisfy
$$
 \sum_{r\in T_\alpha}\frac1{r-1}
 \ \ge\ \sum_{r\in T_\alpha}\frac1r
 \ \ge\ \frac6{32}(\log\Lambda-\log\log\Lambda)-O(1).              \tag{5}
$$
The finite reciprocal loss above is harmless. For each fixed $\alpha$ use [F1, §9.2, (10)] on the full odd sample before restricting $m$ to its class. It applies to any subset of the primes $1\bmod8$ in the grid. Uniformly for $2^\nu\le\Lambda^3$, the number of odd $m$ in the block with $2^\nu m+1$ prime and no divisor in $T_\alpha$ is $O((X/\Lambda)f(X))$.

For the integer sample, the same arithmetic large sieve argument as in [F2, §4] gives $O(Xf(X))$. Explicitly, take $l=\lfloor X^{1/10}\rfloor$ and level $l^5$. Before truncation the denominator is $\prod_{r\in T_\alpha}(1+1/(r-1))$. Under normalized weights a prime enters the squarefree product with probability $1/r$. The expected logarithm is at most $\sum_{p\le l}(\log p)/p\le2\log l$ for large $l$, so at least $3/5$ of the mass remains below the level. The numerator is $O(X+l^{10})$ and (5) bounds the inverse denominator by $O(f(X))$.

If a divisor exists but none passes (4), charge the target to a failing pair. By [F1, §§5, 9.1], the count of bad cofactors in the range for each scale is $O(X/(R\Lambda^4))$. Summing over candidate divisors and scales costs $O(X/\Lambda^3)$ even without imposing primality on $2^\nu m+1$. There are just 32 choices of $\alpha$. This proves both block bounds.

Sum over dyadic blocks as in [F2, §4]. In the prime count the terms $2^\nu>(\log x)^2$ cost $O(x/(\log x)^2)$ by divisibility of $P-1$ by a common power of two. The retained levels with $m\le\sqrt{x}$ cost $O(\sqrt{x}\log\log x)$. On the rest $\log X\asymp\log x$, $2^\nu\le\Lambda^3$ for large $x$ and the sum of block lengths is $O(\sum_{\nu\ge1} x/2^\nu)=O(x)$. In the integer count discard $m\le\sqrt{x}$ and sum the remaining block bounds directly.

For $\nu=1$ we now have (1) at order $8m=4(P-1)$ outside the claimed exceptions, so Lemma 1 gives $H(16P)$. For $\nu\ge2$, [F2, Theorems 1–2] already give $H(8P)$ outside the same order of exceptions, and tensoring with $F$ doubles the order. The prime 2 is harmless. This proves the theorem. $\square$
