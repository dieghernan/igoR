#' Recode membership status values
#'
#' @name igo_recode
#' @rdname igo_recode
#'
#' @description
#' Converts the numeric membership status values in [igo_year_format3],
#' [state_year_format3] and [igo_dyadic()] into [factors][base::factor]. Use
#' [igo_recode_igoyear()] with values from [igo_year_format3],
#' [igo_recode_stateyear()] with values from [state_year_format3] and
#' [igo_recode_dyadic()] with values from [igo_dyadic()].
#'
#' @param x A numeric membership status value or vector of values to recode.
#'
#' @returns
#' A [factor][base::factor] with the recoded membership status values.
#'
#' @seealso
#' [igo_year_format3], [state_year_format3] and [igo_dyadic()] for the data
#' corresponding to each recoding function.
#'
#' @encoding UTF-8
#' @export
#'
#' @examplesIf requireNamespace("dplyr", quietly = TRUE)
#' data("igo_year_format3")
#'
#' # Recode membership status values for selected states.
#' library(dplyr)
#'
#' samp <- igo_year_format3 |>
#'   select(ioname:year, spain, france) |>
#'   filter(year > 2000) |>
#'   as_tibble()
#'
#' glimpse(samp)
#'
#' # Recode the membership columns.
#' samp |>
#'   mutate(
#'     spain = igo_recode_igoyear(spain),
#'     france = igo_recode_igoyear(france)
#'   ) |>
#'   glimpse()
igo_recode_igoyear <- function(x) {
  igo_hlp_recode(x, what = "igoyear")
}

#' @name igo_recode_stateyear
#' @rdname igo_recode
#' @export
igo_recode_stateyear <- function(x) {
  igo_hlp_recode(x, what = "stateyear")
}

#' @name igo_recode_dyadic
#' @rdname igo_recode
#' @export
igo_recode_dyadic <- function(x) {
  levs <- c(
    "No Joint Membership",
    "Joint Full Membership",
    "Missing data",
    "State Not System Member",
    NA
  )

  coded <- vapply(
    x,
    function(y) {
      yc <- as.character(y)
      switch(
        yc,
        "0" = "No Joint Membership",
        "1" = "Joint Full Membership",
        "-9" = "Missing data",
        "-1" = "State Not System Member",
        NA_character_
      )
    },
    FUN.VALUE = character(1)
  )

  factor(coded, levels = levs, exclude = NULL)
}

#' Recode membership values using the source data format
#'
#' The code `-1` means "State Not System Member" for IGO-year data and
#' "IGO Not In Existence" for state-year data.
#'
#' @inheritParams igo_recode x
#' @param what The source format, either `"igoyear"` or `"stateyear"`.
#' @returns A factor with fixed levels, including an `NA` level for missing
#'   or unrecognized values.
#' @noRd
igo_hlp_recode <- function(x, what = "igoyear") {
  nodata <- ifelse(
    what == "igoyear",
    "State Not System Member",
    "IGO Not In Existence"
  )

  levs <- c(
    "No Membership",
    "Full Membership",
    "Associate Membership",
    "Observer",
    "Missing data",
    nodata,
    NA
  )

  coded <- vapply(
    x,
    function(y) {
      yc <- as.character(y)
      switch(
        yc,
        "0" = "No Membership",
        "1" = "Full Membership",
        "2" = "Associate Membership",
        "3" = "Observer",
        "-9" = "Missing data",
        "-1" = nodata,
        NA_character_
      )
    },
    FUN.VALUE = character(1)
  )

  factor(coded, levels = levs, exclude = NULL)
}
