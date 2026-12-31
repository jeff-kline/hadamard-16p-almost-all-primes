"""One-time conversion of paper/body.tex (v0.9.0) to theorem environments and run-in paragraphs.
After this, paper/body.tex is edited directly."""
import re, sys
p = sys.argv[1]
L = open(p, encoding="utf-8").read().split("\n")
start = next(i for i, l in enumerate(L) if l.startswith(r"\section{From two switches"))
out = L[:start]; i = start
stmt = re.compile(r"^\\textbf\{((?:Lemma|Corollary|Graph lemma)[^}]*)\}\s*(.*)$")
while i < len(L):
    m = stmt.match(L[i])
    if m:
        j = next(k for k in range(i + 1, len(L)) if L[k].startswith(r"\textbf{Proof.}"))
        body = [m.group(2)] + L[i + 1:j]
        while body and body[-1].strip() == "": body.pop()
        head = m.group(1).rstrip(".")
        name = re.match(r"(Lemma [0-9.]+|Corollary|Graph lemma)", head).group(1)
        title = head[len(name):].strip()
        if title.startswith("(") and title.endswith(")"): title = title[1:-1]
        out += [rf"\begin{{stmt}}{{{name}}}{{{title}}}"] + body + [r"\end{stmt}", ""]
        k = next(k for k in range(j, len(L)) if "$\\square$" in L[k])
        pr = L[j:k + 1]
        pr[0] = pr[0].replace(r"\textbf{Proof.} ", "", 1)
        pr[-1] = pr[-1].replace(r" $\square$", "").replace(r"$\square$", "")
        out += [r"\begin{proof}"] + pr + [r"\end{proof}"]
        i = k + 1; continue
    m2 = re.match(r"^\\textbf\{([^}]*)\.\}\s*(.*)$", L[i])
    if m2:
        out.append(rf"\paragraph{{{m2.group(1)}.}} {m2.group(2)}"); i += 1; continue
    out.append(L[i]); i += 1
open(p, "w", encoding="utf-8").write("\n".join(out))
print("converted")
