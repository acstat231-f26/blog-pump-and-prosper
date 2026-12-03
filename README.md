# Pump and Prosper

STAT 231 Data Science Blog Project  
Amherst College, Fall 2026

**Authors:** Declan DuBois, Tetsuya Tanaka, and Zhi Heng Chen

## Project Overview

This project investigates the relationship between gasoline prices and economic conditions across U.S. states. We combine monthly gasoline prices, weekly earnings, weekly hours, unemployment rates, labor force participation rates, and Consumer Price Index (CPI) data.

The wrangling process produces cleaned, analysis-ready datasets for all 50 states, including inflation-adjusted gasoline prices and weekly earnings.

## Repository Structure

- `raw_data/` — Original datasets and data acquisition scripts.
- `wrangle_data/` — Scripts for cleaning and combining the raw datasets.
- `data/` — Final cleaned datasets ready for analysis.
- `visuals/` — Code for visualizations, tables, and regression analyses.
- `images/` — Images used in the blog.
- `bib/` — Bibliography and citation style files.
- `index.qmd` — Quarto source file for the blog.
- `docs/` — Rendered website files for GitHub Pages.

## Reproducing the Data Wrangling

The main wrangling script is contained in:

`wrangle_data/complete_wrangled_data_group.R`

The script reads the raw files from `raw_data/`, performs the necessary cleaning and transformations, and saves the combined dataset in `data/`. Additional wrangling scripts prepare datasets for the tables, maps, and regressions.

### Requirements

Reproducing the project requires R, Quarto, and the following R packages:

- `tidyverse`
- `lubridate`
- `sf`
- `maps`
- `plotly`
- `DT`
- `broom`
- `knitr`
- `quarto`
- `kableExtra`

### Instructions

1. Open `blog-template.Rproj` in RStudio.
2. Run the following commands in the RStudio Console:

```r
source(
  "wrangle_data/complete_wrangled_data_group.R",
  chdir = TRUE
)

source(
  "wrangle_data/wrangle_gas_price_comparisons_declan.R",
  chdir = TRUE
)

source(
  "wrangle_data/wrangle_state_regressions_tetsuya.R",
  chdir = TRUE
)

quarto::quarto_render(
  "wrangle_data/wrangle_interactive_map_zhi.qmd"
)

quarto::quarto_render()
```

We use `chdir = TRUE` when sourcing the R scripts so that relative file paths are interpreted from the script's directory rather than the current RStudio working directory. This allows the scripts to access the raw datasets and save the processed outputs consistently.

**Reference:** R Core Team. *R Documentation: source — Read R Code from a File, a Connection or Expressions.* https://stat.ethz.ch/R-manual/R-devel/library/base/html/source.html

The scripts use the raw datasets already included in the repository.

### Output Datasets

The wrangling scripts generate four datasets in `data/`:

- `combined_data.csv`
- `gas_price_comparisons.csv`
- `state_regression_data.csv`
- `full_data_for_interactive_map.rds`

The primary dataset, `combined_data.csv`, combines the relevant economic indicators and is imported directly into `index.qmd`.

Gasoline prices and weekly earnings are adjusted to September 2026 dollars using CPI data. Months without available CPI observations are excluded from the inflation-adjusted datasets.

## Contributions

- **Zhi Heng Chen:** Cleaned weekly earnings and hours data and drafted the consolidated wrangling script.
- **Declan DuBois:** Cleaned and inflation-adjusted gasoline prices and documented the wrangling process. Wrote this README.
- **Tetsuya Tanaka:** Cleaned unemployment and labor force participation data and combined the datasets.