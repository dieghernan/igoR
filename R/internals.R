#' Combine successful lookups and reset row names
#'
#' @param results A list of data frames and `NULL` entries.
#' @param warning_message Text to display if every lookup fails.
#' @param warning_call The call to associate with the warning.
#' @returns A data frame of matching rows. If no data frames remain after
#'   dropping `NULL` entries, warns and returns `NULL` invisibly.
#' @noRd
igo_bind_results <- function(
  results,
  warning_message,
  warning_call = sys.call(-1)
) {
  empty <- vapply(results, is.null, logical(1))
  clean <- results[!empty]

  if (length(clean) < 1) {
    warning(simpleWarning(warning_message, call = warning_call))
    return(invisible(NULL))
  }

  igo_reset_rows(do.call("rbind", clean))
}

#' Restore automatic row names after filtering or combining results
#'
#' @param x A data frame.
#' @returns The data frame with sequential row names.
#' @noRd
igo_reset_rows <- function(x) {
  row.names(x) <- NULL
  x
}

#' Get valid membership labels for a data format
#'
#' @param recode_fun A membership recoding function that returns a factor
#'   with fixed levels.
#' @returns A character vector of all levels except `NA`.
#' @noRd
igo_status_levels <- function(recode_fun) {
  levels <- levels(recode_fun(1))
  levels[!is.na(levels)]
}

#' Warn about unrecognized membership labels
#'
#' @param status Membership labels supplied by the caller.
#' @param valid_status Valid labels for the selected data format.
#' @param warning_call The call to associate with the warning.
#' @returns `NULL` invisibly. A warning lists unknown labels and valid choices.
#' @noRd
igo_warn_invalid_status <- function(
  status,
  valid_status,
  warning_call = sys.call(-1)
) {
  invalid <- is.na(match(status, valid_status))

  if (isTRUE(any(invalid))) {
    warning(simpleWarning(
      paste0(
        "Unknown values for `status`: ",
        paste0("'", status[invalid], "'", collapse = ", "),
        ". Valid values are ",
        paste0("'", valid_status, collapse = "', "),
        "'."
      ),
      call = warning_call
    ))
  }
}

#' Select the latest records for each identifier
#'
#' @param db A data frame with an identifier column and a numeric `year` column.
#' @param id_column Name of the identifier column.
#' @returns A data frame with all rows tied for the latest year of each
#'   identifier.
#' @noRd
igo_last_year_rows <- function(db, id_column) {
  db_last <- db[, c(id_column, "year")]
  db_lastyear <- aggregate(db_last, by = list(db_last[[id_column]]), FUN = max)
  db_lastyear <- db_lastyear[, c(id_column, "year")]

  merge(db, db_lastyear)
}
