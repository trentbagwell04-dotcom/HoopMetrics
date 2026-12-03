#' Visualize Basketball Performance Trends
#'
#' Displays changes in a team's selected statistical
#' metric across basketball seasons.
#'
#' @param data A data frame containing team statistics.
#' @param team Name of the basketball team.
#' @param metric Name of the numeric variable to plot.
#' @return A ggplot object.
#' @examples
#' d <- data.frame(
#'   TEAM_NAME = "Team A",
#'   SEASON = c("2022-23", "2023-24", "2024-25"),
#'   PPG = c(105, 110, 115)
#' )
#' plot_trends(d, "Team A", "PPG")
#' @importFrom rlang .data
#' @export
plot_trends <- function(data, team, metric = "PPG") {

  if (!all(c("TEAM_NAME", "SEASON", metric) %in%
           names(data))) {
    stop("Required variables are missing.")
  }

  selected <- data[data$TEAM_NAME == team, ]

  if (nrow(selected) == 0) {
    stop("Team not found.")
  }

  if (!is.numeric(selected[[metric]])) {
    stop("Metric must be numeric.")
  }

  selected <- selected[order(selected$SEASON), ]

  plot_data <- data.frame(
    season = selected$SEASON,
    value = selected[[metric]]
  )

  ggplot2::ggplot(
    plot_data,
    ggplot2::aes(
      x = .data$season,
      y = .data$value,
      group = 1
    )
  ) +
    ggplot2::geom_line(
      color = "steelblue", linewidth = 1.2
    ) +
    ggplot2::geom_point(
      color = "darkorange", size = 3
    ) +
    ggplot2::labs(
      title = paste(team, "-", metric),
      subtitle = "Historical Basketball Performance",
      x = "Season",
      y = metric
    ) +
    ggplot2::theme_minimal() +
    ggplot2::theme(
      axis.text.x = ggplot2::element_text(
        angle = 45, hjust = 1
      )
    )
}
