# someRpackages

A cool collection of R functions for creating cool things.

## Installation

To install from GitHub:

```r
# install.packages("remotes")
remotes::install_github("SimonLabarthe/someRpackages")
```

Or, without installing the package:

```r
source("https://raw.githubusercontent.com/SimonLabarthe/someRpackages/main/load_someRpackages.R")
load_someRpackages()
```

## What is inside

- `create_descriptive_table()` — descriptive statistics table in PDF
- `create_frequency_table_2vars()` — cross-tabulation of two variables
- `create_frequency_table_3vars()` — cross-tabulation of three variables

## The paper

The technical note describing the package is in `paper/someRpackages.Rmd`.

## Citation

Labarthe, S. (2026). someRpackages: R utility functions.
https://github.com/SimonLabarthe/someRpackages

## Licence

MIT.

## This copy (website)

The package as committed on GitHub (`SimonLabarthe/someRpackages`, 2026-10-11).
The paper is `paper/labarthe_2026_somerpackages.qmd`: the October version of the paper (`paper/someRpackages.Rmd`),
moved to the current `create.paper` template (`paper/_quarto.yml`, `paper/main_files/`) and rendered to
`paper/labarthe_2026_somerpackages.pdf`, the PDF the website links to.
The August draft once on the website ("myRpackages", 11 pages) has no source left; it is in the git history of mysite
(`media/labarthe_2026_myrpackages_draft.pdf`).
