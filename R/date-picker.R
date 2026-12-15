#' Date Picker
#'
#' Create a button that opens a calendar for choosing a date or a range of
#' dates.
#'
#' @param id a character scalar. The date picker's ID and form name. With
#'   [bc_shiny_deps()], `input$id` is the selected date, or two dates for a
#'   range.
#' @param label a character scalar, default `NULL`. A label shown above the
#'   button.
#' @param value a `Date` or character vector, default `NULL`. The selected date
#'   as a `Date` or a `"YYYY-MM-DD"` string, or two for a range.
#' @param range a logical scalar, default `FALSE`. Choose a start and an end
#'   date.
#' @param placeholder a character scalar, default `"Select a date"`. Text on
#'   the button before a date is chosen.
#' @param format a character scalar, default `"F j, Y"`. How the chosen date
#'   is written on the button, in Flatpickr's formatting tokens. The default
#'   writes "January 5, 2026".
#' @param stay_open a logical scalar, default `FALSE`. Keep the calendar open
#'   after a date is chosen.
#' @param align a character scalar, default `"start"`. Alignment of the
#'   calendar under the button. One of `"start"`, `"center"`, or `"end"`.
#' @inheritParams bc_calendar
#' @return An htmltools tag.
#' @details
#' A form submits the date as `"YYYY-MM-DD"` under `id`. A range submits two
#' fields, `id-start` and `id-end`.
#'
#' See Flatpickr's documentation at <https://flatpickr.js.org/formatting/>
#' for the tokens `format` accepts.
#' @export
#' @examples
#' bc_date_picker("due", label = "Due date")
#'
#' bc_date_picker(
#'   "trip",
#'   label = "Trip",
#'   value = c("2026-01-20", "2026-02-09"),
#'   range = TRUE,
#'   months = 2
#' )
#'
#' bc_date_picker(
#'   "birthday",
#'   label = "Date of birth",
#'   format = "n/j/Y",
#'   dropdowns = TRUE,
#'   max = Sys.Date()
#' )
bc_date_picker <- function(
  id,
  label = NULL,
  value = NULL,
  range = FALSE,
  placeholder = "Select a date",
  format = "F j, Y",
  min = NULL,
  max = NULL,
  months = 1,
  dropdowns = FALSE,
  stay_open = FALSE,
  align = "start"
) {
  check_string(id, allow_empty = FALSE)
  check_string(label, allow_null = TRUE, allow_empty = FALSE)
  check_bool(range)
  check_string(placeholder, allow_empty = FALSE)
  check_string(format, allow_empty = FALSE)
  check_number_whole(months, min = 1)
  check_bool(dropdowns)
  check_bool(stay_open)
  align <- arg_match(align, c("start", "center", "end"))

  value <- bc_dates(value, max_n = if (range) 2 else 1)

  trigger_id <- paste0(id, "-trigger")
  selection_id <- paste0(id, "-selection")
  popup_id <- paste0(id, "-popup")

  # A range is two date fields in start and end order, which is also what
  # tells the script to pick a range.
  fields <- if (range) {
    tagList(
      tags$input(
        type = "date",
        hidden = NA,
        id = paste0(id, "-start"),
        name = paste0(id, "-start"),
        value = if (length(value) >= 1) value[[1]]
      ),
      tags$input(
        type = "date",
        hidden = NA,
        id = paste0(id, "-end"),
        name = paste0(id, "-end"),
        value = if (length(value) == 2) value[[2]]
      )
    )
  } else {
    tags$input(
      type = "date",
      hidden = NA,
      id = paste0(id, "-value"),
      name = id,
      value = value
    )
  }

  bc_tag(htmltools::attachDependencies(
    div(
      class = "date-picker field",
      id = id,
      `data-stay-open` = if (stay_open) NA,
      if (!is.null(label)) tags$label(`for` = trigger_id, label),
      fields,
      div(
        class = "popover",
        tags$button(
          type = "button",
          class = "btn w-full justify-start font-normal",
          id = trigger_id,
          `aria-describedby` = selection_id,
          `data-variant` = "outline",
          `aria-haspopup` = "dialog",
          `aria-controls` = popup_id,
          `aria-expanded` = "false",
          bc_icon("calendar-blank"),
          span(id = selection_id, `data-date-format` = format, placeholder)
        ),
        div(
          id = popup_id,
          `data-popover` = NA,
          role = "dialog",
          `aria-label` = label %||% placeholder,
          `data-align` = if (align != "start") align,
          `aria-hidden` = "true",
          class = "w-max max-w-[min(90vw,40rem)] p-0",
          div(
            class = "calendar",
            tags$input(
              hidden = NA,
              !!!calendar_options(
                min = min,
                max = max,
                months = months,
                dropdowns = dropdowns
              )
            )
          )
        )
      )
    ),
    bc_script_dep(c("popover", "date-picker"), popover = TRUE)
  ))
}
