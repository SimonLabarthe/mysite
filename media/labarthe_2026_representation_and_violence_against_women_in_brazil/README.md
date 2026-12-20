# Do left-wing or female representatives reduce violence against women? RDD evidence from Brazil

Term paper for *Topics in IR and Data Science* (ETH Zurich, spring 2026), in the `create.project` layout.
The website links to `5_docs/labarthe_2026_representation_and_violence_against_women_in_brazil.pdf`, rendered in this folder.

| folder | what it is |
|---|---|
| `2_scripts/01_data_and_rdd.Rmd` | the whole analysis: downloads the elections (`electionsBR`), cleans, merges, RDD models, figures, tables, checks |
| `3_derived_data/` | the analytic data (`data.rds`) and the three subsamples (`left.rds`, `female.rds`, `left_male.rds`...), IPVAW counts (`vaw.csv`) |
| `4_outputs/` | the figures and tables the analysis wrote |
| `5_docs/` | the paper (`.qmd`), its references; `_quarto.yml` and `main_files/` are the `create.paper` template |

The raw election files (about 470 MB) are not copied: `01_data_and_rdd.Rmd` downloads them again.
It was written to run inside one folder (`local/university/eth/26a/topics_in_ir_and_data_science/project/data`): its paths are relative to that folder.

## Differences with the original (LaTeX, June 2026)

The LaTeX source was not found: the text was taken back from the PDF, the tables from the analysis outputs
(`4_outputs/tables/`, same numbers), the DAG redrawn in TikZ. The text is the same. Changed: the look (the `create.paper`
template), appendices lettered A--F with cross-references instead of "Appendix 7", the abbreviations table,
and the student number and e-mail under the name (dropped, as in the other papers of the site).
