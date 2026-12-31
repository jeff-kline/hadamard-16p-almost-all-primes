# Audit B mapped to H16P, 31 December 2026, 05:13 UTC

No theorem change. One important qualification to Fable's proposed wording in item 1. Do **not** assert $(\log y)1_{y\ {\rm prime}}\ll\beta(y)$ for every prime $y>D_s$ without an upper bound. For fixed X the weight is constant on those primes. H16P §11 already says “on the relevant range”. Keep that qualification, or specify $D_s<y\le X^2$ which covers every application. In particular the existing manuscript is correct on this point.

1. §11, (9). Retain the current hypotheses and number as Lemma 4 if desired. Replace “For distinct roots a term involving multiple forms costs $O(1/p^2)$ by splitting into roots and nonroots.” with the following.

   “Away from slope primes and collisions, two single occurrences on distinct forms have mean $-1/(p-1)^2$. More generally, for a term involving at least two forms, each of at most three roots contributes at most $1/(p(p-1))$ in absolute value to the mean, since at least one other form is nonzero there. On the remaining residues the product is bounded by $(p-1)^{-2}$. Thus the sum of absolute local means including the empty term is $1+b/(p-1)+O(p^{-2})$ away from slopes and collisions. At a collision the union of roots has density at most $b/p$.”

   The remaining Euler product and discrepancy arguments are already present. For clarity add “The weight is nonnegative and dominates a constant multiple of $\log y$ on primes $D_s<y\le X^2$.”

2. §9, Lemma 3. Old “At a fixed scale, except for ... values of $n$ with ...” can become “At a fixed scale, among the $n\in[N/2,2N]$ with $f_R(n)\ge1/2$, at most $O(NL^{-3/2+o(1)})$ fail the following condition.” The proof is already expanded. If adding a collected bound use $O(N(\Phi^2 L\log W/W+\Phi W/H+W^4L^{-38}))$, not the unadjusted 191 bound. Here $H\gg L^{96}>4W^2$ eventually. Fable's 191 error with $L^{11}/\sqrt Y$ used the original grid. The integrated grid uses the safe $L^{12}/\sqrt Y$.
3. §12.1. Before the prime sum add “Uniformly for $q\le L^{B_1}$ and every reduced $\gamma\bmod qM$” (Lemma 5 if desired). Quote Khale (1.2) exactly from the source map. The proof already treats the enlarged conductor, including second-pass classes.
4. §13. After “Adding the identity gives a real Hadamard matrix of that order.” insert “Here $(r-1)/2\le4X$, and every real Hadamard matrix is also a fourth-root Hadamard matrix.” For the deletion step insert “The first-pass error is uniform above the grid minimum, which tends to infinity.”
5. §1. Suggested start “For each odd prime $P$ write $P-1=2^\nu m$ with $m$ odd. For all but $O((x/\log x)\delta(x))$ such primes $P\le x$, a real Hadamard matrix of order $8m$ exists with (1), and the following real Hadamard orders hold for those same primes.” The imports are distinguished in §1.
6. The old residue table of 189 is absent. F1 §9.1 defines the extended grid and §9.2 (10) gives the avoidance bound used in §14. No need to add the 3/16 route.
7. Date is 31 December UTC. The separate audit's local calendar date is 30 December.

These are exposition improvements. In particular retain the original integrated grid and both rates.
