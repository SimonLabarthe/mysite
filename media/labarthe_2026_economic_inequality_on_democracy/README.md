# Economic Inequality and Democratic Backsliding: A Scoping Review

Quarto replication of Labarthe (2026), term paper for *Democracy* (ETH Zurich, autumn 2025).
The website (`projects.html`, `index.html`) links directly to the PDF rendered in this folder: render the paper and the PDF is already in place.

## Files

| file | what it is |
|---|---|
| `labarthe_2026_economic_inequality_on_democracy.qmd` | the paper (text, tables, figure) |
| `references.bib` | all references: the paper's own `.bib` (= Zotero collection `25b/democracy`) + 8 reviewed studies it missed, taken from their DOI |
| `data/extraction.csv` | the coded database: one row per reviewed study (23 studies), with its key in `references.bib` |
| `figures/d3_prisma.png` | PRISMA flow diagram (made in Lucidchart) |
| `_quarto.yml`, `main_files/` | **the template**: format, look (`header.tex`), reference style (`apa.csl`), word count, abbreviations. Do not edit them here: they are replaced by `create.paper::update_papers()` |

Render: open the `.qmd` in RStudio and click Render, or `quarto render labarthe_2026_economic_inequality_on_democracy.qmd --to pdf`.
Needs only base R and `knitr`.

## Kept up to date automatically

`main_files/paper.yml` registers this paper with `create.paper`. Every day the Windows task
`update_site_papers` runs `polybox/personal/project/website/update_papers/update_site_papers.R`:

1. if the template in the `create.paper` source folder changed, it reinstalls `create.paper`;
2. `update_papers()` gives this paper the new `_quarto.yml` and `main_files/`, renders it,
   commits it with its PDF, and pushes the website. a render you made yourself (RStudio Render
   button) is committed and pushed the same way.

A paper with uncommitted changes (other than its PDF) is skipped, so commit your edits to the `.qmd` first.

## Differences with the original (LaTeX, 2026-02-01)

The text is the same. Only these changed:

- **Look**: the `create.paper` template instead of the original preamble.
- **Citations fixed**: the original cited Lee & Han (2025), a paper on land inequality that is not in
  the corpus, where it meant Lee (2024) (Trump; World Values Survey) or Lee & Han (2024) (loneliness,
  anomie), and one citation was broken (`lee_maping_2025`, printed as "empty citation").
- **References**: the 24 reviewed studies are all listed (`nocite`), not only those cited in the text.
  The original's Table 1 lists 23 studies; Rau & Stokes (2025) is the 24th, discussed in the text only.
- `Houle (2024)` is now a chapter of *The Routledge Handbook of Autocratization*, `Dahl (1971)` a book.
