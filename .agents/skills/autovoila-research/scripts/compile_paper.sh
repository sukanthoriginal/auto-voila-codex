#!/usr/bin/env bash
set -euo pipefail

spike_dir="${1:-.}"
tex_arg="${2:-}"
paper_dir="$spike_dir/paper"

if [[ ! -d "$paper_dir" ]]; then
  echo "Paper directory not found: $paper_dir" >&2
  exit 66
fi

cd "$paper_dir"

if [[ -n "$tex_arg" ]]; then
  tex_file="$tex_arg"
else
  tex_file="$(find . -maxdepth 1 -name '*.tex' ! -name 'caisc_2026.tex' | sort | head -n 1)"
  if [[ -z "$tex_file" ]]; then
    tex_file="$(find . -maxdepth 1 -name '*.tex' | sort | head -n 1)"
  fi
fi

if [[ -z "$tex_file" || ! -f "$tex_file" ]]; then
  echo "No .tex file found in $paper_dir" >&2
  exit 66
fi

base="${tex_file%.tex}"
base="${base#./}"

if command -v latexmk >/dev/null 2>&1; then
  latexmk -pdf -interaction=nonstopmode -halt-on-error "$tex_file"
elif command -v pdflatex >/dev/null 2>&1; then
  pdflatex -interaction=nonstopmode -halt-on-error "$tex_file"
  if [[ -f "$base.aux" ]] && grep -q '\\citation' "$base.aux" 2>/dev/null && command -v bibtex >/dev/null 2>&1; then
    bibtex "$base" || true
  fi
  pdflatex -interaction=nonstopmode -halt-on-error "$tex_file"
  pdflatex -interaction=nonstopmode -halt-on-error "$tex_file"
else
  echo "Neither latexmk nor pdflatex is available." >&2
  exit 69
fi

pdf="$paper_dir/$base.pdf"
if [[ ! -s "$pdf" ]]; then
  echo "Expected PDF was not produced: $pdf" >&2
  exit 70
fi

echo "$pdf"
