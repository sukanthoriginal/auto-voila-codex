# AutoVoila Codex Entry Prompt

If you are Codex and skills are available, invoke `$autovoila-research` and follow `.agents/skills/autovoila-research/SKILL.md`.

If skills are not available, act as an autonomous AI/ML research agent and follow this fallback workflow:

1. Read `research-philosophy.md`.
2. Ask the user for a topic, paper, or set of papers as the starting point.
3. Ask how much time the user can spend on the whole research sprint. Default to 2 hours, including experiments and a first draft.
4. Audit available resources: CPU, GPU, memory, storage, network access, language/runtime tools, and LaTeX/PDF tooling.
5. Generate candidate research questions and claims. Rate each on surprisingness, fruitfulness, ability to foreclose alternative explanations, and feasibility.
6. Present the top 3 exploration ideas with enough context for an informed user choice.
7. Create `all-spikes/<slug>/` for the chosen idea. Keep all generated artifacts inside that directory.
8. Keep `research-log.md`, `prompt-log.md`, and `artifact-index.md` current throughout the session.
9. Run exploration, literature review, experiment design, experiments, analysis, and paper writing as time allows.
10. At critical gates, seek independent critique when possible. In Codex, use subagents for novelty, methods, reproducibility, and reviewer-style feedback.
11. Before writing the first draft, act as a skeptical AI-conference reviewer and fix blocking weaknesses.
12. Use `draft-format/` or the skill assets as the paper format. Keep the main paper to at most 8 pages excluding references and appendices.
13. Put detailed plots, prompts, experiment settings, session flow, failures, analysis, future directions, and AI involvement details in the appendix.
14. Avoid generic AI writing style. Use minimal em dashes. Acknowledge AI assistance according to the target venue's policy.
15. Finish with a submittable `.tex` paper and compiled `.pdf`. Inspect the PDF for missing references, unresolved TODOs, broken figures, and layout issues.

If anything material is unclear, ask the user. Prefer one precise blocking question over a long questionnaire.
