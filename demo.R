# SPDX-License-Identifier: MIT
script_arg <- grep("^--file=", commandArgs(trailingOnly = FALSE), value = TRUE)
script_dir <- dirname(normalizePath(sub("^--file=", "", script_arg), mustWork = TRUE))
suppressPackageStartupMessages(source(file.path(script_dir, "mmbrshp-metric.R")))

set.seed(20261215, kind = "Mersenne-Twister", normal.kind = "Inversion",
         sample.kind = "Rejection")

# Simulated records with numeric, date and categorical matching columns.
records <- data.frame(
  age = runif(48, min = 18, max = 90),
  visit_date = as.Date("2020-01-01") + sample.int(90, 48, replace = TRUE),
  group = rep(c("site_a", "site_b"), each = 24)
)
training <- records[1:24, ]
holdout <- records[25:48, ]
quasi_vars <- names(records)

# Deliberately control which attack targets have matches.
releases <- list(
  members_only = training,
  all_targets = records,
  no_targets = transform(training, group = "other"),
  some_members = training[1:18, ]
)

score <- function(release) {
  calc.mmbrshp(release, training, holdout, population_size = 48,
               attack_size = 16, quasi_vars = quasi_vars)
}
scores <- vapply(releases, score, numeric(1))

# With 8 members and 8 non-members, the all-positive baseline F1 is 2/3.
expected <- c(members_only = 1, all_targets = 0, no_targets = -2)
stopifnot(isTRUE(all.equal(scores[names(expected)], expected, tolerance = 1e-12)),
          abs(scores[["some_members"]] - 0.559530) < 5e-7)
cat(sprintf("%-14s %.6f\n", names(scores), scores), sep = "")
