"""Apply Codex's FIX-16P-2 (item 5) and FIX-16P-3..12 to the frozen H16P.md.
Usage: patch_v090.py FROZEN.md FIXDIR OUT.md"""
import sys, re
src, fixdir, out = sys.argv[1:4]
s = open(src, encoding="utf-8").read()
def rep(a, b):
    global s
    assert s.count(a) == 1, ("anchor count", s.count(a), a[:70])
    s = s.replace(a, b)
fix = lambda n: open(f"{fixdir}/FIX-16P-{n}.md", encoding="utf-8").read()
# FIX-16P-2 item 5: Theorem 1 wording
rep("For all but $O((x/\\log x)\\delta(x))$ odd primes $P\\le x$, write $P-1=2^\\nu m$ with $m$ odd. A real Hadamard matrix of order $8m$ exists with (1), and the same primes have the following real Hadamard orders.",
    "For each odd prime $P$ write $P-1=2^\\nu m$ with $m$ odd. For all but $O((x/\\log x)\\delta(x))$ such primes $P\\le x$, a real Hadamard matrix of order $8m$ exists with (1), and the following real Hadamard orders hold for those same primes.")
# FIX-16P-3: Lemma 4 replaces the paragraph from "For $b\le3$ primitive linear forms" through "canceled by normalization."
f3 = fix(3)
new3 = f3[f3.index("**Lemma 4"):].rstrip() + "\n"
i = s.index("For $b\\le3$ primitive linear forms")
j = s.index("canceled by normalization.", i) + len("canceled by normalization.")
assert s.count("For $b\\le3$ primitive linear forms") == 1
s = s[:i] + new3.rstrip("\n") + s[j:]
# FIX-16P-4
rep("At a fixed scale, except for $O(NL^{-3/2+o(1)})$ values of $n$ with $f_R(n)\\ge1/2$, there exist primes $p,e,\\lambda$ with",
    "At a fixed scale, among the integers $N/2\\le n\\le2N$ with $f_R(n)\\ge1/2$, at most $O(NL^{-3/2+o(1)})$ fail the following condition. There exist primes $p,e,\\lambda$ with")
rep("spacing at least $1/(4W^2)$.", "spacing at least $1/(4W^2)$. Here $H\\gg L^{96}$, so $H\\ge4W^2$ for large $X$.")
rep("This proves Lemma 3.", "In total the exception count is\n$$\n \\ll N\\left(\\frac{\\Phi^2 L\\log W}{W}+\\frac{\\Phi W}{H}+W^4 L^{-38}\\right)\n \\ll NL^{-3/2+o(1)}.\n$$\nThis proves Lemma 3.")
# FIX-16P-5
rep("For each fixed $J$ and $L^{J+12}\\le|\\xi|\\le X^2$ one has",
    "**Lemma 5 (prime sum in an enlarged progression).** On the scales of §10, uniformly for $1\\le q\\le L^{B_1}$, every reduced class $\\gamma\\bmod qM$, each fixed $J>0$ and $L^{J+12}\\le|\\xi|\\le X^2$, one has")
rep("This follows from [Y, Lemma 10.1] with modulus $qM\\le L^{B_1+1}$.",
    "**Proof.** We extend the proof of [Y, Lemma 10.1] to modulus $qM\\le L^{B_1+1}$. By [Kh, Theorem 1.1, (1.2)] every Dirichlet character modulo $d\\ge3$ has a nonvanishing $L$-function in the region\n$$\n |t|\\ge10,\\qquad\n \\sigma\\ge1-\\frac1{10.5\\log d+61.5(\\log |t|)^{2/3}(\\log\\log |t|)^{1/3}}.\n$$\nWe apply this with $d=qM$.")
rep("give the assertion for primes.", "give the assertion for primes. $\\square$")
# FIX-16P-6
rep("Adding the identity gives a real Hadamard matrix of that order.",
    "Adding the identity gives a real Hadamard matrix of that order. Here $(r-1)/2\\le4X$, and every real Hadamard matrix is also a fourth-root Hadamard matrix.")
rep("up to bounded endpoint errors.", "up to bounded endpoint errors. The $o(1)$ in the first-pass error can be taken uniform throughout this range, since the lower endpoint tends to infinity.")
# FIX-16P-7: Lemma 2.1
i = s.index("Any two arrays")
j = s.index("maximum cost.", i) + len("maximum cost.")
s = s[:i] + ("**Lemma 2.1 (two arrays of corrections).** In one ordinary group let $h,h'$ be integral arrays in the two directions, of combined norm $N$. Suppose that "
  "(i) each array sums to zero at every marker, "
  "(ii) after summing over markers, each array has zero point degrees and even pair degrees, and "
  "(iii) $C(h)=C(h')^t$. "
  "Then one can add $h,h'$ simultaneously to the two difference arrays using $O(k^3N)$ copies of [Y, (6.3)]. Different ordinary groups can be treated independently in the same copies, at the maximum cost over the groups.") + s[j:]
rep("For the second assertion, [Y, §6.5] uses only these array properties.", "**Proof.** We give the argument of [Y, §6.5] for the stated hypotheses.")
rep("The untouched labelling contributes zero on extra groups.", "The untouched labelling contributes zero on extra groups. $\\square$")
# FIX-16P-8
rep("with this matrix in place of $H$.", "with this matrix in place of $H$. On column labels the switches induce respectively the tag reversal $\\sigma$ and the side exchange $\\tau$ of §3.1. The latter fixes the shared labels $E$ pointwise. The label orbits outside $E$ have size four, and those in $E$ have size two.")
# FIX-16P-9
rep("The symmetric channel matrices commute and $D_0^2+D_1^2=kI$.", "The symmetric channel matrices commute and $D_0^2+D_1^2=kI$. Thus the block $V'$ of [Y, §4.4] equals $V$ because it transposes only the channel matrices. The full transpose is $V^t=I\\otimes D_0-J_p\\otimes D_1$, which need not equal $V$.")
# FIX-16P-10
rep("These are all three incidence facts of §3.2.", "These are all three incidence facts of §3.2. Here same-tag edges may change the bit. The argument for simultaneous hits above replaces the bit-preservation argument in §3.2(2). The corrections in §§5–6 use only the counts indexed by the source bit and the transpose relation.")
# FIX-16P-11
rep("on that side and the two extras.", "on that side and the two extras. Either conference type works, since we use only the zero diagonal, sign entries off the diagonal and $CC^t=PI$.")
# FIX-16P-12: notation note after the display ending v = ell + j
rep(" \\ell=L/2,\\quad j=\\ell-u,\\quad v=\\ell+j .\n$$\n",
    " \\ell=L/2,\\quad j=\\ell-u,\\quad v=\\ell+j .\n$$\nThroughout §§3–7 the scalar $t$ means $k/2$, whereas a superscript $t$ on a matrix denotes transpose. We write $p+1$ explicitly for the side size called $a$ by Young, reserving $a,c$ for the two sparse weights. The omission table $Z$ of §5 is local to that section and distinct from the matrix in Lemma 1. The correction arrays $h$ in §§5 and 6 live on different groups and are chosen separately.\n\n")
open(out, "w", encoding="utf-8").write(s)
print("patched OK")
