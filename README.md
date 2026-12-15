# Membership disclosure demonstration

`demo.R` runs the AI4PH workshop's `calc.mmbrshp()` on 48 records simulated in R. It compares exact matches on shared categorical, numeric and date columns after the metric's discretization step. The workshop's COVID-19 tutorial uses PySDG upstream to prepare and generate data. This demonstration supplies the three input data frames directly. [COVID-19 tutorial](https://github.com/CHEO-EHIL/AI4PH_Synthetic-Data-Workshop/blob/6cc0a8a938d1f3cb3a898fd76ba5b24e7cebf14c/tutorials/AI4PH-synthetic-data_covid19.Rmd)

## Install

Use [R 4.6.2](https://cran.r-project.org/bin/windows/base/old/4.6.2/) and a clean user library to reproduce the tested setup. Run this once in R on Windows. The dated CRAN snapshot fixes the package versions, and the binary installation uses the required dependencies only.

```r
stopifnot(getRversion() == "4.6.2")
lib <- Sys.getenv("R_LIBS_USER")
dir.create(lib, recursive = TRUE, showWarnings = FALSE)
.libPaths(c(lib, .libPaths()))
install.packages(c("arules", "dplyr"), lib = lib, type = "binary",
                 repos = "https://packagemanager.posit.co/cran/2026-12-15",
                 dependencies = NA)
```

Tested on Windows 11 x64 with `arules` 1.7.15 and `dplyr` 1.2.1, using `Matrix` 1.7-6 and `lattice` 0.23-1 bundled with R 4.6.2. The snapshot's Windows package index matched all 16 binary package versions used in the test.

## Run

Keep `demo.R` and `mmbrshp-metric.R` in the same folder. From that folder, run the following command. If `Rscript` is outside your PATH, invoke it by its full path.

```sh
Rscript --vanilla demo.R
```

After setup, the command runs offline and checks these expected scores before printing them.

```text
members_only   1.000000
all_targets    0.000000
no_targets     -2.000000
some_members   0.559530
```

The simulated training and holdout sets contain 24 records each. Each of the metric's 500 draws uses eight members and eight non-members. The baseline predicts membership for everyone, giving an F1 of 2/3. Matching every member and no non-members gives a relative score of 1. Matching everyone gives 0. Matching nobody gives −2 because F1 falls below the baseline. Copying 18 of the 24 members gives the seeded score of 0.559530, close to the exact expected score of 0.552648 over all possible draws. The simulated group labels keep the training and holdout records distinct for these controls. These cases verify the implementation under controlled overlaps.

For other inputs, use nonempty data frames with compatible column types and two or more shared matching columns. Reserve `origin` for the metric. Choose a population size larger than the training size, and an attack size whose rounded member count and remaining non-member count both fit their source sets and are positive.

## Provenance and licensing

The local metric is byte-identical to the workshop file at commit `6cc0a8a938d1f3cb3a898fd76ba5b24e7cebf14c`. Its SHA-256 is `532a1926c95253fca5e206706201289f2df5228d649ac47bb09e44927d28aa4d`. The upstream repository and source file show no explicit licence at that revision. Confirm the release rights with the relevant rights holders before redistributing the metric. [Pinned source](https://github.com/CHEO-EHIL/AI4PH_Synthetic-Data-Workshop/blob/6cc0a8a938d1f3cb3a898fd76ba5b24e7cebf14c/tutorials/mmbrshp-metric.R)
