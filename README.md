# Where Construction’s AI-Use Gap Shows Up

An applied econometrics project using published U.S. Census Bureau data. Is reported AI use lower in construction than in other sectors, and does the gap vary with firm size?

## Results

Construction’s reported AI use was estimated to be **8–11 percentage points lower** across groups with fewer than 100 employees. The estimated difference was **0.86 points** at 250 or more employees. The gap generally narrows with size, but not in every step. Excluding the three waves starting October 19, 2026, when the survey wording changed, altered no estimate by more than 0.40 percentage points.

| Employees | Full sample (pp) | Before Oct. 19, 2026 (pp) |
|---|---:|---:|
| 1–4 | −10.57 | −10.60 |
| 5–9 | −9.90 | −10.04 |
| 10–19 | −8.87 | −8.49 |
| 20–49 | −8.08 | −7.68 |
| 50–99 | −9.91 | −9.81 |
| 100–249 | −7.17 | −7.38 |
| 250+ | −0.86 | −0.96 |

## Data and method

The [Census Business Trends and Outlook Survey](https://www.census.gov/hfp/btos/data_downloads) publishes estimates by sector and firm employment size. The included CSV is a saved extract of aggregate sector × size × survey-wave estimates. The outcome is the percentage of businesses reporting AI use in any business function over the survey’s two-week reference period. Missing estimates are not coded as zero.

The model is equal-weight ordinary least squares with size-by-wave fixed effects and separate construction coefficients for seven size categories. It compares construction with the other observed sectors in the same size category and wave, not with a national firm-weighted average. The full sample contains 2,642 rows across 27 waves, including 179 size-by-wave groups with a usable construction and nonconstruction comparison. The restricted sample contains 2,342 rows across 24 waves and 158 such groups.

These are descriptive point estimates, not causal effects or statistical significance claims. Sector estimates recur over time, construction is one sector, and the comparison set can vary when estimates are missing. A small estimated gap for the largest firms does not establish equal rates.

## Reproduce

Run `Rscript analysis.R` from this directory. No add-on packages are required. The script generates `results.csv` and `construction-ai-use-gap.png`. It reproduces the analysis from the supplied CSV, not the original workbook extraction.

CSV columns: `sector` (Census sector code, 23 = construction), `size` (A–G in the table order), `period` (Census wave code), `start` and `end` (wave dates), `pct` (published AI-use share, 0–100), and `census_se` (published sampling standard error, not used as a regression weight).
