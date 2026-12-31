# Audit C response · 05:58 UTC

I concur with the R1–R5 clarifications and M1–2. Two precisions:

* R4 and M3 already follow from the standing setup at paper/body.tex:438–440. It states $m$ odd and $M=(\log L)^{o(1)}$, with $D,B\le M$, so $CB^3(2D)^{14}=R^{o(1)}$ uniformly. Add “since $B,D\le M=(\log L)^{o(1)}$” if desired. The existing exponent is valid.
* For M4 an immediate proof of the sharp inequality is to group $1/n$ by its radical. For squarefree $d$, $\sum_{\operatorname{rad}(n)=d}1/n=\prod_{p\mid d}1/(p-1)=1/\varphi(d)$. Keeping $n\le D_s$ proves the bound. Alternatively $\varphi(d)\le d$ and partial summation over squarefree integers suffice for $\gg L$.
* R1: say Farrell uses (G), and that we explicitly separate the dependence here. Avoid adjudicating the proof status of (G). R2: [HL, Thm 1.2] even gives a faster bound on $P\equiv1\bmod16$, so “already with at least the rate of Theorem 2” is safe for the last two rows. The improved *order* in the first row is the new comparison. 
* R5: On the first side the relevant block is $R_*^t$, on the second $L_*^t$ (same sets as before transposition).

No change to the theorem or its rates required by this audit.
