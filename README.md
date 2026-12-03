# HoopMetrics

## Overview

HoopMetrics is an R package designed to make basketball statistics easier to analyze, compare, and visualize. My inspiration for creating this package comes from my interest in basketball and my curiosity about how the game has evolved over time.

The package allows users to explore shooting efficiency, three-point tendencies, team performance, and historical trends without having to manually calculate every statistic.

## Installation

```r
install.packages("remotes")
remotes::install_github("YOUR_GITHUB_USERNAME/HoopMetrics")
library(HoopMetrics)
```

## Available Functions

| Function | Purpose |
|---|---|
| `shooting_efficiency()` | Calculates effective field goal percentage. |
| `three_point_rate()` | Calculates the percentage of shots attempted from three-point range. |
| `team_summary()` | Summarizes historical team performance. |
| `compare_teams()` | Compares two basketball teams. |
| `plot_trends()` | Visualizes statistical changes across seasons. |
| `print.hoopmetrics()` | Displays a formatted S3 team summary. |

## Example Usage

### Shooting Efficiency

```r
shooting_efficiency(40, 12, 85)
```

Output: 54.12%

### Three-Point Attempt Rate

```r
three_point_rate(35, 90)
```

Output: 38.89%

### Team Analysis

Using a compatible basketball dataset supplied by the user:

```r
team_summary(nba_clean, "Los Angeles Lakers")

compare_teams(
  nba_clean,
  "Los Angeles Lakers",
  "Boston Celtics"
)

plot_trends(
  nba_clean,
  "Los Angeles Lakers",
  "THREE_POINT_RATE"
)
```

The team summary function returns a custom S3 object called `hoopmetrics`, which uses a custom print method to display statistics in a readable format.

## Data and Limitations

During development, I worked with NBA team statistics covering the 2000–01 through 2024–25 seasons. I reduced the original dataset from 2,053 observations and 42 variables to 757 observations and 22 variables.

Repeated team-season combinations were filtered by retaining the record with the highest number of games played. This approach does not guarantee that all observations represent regular-season games exclusively.

The original dataset is not distributed with the package. Users must supply compatible basketball data.

## Community Benefit

HoopMetrics can benefit basketball fans, students, sports analysts, and researchers interested in understanding how basketball has changed. It provides reusable tools that make statistical analysis more accessible, especially for people who are still learning R.

## Package Validation

The package was evaluated using `devtools::check()` and received zero errors, zero warnings, and one environmental note related to timestamp verification.

## License

MIT License.

## AI Disclosure

I used ChatGPT to assist with planning the package, developing function code, writing documentation, troubleshooting errors, and organizing the README. I selected basketball as the subject, worked with the dataset in RStudio, executed the data preparation steps, tested the functions, and ran the package validation checks. AI assistance contributed to the implementation and written documentation.
