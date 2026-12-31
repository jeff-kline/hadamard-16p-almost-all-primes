"""Replace the proof of a stated lemma in paper/body.tex with the ```tex block of a FIX file.
usage: apply_proof_fix.py BODY FIXFILE 'Lemma 4'"""
import sys, re
body, fix, name = sys.argv[1:4]
s = open(body, encoding="utf-8").read()
f = open(fix, encoding="utf-8").read()
blocks = re.findall(r"```tex\n(.*?)```", f, re.S)
assert len(blocks) == 1, len(blocks)
new = blocks[0].strip()
new = re.sub(r"^\\textbf\{Proof\.\}\s*", "", new)
new = re.sub(r"\s*\$\\square\$\s*$", "", new)
head = "\\begin{stmt}{%s}" % name
assert s.count(head) == 1, (name, s.count(head))
i = s.index(head)
a = s.index("\\begin{proof}\n", i) + len("\\begin{proof}\n")
b = s.index("\\end{proof}", a)
assert s.find("\\begin{stmt}", i + 1, a) == -1
s = s[:a] + new + "\n" + s[b:]
open(body, "w", encoding="utf-8").write(s)
print("replaced proof of", name)
