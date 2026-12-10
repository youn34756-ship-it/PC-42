#!/bin/sh
set -eu
for src in main supplement; do
  pdflatex -interaction=nonstopmode -halt-on-error "$src.tex" > "$src.build.log"
  pdflatex -interaction=nonstopmode -halt-on-error "$src.tex" >> "$src.build.log"
done
for src in main_zh supplement_zh; do
  xelatex -interaction=nonstopmode -halt-on-error "$src.tex" > "$src.build.log"
  xelatex -interaction=nonstopmode -halt-on-error "$src.tex" >> "$src.build.log"
done
