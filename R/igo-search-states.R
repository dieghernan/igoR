#' Find Correlates of War state codes, abbreviations and names
#'
#' @name igo_search_states
#'
#' @description
#' Finds Correlates of War country codes, abbreviations and names for states.
#'
#' @param state One or more state names, abbreviations, `state` identifiers or
#'   numeric Correlates of War codes from [states2024]. Matching ignores case.
#'   If several states match, the one with the lowest `ccode` is returned.
#'
#' @returns
#' A [`data.frame`][base::data.frame] with Correlates of War country codes,
#' abbreviations, names and the matching `state` identifiers used by
#' [state_year_format3].
#' Returns `NULL` invisibly if no results are available.
#'
#' @inherit igo_dyadic source references
#'
#' @seealso [states2024] for state codes, abbreviations and names.
#'
#' @family queries
#'
#' @encoding UTF-8
#' @export
#'
#' @examplesIf requireNamespace("dplyr", quietly = TRUE)
#' library(dplyr)
#'
#' igo_search_states("Spain") |> as_tibble()
#'
#' igo_search_states(c(20, 150)) |> as_tibble()
#'
#' igo_search_states("congo") |> as_tibble()
#'
#' igo_search_states(c("Germany", "papal states")) |> as_tibble()
#'
#' igo_search_states(c("FRN", "United Kingdom", 240, "italy")) |> as_tibble()
igo_search_states <- function(state) {
  # Look up each input separately before combining matches.
  find_v <- lapply(state, igo_search_state_single)

  igo_bind_results(find_v, "No states were found for the supplied arguments.")
}

#' Resolve one state name, abbreviation or code
#'
#' @param state A single value to match across the four identifier columns.
#' @returns The first matching row in ascending order of `ccode`, or invisible
#'   `NULL` if no state matches.
#' @noRd
igo_search_state_single <- function(state) {
  df_states <- cow_cntr_codes()
  matches <- lapply(df_states, function(column) {
    match(tolower(state), tolower(column))
  })
  find_state <- sort(unique(unlist(matches, use.names = FALSE)))[1]

  if (is.na(find_state)) {
    message(
      "Unknown value for `state`: ",
      paste0("'", state, "'", collapse = ", "),
      "."
    )
    return(invisible(NULL))
  }

  df_states[find_state, ]
}
