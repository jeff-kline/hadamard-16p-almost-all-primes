"""Convert the markdown subset used in Project 5B notes to a LaTeX body.

Usage: md2tex.py INPUT.md OUTPUT.tex
Drops the title line, date line and the Abstract section; keeps everything
else.  Prints any non-ASCII characters left after mapping.
"""
import re
import sys

UNI_TEXT = {
    "–": "--", "—": "---", "“": "``", "”": "''", "’": "'", "‘": "`",
    "§": r"\ensuremath{\S}", "·": r"$\cdot$", "≤": r"$\le$", "≥": r"$\ge$",
    "×": r"$\times$", "≡": r"$\equiv$", "→": r"$\to$", "≠": r"$\ne$",
    "ö": r"\"o", "é": r"\'e", "…": r"\dots{}", "−": "--",
}
UNI_MATH = {
    "·": r"\cdot ", "–": "-", "−": "-", "≤": r"\le ", "≥": r"\ge ",
    "×": r"\times ", "≡": r"\equiv ", "→": r"\to ", "≠": r"\ne ",
}


def conv_math(s):
    for k, v in UNI_MATH.items():
        s = s.replace(k, v)
    return s


def conv_text(s):
    # links first
    def link(m):
        text, url = m.group(1), m.group(2)
        text = conv_text_plain(text)
        if url.startswith("http"):
            url = url.replace("%", r"\%").replace("#", r"\#")
            return r"\href{%s}{%s}" % (url, text)
        return text  # local files: keep the text only
    out = []
    pos = 0
    for m in re.finditer(r"\[([^\]]+)\]\(([^)\s]+)\)", s):
        out.append(conv_text_plain(s[pos:m.start()]))
        out.append(link(m))
        pos = m.end()
    out.append(conv_text_plain(s[pos:]))
    return "".join(out)


def conv_text_plain(s):
    s = s.replace("\\", r"\textbackslash{}")
    for ch in "%&#_":
        s = s.replace(ch, "\\" + ch)
    s = re.sub(r"\*\*([^*]+)\*\*", r"\\textbf{\1}", s)
    s = re.sub(r"(?<![\w*])\*([^*\s][^*]*?)\*(?![\w*])", r"\\emph{\1}", s)
    s = re.sub(r"`([^`]+)`", r"\\texttt{\1}", s)
    for k, v in UNI_TEXT.items():
        s = s.replace(k, v)
    return s


def inline(line):
    """Convert one line of text with $...$ math and [text](url) links."""
    m = re.search(r"\[([^\]]+)\]\(([^)\s]+)\)", line)
    if m:
        text, url = m.group(1), m.group(2)
        pre, post = line[:m.start()], line[m.end():]
        if url.startswith("http"):
            url = url.replace("%", r"\%").replace("#", r"\#")
            mid = r"\href{%s}{%s}" % (url, inline(text))
        else:
            mid = "" if text.strip() == "Local PDF" else inline(text)
        return inline(pre) + mid + inline(post)
    parts = re.split(r"(\$[^$]+\$)", line)
    res = []
    for p in parts:
        if p.startswith("$") and p.endswith("$") and len(p) > 1:
            res.append(conv_math(p))
        else:
            res.append(conv_text_plain(p))
    return "".join(res)


def table(rows):
    cells = [[c.strip() for c in r.strip().strip("|").split("|")] for r in rows]
    header, body = cells[0], cells[2:]
    n = len(header)
    out = [r"\begin{center}", r"\begin{tabular}{%s}" % ("l" * n), r"\toprule"]
    out.append(" & ".join(inline(c) for c in header) + r" \\")
    out.append(r"\midrule")
    for r in body:
        r = (r + [""] * n)[:n]
        out.append(" & ".join(inline(c) for c in r) + r" \\")
    out += [r"\bottomrule", r"\end{tabular}", r"\end{center}"]
    return out


def convert(lines):
    out = []
    i = 0
    n = len(lines)
    skip_section = False
    list_stack = []  # list types

    def close_lists():
        while list_stack:
            out.append(r"\end{%s}" % list_stack.pop())

    while i < n:
        line = lines[i].rstrip("\n")
        if i == 0 and line.startswith("# "):
            i += 1
            continue
        if re.match(r"^\d+ December 2026", line):
            i += 1
            continue
        m = re.match(r"^(#{2,3}) (.*)$", line)
        if m:
            close_lists()
            level, title = m.group(1), m.group(2).strip()
            skip_section = title.lower() == "abstract"
            if skip_section:
                i += 1
                continue
            mnum = re.match(r"^(\d+)(?:\.(\d+))?\.\s+(.*)$", title)
            if level == "##":
                if mnum:
                    out.append(r"\setcounter{section}{%d}" % (int(mnum.group(1)) - 1))
                    out.append(r"\section{%s}" % inline(mnum.group(3)))
                else:
                    out.append(r"\section*{%s}" % inline(title))
            else:
                if mnum and mnum.group(2):
                    out.append(r"\setcounter{subsection}{%d}" % (int(mnum.group(2)) - 1))
                    out.append(r"\subsection{%s}" % inline(mnum.group(3)))
                else:
                    out.append(r"\subsection*{%s}" % inline(title))
            i += 1
            continue
        if skip_section:
            i += 1
            continue
        # display math
        if line.strip().startswith("$$"):
            close_lists()
            body = []
            first = line.strip()[2:]
            if first.endswith("$$") and len(first) >= 2:
                body = [first[:-2]]
                i += 1
            else:
                if first.strip():
                    body.append(first)
                i += 1
                while i < n and not lines[i].rstrip().endswith("$$"):
                    body.append(lines[i].rstrip("\n"))
                    i += 1
                if i < n:
                    last = lines[i].rstrip()[:-2]
                    if last.strip():
                        body.append(last)
                    i += 1
            text = conv_math("\n".join(body))
            env = "equation*" if r"\tag" in text else None
            if env:
                out.append(r"\begin{equation*}" + "\n" + text + "\n" + r"\end{equation*}")
            else:
                out.append(r"\[" + "\n" + text + "\n" + r"\]")
            continue
        # tables
        if line.startswith("|"):
            close_lists()
            rows = []
            while i < n and lines[i].startswith("|"):
                rows.append(lines[i].rstrip("\n"))
                i += 1
            out += table(rows)
            continue
        # lists
        mb = re.match(r"^(\s*)([-*]|\d+\.)\s+(.*)$", line)
        if mb and not line.strip().startswith("**"):
            kind = "enumerate" if mb.group(2)[0].isdigit() else "itemize"
            if not list_stack or list_stack[-1] != kind:
                close_lists()
                out.append(r"\begin{%s}" % kind)
                list_stack.append(kind)
            out.append(r"\item " + inline(mb.group(3)))
            i += 1
            continue
        if line.strip() == "":
            # a blank line ends a list only if the next non-blank line is not an item
            j = i + 1
            while j < n and lines[j].strip() == "":
                j += 1
            if list_stack and (j >= n or not re.match(r"^\s*([-*]|\d+\.)\s+", lines[j])):
                close_lists()
            out.append("")
            i += 1
            continue
        out.append(inline(line))
        i += 1
    close_lists()
    return out


def main():
    src, dst = sys.argv[1], sys.argv[2]
    with open(src, encoding="utf-8") as f:
        lines = f.readlines()
    body = "\n".join(convert(lines)) + "\n"
    with open(dst, "w", encoding="utf-8") as f:
        f.write(body)
    left = sorted(set(ch for ch in body if ord(ch) > 127))
    print("non-ASCII left:", "".join(left) if left else "none")


if __name__ == "__main__":
    main()
