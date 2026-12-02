# Prepare one row per state for the regression figures: average gas price
# and unemployment over the full period, and the change in gas price,
# unemployment, and real weekly earnings from January to September 2026.
#
# Author: Tetsuya Tanaka
# Input: combined_data.csv
# Output: state_regression_data.csv

library(tidyverse)

# Import the relevant variables from the master dataset.
combined <- read_csv(
  "../data/combined_data.csv",
  show_col_types = FALSE
) |>
  select(State, Region, month, MRA_Regular,
         unemployment_rate, real_weekly_earnings)

# Average gas price and unemployment rate for each state over the full
# period (November 2024 to September 2026).
averages <- combined |>
  group_by(State, Region) |>
  summarise(
    avg_gas = mean(MRA_Regular),
    avg_unemp = mean(unemployment_rate),
    .groups = "drop"
  )

# Change from January to September 2026 for each state. Gas prices and
# earnings are percent changes; unemployment is the change in percentage
# points.
changes <- combined |>
  filter(month %in% as.Date(c("2026-01-01", "2026-09-01"))) |>
  arrange(month) |>
  group_by(State) |>
  summarise(
    gas_change = 100 * (last(MRA_Regular) / first(MRA_Regular) - 1),
    unemp_change = last(unemployment_rate) - first(unemployment_rate),
    earnings_change = 100 * (last(real_weekly_earnings) /
                               first(real_weekly_earnings) - 1),
    .groups = "drop"
  )

# Combine, and replace state abbreviations with full names.
state_regression_data <- averages |>
  left_join(changes, by = "State") |>
  mutate(State = state.name[match(State, state.abb)]) |>
  arrange(State)

# Check for missing values.
state_regression_data |>
  summarise(across(everything(), ~ sum(is.na(.x))))

# Check that there is exactly one row per state.
nrow(state_regression_data) == 50

# Export the analysis-ready dataset for use in the blog.
write_csv(
  state_regression_data,
  "../data/state_regression_data.csv"
)
