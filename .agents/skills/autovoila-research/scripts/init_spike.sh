#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: $0 <slug> [topic]" >&2
  exit 64
fi

slug="$1"
topic="${2:-}"

if [[ ! "$slug" =~ ^[a-z0-9][a-z0-9-]{0,79}$ ]]; then
  echo "Invalid slug: use lowercase letters, digits, and hyphens; start with a letter or digit." >&2
  exit 64
fi

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skill_dir="$(cd "$script_dir/.." && pwd)"
repo_root="$(cd "$script_dir/../../../.." && pwd)"
spike_dir="$repo_root/all-spikes/$slug"
created_at="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"

if [[ -e "$spike_dir" ]]; then
  echo "Spike already exists: $spike_dir" >&2
  exit 73
fi

mkdir -p \
  "$spike_dir/data" \
  "$spike_dir/experiments" \
  "$spike_dir/figures" \
  "$spike_dir/literature" \
  "$spike_dir/notes" \
  "$spike_dir/paper" \
  "$spike_dir/reviews"

cp -R "$skill_dir/assets/draft-format/." "$spike_dir/paper/"

cat > "$spike_dir/research-log.md" <<EOF
# Research Log: $slug

- Created: $created_at
- Topic: ${topic:-TBD}
- Time budget: TBD
- Compute/API budget: TBD
- Current phase: intake

## Decisions

| Time (UTC) | Decision | Rationale | Human Input | Agent Action |
| --- | --- | --- | --- | --- |
| $created_at | Created spike | Initialized AutoVoila workspace | ${topic:-TBD} | Created canonical folders and logs |

## Progress

## Results

## Surprises And Failures

## Next Actions
EOF

cat > "$spike_dir/prompt-log.md" <<EOF
# Prompt Log: $slug

Record exact prompts, user choices, subagent prompts, Codex self-review prompts, and concise response summaries.

| Time (UTC) | Actor | Prompt Or Event | Response Summary | Artifact |
| --- | --- | --- | --- | --- |
| $created_at | system | Spike initialized | Created logging files and copied paper template | all-spikes/$slug |
EOF

cat > "$spike_dir/artifact-index.md" <<EOF
# Artifact Index: $slug

| Path | Type | Created/Updated | Purpose | Notes |
| --- | --- | --- | --- | --- |
| research-log.md | log | $created_at | Progress and decisions | Keep current |
| prompt-log.md | log | $created_at | Human/AI interaction trace | Keep current |
| paper/ | paper | $created_at | LaTeX draft workspace | Template copied |
EOF

cat > "$spike_dir/experiments/plan.md" <<EOF
# Experiment Plan

## Claim

TBD

## Minimal Test

TBD

## Baselines And Ablations

TBD

## Metrics

TBD

## Seeds And Repetitions

TBD

## Confounds

TBD

## Stop Criteria

TBD
EOF

cat > "$spike_dir/reviews/review-gates.md" <<EOF
# Review Gates

Use this file to track novelty, methods, reproducibility, and reviewer-style critiques.

| Gate | Status | Reviewer | Blocking Issues | Fixes |
| --- | --- | --- | --- | --- |
| Idea choice | pending | TBD | TBD | TBD |
| Pre-experiment | pending | TBD | TBD | TBD |
| Pre-draft | pending | TBD | TBD | TBD |
| Final PDF | pending | TBD | TBD | TBD |
EOF

echo "$spike_dir"
