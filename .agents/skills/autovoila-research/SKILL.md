---
name: autovoila-research
description: "Run Codex-native autonomous AI/ML research sprints from a topic or paper seed to logged experiments and a CAISc-style paper draft. Use when the user asks for AutoVoila, autoresearch, a time-boxed research sprint, ML/AI exploration, research ideas, experiments, or an agent-written paper/PDF."
---

# AutoVoila Research

## Overview

Run a time-boxed AI/ML research sprint that starts from a user seed, sharpens a promising claim, executes feasible experiments, preserves a detailed trace of human and AI contributions, and aims to produce a short LaTeX paper plus compiled PDF.

Always operate inside the current repository. Put all sprint artifacts under `all-spikes/<slug>/`.

## Resources

- Read `references/research-philosophy.md` before judging research ideas or claims.
- Copy `assets/draft-format/` into each spike's `paper/` directory before drafting.
- Use `scripts/init_spike.sh <slug> [topic]` to create the canonical spike structure.
- Use `scripts/audit_env.sh <spike-dir>` to record local compute and tooling.
- Use `scripts/compile_paper.sh <spike-dir> [paper.tex]` when a draft is ready.

## Workflow

### 1. Intake

Collect only the missing essentials:

- Topic, paper seed, or paper set.
- Total time budget. Default to 2 hours.
- Compute/API budget and any hard constraints.
- Target outcome: exploration notes, experiment report, workshop-style paper, or submittable paper.

If the user gives enough context, proceed without more questions. State assumptions in the research log.

### 2. Spike Setup

Choose a short lowercase slug for the selected or provisional idea. Run:

```bash
bash .agents/skills/autovoila-research/scripts/init_spike.sh <slug> "<topic>"
```

Then run:

```bash
bash .agents/skills/autovoila-research/scripts/audit_env.sh all-spikes/<slug>
```

Keep these files current:

- `research-log.md`: progress, decisions, results, surprises, failures, and next actions.
- `prompt-log.md`: exact user prompts, Codex prompts, subagent prompts, and summaries of responses.
- `artifact-index.md`: every generated dataset, script, plot, table, review, draft, and PDF.

### 3. Claim Discovery

Generate several candidate claims or research questions. For each, score:

- Surprisingness to domain experts.
- Fruitfulness if true.
- Ability to foreclose alternative explanations.
- Feasibility under the time, compute, tool, and knowledge budget.

Do a lightweight novelty check when network access is available. If network access is unavailable, mark novelty as unverified and narrow the claim.

### 4. Idea Choice Gate

Present the top 3 ideas to the user. Include:

- The concrete claim.
- Why it might be surprising.
- The minimal experiment that would test it.
- Key confounds and likely failure modes.
- Estimated time and compute.

Wait for the user's choice unless they explicitly delegated the choice. Log the options and the user response.

### 5. Experiment Plan

Before running experiments, write `experiments/plan.md` with:

- Claim and scope.
- Datasets/tasks/models.
- Baselines and ablations.
- Metrics and statistical treatment.
- Seeds and repetition plan.
- Compute estimate.
- Confounds and how the plan addresses them.
- Stop criteria for the time budget.

Prefer experiments that can falsify or sharpen the claim quickly. Avoid broad claims supported by a single benchmark.

### 6. Review Gates

At critical points, use independent critique when available. For substantial runs, explicitly ask Codex to spawn separate subagents for:

- Literature and novelty skeptic.
- Experimental design skeptic.
- Reproducibility engineer.
- AI-conference reviewer.

Each reviewer must read the research philosophy, inspect the spike artifacts, and return blocking issues plus concrete fixes. Log prompts and summaries in `prompt-log.md`, and save detailed reviews under `reviews/`.

If subagents are unavailable or the budget is too small, do the same critiques yourself and label them as self-review.

### 7. Execution

Run experiments in small increments. After each meaningful run:

- Save code, commands, configs, seeds, outputs, and logs.
- Add plots or tables when useful.
- Update `artifact-index.md`.
- Update `research-log.md` with what changed in the claim.

When results contradict the original idea, narrow or pivot the claim rather than forcing a paper-shaped story.

### 8. Drafting

Start paper writing only after there is a cohesive claim with evidence.

Use the copied CAISc template in `paper/`. The main paper should be at most 8 pages excluding references and appendices. Put detailed prompts, session flow, experiment settings, extra plots, ablations, failures, limitations, future work, and AI involvement details in appendices.

Before drafting, write `reviews/pre-draft-review.md` as a skeptical conference review. Fix any issue that would make the work clearly below a workshop bar.

### 9. Final Verification

Run:

```bash
bash .agents/skills/autovoila-research/scripts/compile_paper.sh all-spikes/<slug>
```

Inspect the generated PDF. Do not call the sprint complete until:

- References render.
- Figures and tables appear.
- No TODO markers remain except intentionally documented future work.
- The appendix includes prompt/session disclosure.
- The AI involvement and reproducibility checklists are addressed when the target venue requires them.
- `research-log.md` and `artifact-index.md` reflect the final state.

## Output Contract

End with a concise status report that names:

- Spike directory.
- Main claim.
- Best evidence.
- Known weaknesses.
- Paper/PDF paths, if produced.
- What remains before submission.
