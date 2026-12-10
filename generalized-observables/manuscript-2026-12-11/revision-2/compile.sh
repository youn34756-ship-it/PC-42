#!/bin/sh
set -eu
cd "$(dirname "$0")"
python3 build_manuscript.py
for name in main supplement; do
    pdflatex -interaction=nonstopmode -halt-on-error "$name.tex" > "$name.build.log"
    pdflatex -interaction=nonstopmode -halt-on-error "$name.tex" >> "$name.build.log"
done
for name in main_zh supplement_zh; do
    xelatex -interaction=nonstopmode -halt-on-error "$name.tex" > "$name.build.log"
    xelatex -interaction=nonstopmode -halt-on-error "$name.tex" >> "$name.build.log"
done
