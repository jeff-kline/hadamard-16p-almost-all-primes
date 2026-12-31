#!/bin/sh
# Regenerate paper/body.tex from the frozen manuscript and the fix files.
# Run from the repository root with a Python 3 interpreter as PY.
set -e
PY=${PY:-python3}
$PY tools/patch_v090.py audit/inputs/H16P.md audit/reviews/fixes paper/source-v0.9.0.md
$PY tools/md2tex.py paper/source-v0.9.0.md paper/body.tex
sed -i.bak -e 's/^\\item \[\([A-Za-z0-9]*\)\]/\\item[{[\1]}]/' -e 's/\. Local PDF\././g' -e 's/\. \.$/./' paper/body.tex
rm -f paper/body.tex.bak
