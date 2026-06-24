#!/usr/bin/env bash
set -euo pipefail

spike_dir="${1:-.}"
notes_dir="$spike_dir/notes"
out="$notes_dir/environment.md"

mkdir -p "$notes_dir"

{
  echo "# Environment Audit"
  echo
  echo "- Captured: $(date -u +"%Y-%m-%dT%H:%M:%SZ")"
  echo "- Working directory: $(pwd)"
  echo
  echo "## System"
  uname -a || true
  echo
  echo "## CPU"
  if command -v lscpu >/dev/null 2>&1; then
    lscpu || true
  elif command -v sysctl >/dev/null 2>&1; then
    sysctl -n machdep.cpu.brand_string 2>/dev/null || true
    sysctl -n hw.ncpu 2>/dev/null | awk '{print "logical_cpu_count: " $1}' || true
  else
    echo "CPU details unavailable"
  fi
  echo
  echo "## Memory"
  if command -v free >/dev/null 2>&1; then
    free -h || true
  elif command -v sysctl >/dev/null 2>&1; then
    bytes="$(sysctl -n hw.memsize 2>/dev/null || true)"
    if [[ -n "$bytes" ]]; then
      awk -v b="$bytes" 'BEGIN { printf "memory_gib: %.2f\n", b / 1024 / 1024 / 1024 }'
    else
      echo "Memory details unavailable"
    fi
  else
    echo "Memory details unavailable"
  fi
  echo
  echo "## GPU"
  if command -v nvidia-smi >/dev/null 2>&1; then
    nvidia-smi || true
  elif command -v system_profiler >/dev/null 2>&1; then
    system_profiler SPDisplaysDataType 2>/dev/null || true
  else
    echo "GPU details unavailable"
  fi
  echo
  echo "## Tools"
  for tool in git python3 pip uv conda node npm Rscript latexmk pdflatex bibtex; do
    if command -v "$tool" >/dev/null 2>&1; then
      printf -- "- %s: %s\n" "$tool" "$(command -v "$tool")"
      "$tool" --version 2>&1 | head -n 1 || true
    else
      printf -- "- %s: not found\n" "$tool"
    fi
  done
} > "$out"

echo "$out"
