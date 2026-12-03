#' Calculate Effective Field Goal Percentage
#'
#' Measures shooting efficiency while accounting for
#' the additional value of three-point field goals.
#'
#' @param fgm Number of field goals made.
#' @param fg3m Number of three-point field goals made.
#' @param fga Number of field goals attempted.
#' @return Effective field goal percentage from 0 to 150.
#' @examples
#' shooting_efficiency(40, 12, 85)
#' @export
shooting_efficiency <- function(fgm, fg3m, fga) {

  if (any(fga <= 0)) {
    stop("Field goal attempts must be greater than zero.")
  }

  round((fgm + 0.5 * fg3m) / fga * 100, 2)
}
