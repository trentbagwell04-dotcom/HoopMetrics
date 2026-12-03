#' Summarize Basketball Team Performance
#'
#' Summarizes a team's winning percentage, scoring,
#' shooting efficiency, and three-point tendencies.
#'
#' @param data A data frame containing team statistics.
#' @param team The full name of the basketball team.
#' @return An S3 object of class hoopmetrics containing
#' team performance statistics.
#' @examples
#' example_data <- data.frame(
#'   TEAM_NAME = "Example Team",
#'   SEASON = "2024-25",
#'   GP = 82, W = 50, PTS = 9000,
#'   FGM = 3300, FG3M = 1000,
#'   FGA = 7200, FG3A = 2800
#' )
#' team_summary(example_data, "Example Team")
#' @export
team_summary <- function(data, team) {

  required <- c("TEAM_NAME", "SEASON", "GP", "W",
                "PTS", "FGM", "FG3M", "FGA", "FG3A")

  if (!all(required %in% names(data))) {
    stop("Required basketball statistics are missing.")
  }

  selected <- data[data$TEAM_NAME == team, ]

  if (nrow(selected) == 0) {
    stop("Team not found.")
  }

  result <- list(
    team = team,
    seasons = length(unique(selected$SEASON)),
    games = sum(selected$GP),
    wins = sum(selected$W),
    win_percentage = round(
      sum(selected$W) / sum(selected$GP) * 100, 2
    ),
    points_per_game = round(
      sum(selected$PTS) / sum(selected$GP), 2
    ),
    shooting_efficiency = shooting_efficiency(
      sum(selected$FGM),
      sum(selected$FG3M),
      sum(selected$FGA)
    ),
    three_point_rate = three_point_rate(
      sum(selected$FG3A),
      sum(selected$FGA)
    )
  )

  class(result) <- "hoopmetrics"

  return(result)
}

#' Print a Basketball Team Summary
#'
#' Displays a formatted summary of team performance.
#'
#' @param x A hoopmetrics object.
#' @param ... Additional arguments.
#' @return The original object, invisibly.
#' @export
print.hoopmetrics <- function(x, ...) {

  cat("\nHoopMetrics Team Summary\n")
  cat("------------------------\n")
  cat("Team:", x$team, "\n")
  cat("Seasons:", x$seasons, "\n")
  cat("Games played:", x$games, "\n")
  cat("Total wins:", x$wins, "\n")
  cat("Winning percentage:", x$win_percentage, "%\n")
  cat("Points per game:", x$points_per_game, "\n")
  cat("Effective FG%:", x$shooting_efficiency, "%\n")
  cat("Three-point rate:", x$three_point_rate, "%\n")

  invisible(x)
}
