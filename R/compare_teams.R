#' Compare Two Basketball Teams
#'
#' Compares the historical performance of two teams
#' using scoring, winning, and shooting statistics.
#'
#' @param data A data frame containing team statistics.
#' @param team1 Name of the first team.
#' @param team2 Name of the second team.
#' @return A data frame comparing both teams.
#' @examples
#' d <- data.frame(
#'   TEAM_NAME = c("Team A", "Team B"),
#'   SEASON = "2024-25",
#'   GP = c(82, 82),
#'   W = c(50, 45),
#'   PTS = c(9000, 8500),
#'   FGM = c(3300, 3100),
#'   FG3M = c(1000, 900),
#'   FGA = c(7200, 7100),
#'   FG3A = c(2800, 2600)
#' )
#' compare_teams(d, "Team A", "Team B")
#' @export
compare_teams <- function(data, team1, team2) {

  a <- team_summary(data, team1)
  b <- team_summary(data, team2)

  data.frame(
    Team = c(a$team, b$team),
    Win_Percentage = c(
      a$win_percentage, b$win_percentage
    ),
    Points_Per_Game = c(
      a$points_per_game, b$points_per_game
    ),
    Effective_FG = c(
      a$shooting_efficiency, b$shooting_efficiency
    ),
    Three_Point_Rate = c(
      a$three_point_rate, b$three_point_rate
    )
  )
}
