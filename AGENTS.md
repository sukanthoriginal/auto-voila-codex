# Repository Instructions

This repository packages AutoVoila as a Codex-native research sprint workflow.

## Primary Workflow

- When the user asks to run AutoVoila, start autoresearch, do an AI/ML research sprint, generate research ideas, run experiments, or produce a paper draft, invoke `$autovoila-research`.
- Treat `.agents/skills/autovoila-research/SKILL.md` as the source of truth for the workflow.
- Keep generated research artifacts under `all-spikes/<slug>/`. Do not write experiment outputs, drafts, plots, logs, datasets, or temporary analysis outside the chosen spike directory unless the user explicitly asks.
- Preserve the human/agent boundary by logging user inputs, options presented, choices, prompts, commands, experiment settings, failures, and reviewer feedback.

## Research Standards

- Read the research philosophy before choosing or sharpening claims.
- Calibrate every research plan against the user's topic, time budget, compute resources, and available network/tool access.
- Prefer a small, well-verified claim over a broad claim with weak evidence.
- Before drafting the paper, run an internal review gate that attacks novelty, experimental design, confounds, reproducibility, and framing.
- Before calling a paper done, compile the PDF and inspect it for missing references, broken figures, overfull layout, TODO markers, and checklist completeness.

## Editing This Repo

- Keep this repo lightweight: durable workflow instructions in `SKILL.md`, detailed research taste in `references/research-philosophy.md`, reusable output templates in `assets/`, and deterministic setup/compile helpers in `scripts/`.
- After changing the skill, run the skill validator:

```bash
python3 "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator/scripts/quick_validate.py" .agents/skills/autovoila-research
```

- If script behavior changes, run `bash -n` on all shell scripts and smoke-test `init_spike.sh` on a disposable slug.
