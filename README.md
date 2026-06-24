# AutoVoila

AutoVoila is [Lossfunk's](https://lossfunk.com) autoresearch workflow for beginner and student researchers in ML/AI, now packaged as a Codex-native skill.

[Watch the video session on AutoVoila](https://www.youtube.com/watch?v=ouQELzH5Zqc) or go through the [slides that describe AutoVoila](https://docs.google.com/presentation/d/1vYuz5glxBkTkqQgHIuIldrJYAe0j_2M0xTMxfJ2zRKU/edit?usp=sharing) with examples.

## Use With Codex

Open this repository in Codex and ask:

```text
Use $autovoila-research to start a 2 hour AI/ML research sprint.
```

Codex will use the checked-in repo skill at `.agents/skills/autovoila-research/`. The skill asks for a topic or paper seed, calibrates the plan to your time and compute budget, proposes three candidate research directions, creates a spike folder, runs the research loop, logs the session, and aims to end with a CAISc-style LaTeX paper plus compiled PDF.

All generated work goes under:

```text
all-spikes/<chosen-idea-slug>/
```

## What To Customize

- `.agents/skills/autovoila-research/SKILL.md` - the main Codex-native workflow.
- `.agents/skills/autovoila-research/references/research-philosophy.md` - the research taste and claim-selection rubric.
- `.agents/skills/autovoila-research/assets/draft-format/` - the paper template Codex copies into each spike.
- `AGENTS.md` - repo-level Codex expectations and validation commands.

The root `voila.md` remains as a compatibility entry prompt for people who still paste or load a single file, but Codex should prefer the skill.

## Optional CLI Usage

For a scripted run, use Codex non-interactive mode from the repo root:

```bash
codex exec --sandbox workspace-write 'Use $autovoila-research to start a 2 hour AI/ML research sprint on <topic>.'
```

Use the interactive Codex app or CLI when you want to make the idea-selection step conversational.
