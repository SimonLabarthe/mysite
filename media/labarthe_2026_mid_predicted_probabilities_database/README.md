# Militarised Interstate Dispute Predicted Probabilities Dataset

Quarto replication of Labarthe (2026), final project for *Method IV* (ETH Zurich, spring 2026).
The website (`projects.html`, `index.html`) links directly to the PDF rendered in this folder: render the paper and the PDF is already in place.

## Files

| file | what it is |
|---|---|
| `labarthe_2026_mid_predicted_probabilities_database.qmd` | the paper (text, equation, tables, figures) |
| `references.bib` | the 5 references, from the Zotero export of the original project |
| `figures/` | the 4 figures, made by the original analysis (`graphs/` of the project): PDF for the PDF, PNG for Word |
| `_quarto.yml`, `main_files/` | **the template**: format, look (`header.tex`), reference style (`apa.csl`), word count, abbreviations. Do not edit them here: they are replaced by `create.paper::update_papers()` |

Render: open the `.qmd` in RStudio and click Render, or `quarto render labarthe_2026_mid_predicted_probabilities_database.qmd --to pdf`.
No R code runs in the paper: it needs only Quarto and LaTeX.

The analysis itself (data, models, predictions) is in `local/university/eth/26a/method_4/project`
(`METHOD IV DATA.Rmd` builds the data, `METHOD 4 PROJECT.Rmd` fits the models); the datasets are on
GitHub: `SimonLabarthe/Militarised-Interstate-Dispute-Predicted-Probabilities-Dataset`.

## Kept up to date automatically

`main_files/paper.yml` registers this paper with `create.paper`: `update_papers()` gives it the new
`_quarto.yml` and `main_files/` when the template changes, renders it, commits it with its PDF and
pushes the website. A paper with uncommitted changes (other than its PDF) is skipped, so commit your
edits to the `.qmd` first.

## Differences with the original (LaTeX, May 2026)

The LaTeX source of the original was not found: the text was taken back from the PDF
(`LABARTHE_METHOD_4_Report.pdf`). The text is the same. Only these changed:

- **Look**: the `create.paper` template instead of the original preamble; abbreviations table in the appendix.
- **Download code**: the original read the data from `github.com/.../blob/main/...rds`, a web page
  that `read_rds()` cannot read; the paper now uses the raw file (`raw.githubusercontent.com/.../main/...rds`),
  as the analysis does.
- **Reference**: Miller (2022) title printed as *peacesciencer* (the original showed `{peacesciencer}`).
- The student number under the author's name was dropped, as in the other papers of the site.
