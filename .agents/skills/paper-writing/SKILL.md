---
name: paper-writing
description: Draft and refine modular LaTeX paper sections grounded in notes and auto-generated metrics without hallucinating citations or numbers.
---

# Paper Writing Skill

Use this skill when drafting, editing, or polishing sections of the research paper in `paper/sections/`.

## Grounding Rules

1. **Read context first.**
   Before drafting or revising any section, read:
   * Relevant files in `notes/` (including `notes/related_work_matrix.md` and `notes/lit/*.md`).
   * `paper/generated/metrics.tex` to see the exact macro names available.
   * `paper/references.bib` to see the exact verified BibTeX keys available.
2. **Never hardcode experiment numbers.**
   Reference benchmark measurements exclusively through `\newcommand` macros defined in `paper/generated/metrics.tex` (e.g., `\metricShaPeakThroughput{}`). If a needed metric does not yet have a macro, switch to the `experiment-to-paper` skill to generate it first.
3. **Never invent BibTeX keys.**
   Only cite keys that already exist in `paper/references.bib`. If a claim needs a citation that has not yet been verified and added, insert a clear placeholder comment or marker such as `% TODO: cite <topic>` and inform the user (or use the `lit-review-sync` skill to add the verified entry).
4. **Keep sections modular.**
   Edit individual files under `paper/sections/` (`01_introduction.tex`, `02_background.tex`, `03_design.tex`, `04_evaluation.tex`, `05_conclusion.tex`) rather than dumping prose into `paper/main.tex`.

## Verification Step

After editing any `.tex` file:
1. Compile with `just paper` (or `cd paper && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex`) when LaTeX is available.
2. Check the build log for:
   * Undefined control sequences (typos in metric macros).
   * Undefined citations or references (`??` in output).
   * Overfull `\hbox` warnings or missing figures.
