---
name: lit-review-sync
description: Convert paper links, PDFs, or raw notes into structured Markdown summaries, verified BibTeX entries, and related-work matrix rows.
---

# Literature Review Sync Skill

Use this skill whenever the user shares a paper link, PDF, arXiv ID, RFC, or raw reading notes that should be incorporated into the project's literature review.

## Step-by-Step Workflow

For each new related work:

1. **Create a structured summary note** at `notes/lit/<author-year-keyword>.md` (lowercase kebab-case, e.g., `notes/lit/aumasson-2013-blake2.md`) containing these five required sections:
   * **Problem** — What gap or threat model does the work address?
   * **Method** — How does the proposed system, algorithm, or study work?
   * **Key Results** — Quantitative or qualitative findings from the paper.
   * **Limitations** — Assumptions, overhead, or unsolved edge cases.
   * **How Our Project Differs** — Explicit contrast with this hackathon project.

2. **Append a verified BibTeX entry** to `paper/references.bib`.
   * Verify authors, title, venue, year, and DOI/URL from the source material.
   * Use a clean, predictable citation key (e.g., `lastname2024keyword`).
   * Never fabricate authors, venues, page numbers, or DOIs.

3. **Update `notes/related_work_matrix.md`** by appending a 1-row comparison entry linking the reference, its BibTeX key, Problem, Method, Key Results, and How Our Project Differs.

4. **Cross-check consistency.**
   Ensure the BibTeX key in `notes/lit/<author-year-keyword>.md`, `notes/related_work_matrix.md`, and `paper/references.bib` matches identically.
