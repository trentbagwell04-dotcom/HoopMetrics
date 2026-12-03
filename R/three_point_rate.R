#' Calculate Three-Point Attempt Rate
#'
#' Calculates the percentage of total field goal
#' attempts taken from three-point range.
#'
#' @param fg3a Number of three-point attempts.
#' @param fga Total number of field goal attempts.
#' @return Three-point attempt rate as a percentage.
#' @examples
#' three_point_rate(35, 90)
#' @export
three_point_rate <- function(fg3a, fga) {

  if (any(fga <= 0)) {
    stop("Field goal attempts must be greater than zero.")
  }

  if (any(fg3a < 0 | fg3a > fga)) {
    stop("Invalid number of three-point attempts.")
  }

  round(fg3a / fga * 100, 2)
}
