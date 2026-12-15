#' Calendar
#'
#' Create a calendar for choosing a day, a range of days, or several days.
#'
#' @param id a character scalar, default `NULL`. The calendar's ID and form
#'   name. With [bc_shiny_deps()], `input$id` is the selected date, or two
#'   dates for a range.
#' @param value a `Date` or character vector, default `NULL`. The selected date
#'   as a `Date` or a `"YYYY-MM-DD"` string. Give two for `mode = "range"`, or
#'   any number for `mode = "multiple"`.
#' @param mode a character scalar, default `"single"`. One of `"single"`,
#'   `"range"`, or `"multiple"`.
#' @param min,max a `Date` or character scalar, default `NULL`. The earliest and
#'   latest dates that can be chosen.
#' @param months a scalar integer, default `1`. How many months to show side
#'   by side.
#' @param dropdowns a logical scalar, default `FALSE`. Choose the month from a
#'   dropdown and type the year, which makes it quicker to jump far away, as
#'   for a date of birth.
#' @param week_numbers a logical scalar, default `FALSE`. Show the week number
#'   beside each week.
#' @param class a character vector, default `"rounded-lg border"`. Extra CSS
#'   classes.
#' @return An htmltools tag.
#' @details
#' The calendar is drawn by the bundled Flatpickr library. A form submits a
#' single date as `"YYYY-MM-DD"`.
#'
#' Use [bc_date_picker()] for a calendar that opens from a button.
#' @export
#' @examples
#' bc_calendar()
#'
#' bc_calendar(
#'   "stay",
#'   value = c("2026-01-12", "2026-01-18"),
#'   mode = "range",
#'   months = 2
#' )
#'
#' bc_calendar("birthday", dropdowns = TRUE, max = Sys.Date())
bc_calendar <- function(
  id = NULL,
  value = NULL,
  mode = "single",
  min = NULL,
  max = NULL,
  months = 1,
  dropdowns = FALSE,
  week_numbers = FALSE,
  class = "rounded-lg border"
) {
  check_string(id, allow_null = TRUE, allow_empty = FALSE)
  mode <- arg_match(mode, c("single", "range", "multiple"))
  check_number_whole(months, min = 1)
  check_bool(dropdowns)
  check_bool(week_numbers)
  check_character(class, allow_null = TRUE, allow_empty = TRUE)

  value <- bc_dates(value)
  n_max <- switch(mode, single = 1, range = 2, multiple = Inf)
  if (length(value) > n_max) {
    cli::cli_abort(
      "{.arg value} takes at most {n_max} date{?s} when {.arg mode} is {.val {mode}}."
    )
  }

  # Flatpickr reads its options from the input's data attributes, and its
  # starting date from the input's value, joined as it would join them.
  input <- tags$input(
    hidden = NA,
    name = id,
    value = if (length(value)) {
      paste(value, collapse = if (mode == "range") " to " else ", ")
    },
    !!!calendar_options(
      mode = mode,
      min = min,
      max = max,
      months = months,
      dropdowns = dropdowns,
      week_numbers = week_numbers
    )
  )

  bc_tag(htmltools::attachDependencies(
    div(
      class = c("calendar", class),
      id = id,
      `data-input` = if (!is.null(id)) NA,
      input
    ),
    bc_script_dep("date-picker")
  ))
}

# The Flatpickr options both the calendar and the date picker answer to, as
# the attributes of the input Flatpickr is mounted on.
calendar_options <- function(
  mode = "single",
  min = NULL,
  max = NULL,
  months = 1,
  dropdowns = FALSE,
  week_numbers = FALSE
) {
  min <- bc_dates(min, max_n = 1, arg = "min")
  max <- bc_dates(max, max_n = 1, arg = "max")

  list(
    `data-mode` = if (mode != "single") mode,
    `data-min-date` = min,
    `data-max-date` = max,
    `data-show-months` = if (months != 1) months,
    `data-month-selector-type` = if (dropdowns) "dropdown",
    `data-shorthand-current-month` = if (dropdowns) "true",
    `data-week-numbers` = if (week_numbers) "true"
  )
}

# Dates as the `"YYYY-MM-DD"` strings Flatpickr and a date input both read.
bc_dates <- function(x, max_n = Inf, arg = caller_arg(x), call = caller_env()) {
  if (is.null(x) || length(x) == 0) {
    return(NULL)
  }

  dates <- if (inherits(x, "Date")) {
    x
  } else if (is.character(x)) {
    as.Date(x, format = "%Y-%m-%d")
  } else {
    NULL
  }

  if (is.null(dates) || anyNA(dates)) {
    cli::cli_abort(
      "{.arg {arg}} must be a {.cls Date} or a {.val YYYY-MM-DD} string.",
      call = call
    )
  }

  if (length(dates) > max_n) {
    cli::cli_abort(
      "{.arg {arg}} must be at most {max_n} date{?s}.",
      call = call
    )
  }

  format(dates, "%Y-%m-%d")
}
