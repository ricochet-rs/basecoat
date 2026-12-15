#' Update Shiny Inputs
#'
#' Update basecoat components from the server function of a
#' [shiny](https://shiny.posit.co/) application.
#' Note that [bc_shiny_deps()] must be included in your UI in order for these
#' to work.
#'
#' @param id a character scalar. The ID of the component to update.
#' @param value the new value. See Details for the type each function expects.
#' @param open whether the component, or which of its items, should be open.
#'   See Details for the type each function expects.
#' @param session the Shiny session, default
#'   `shiny::getDefaultReactiveDomain()`, which is the current session.
#' @return `NULL`, invisibly.
#' @details
#' Each function expects a different type of `value` or `open`.
#'
#' - `bc_update_radio_group()`: a character scalar, the value of the radio to
#'   select.
#' - `bc_update_slider()`: a number.
#' - `bc_update_select()` and `bc_update_combobox()`: a character vector.
#' - `bc_update_date_picker()` and `bc_update_calendar()`: a `Date` or
#'   `"YYYY-MM-DD"` string, two for a range, or `NULL` to clear it.
#' - `bc_update_accordion()`: a character vector of the IDs, or titles, of the
#'   items to open. Every other item is closed. Use `character(0)` to close
#'   them all.
#' - `bc_update_dialog()`: a logical scalar, whether the [bc_dialog()],
#'   [bc_alert_dialog()], or [bc_drawer()] is open.
#' - `bc_update_sidebar()`: a logical scalar, whether the [bc_sidebar()] is
#'   open.
#' @export
#' @examples
#' if (interactive()) {
#'   library(shiny)
#'
#'   ui <- bc_page_sidebar(
#'     bc_shiny_deps(),
#'     sidebar = bc_sidebar(id = "sidebar"),
#'     bc_switch("annual", "Pay annually"),
#'     bc_radio_group(
#'       name = "plan",
#'       bc_radio("monthly", "Monthly", checked = TRUE),
#'       bc_radio("yearly", "Yearly")
#'     )
#'   )
#'
#'   server <- function(input, output, session) {
#'     observeEvent(input$annual, {
#'       bc_update_radio_group("plan", if (input$annual) "yearly" else "monthly")
#'     })
#'   }
#'
#'   shinyApp(ui, server)
#' }
bc_update_radio_group <- function(
  id,
  value,
  session = shiny::getDefaultReactiveDomain()
) {
  check_string(value)
  bc_send_input_message(id, list(value = value), session)
}

#' @rdname bc_update_radio_group
#' @export
bc_update_slider <- function(
  id,
  value,
  session = shiny::getDefaultReactiveDomain()
) {
  check_number_decimal(value)
  bc_send_input_message(id, list(value = value), session)
}

#' @rdname bc_update_radio_group
#' @export
bc_update_date_picker <- function(
  id,
  value,
  session = shiny::getDefaultReactiveDomain()
) {
  value <- bc_dates(value, max_n = 2)
  bc_send_input_message(id, list(value = value), session)
}

#' @rdname bc_update_radio_group
#' @export
bc_update_calendar <- function(
  id,
  value,
  session = shiny::getDefaultReactiveDomain()
) {
  value <- bc_dates(value)
  bc_send_input_message(id, list(value = value), session)
}

#' @rdname bc_update_radio_group
#' @export
bc_update_select <- function(
  id,
  value,
  session = shiny::getDefaultReactiveDomain()
) {
  check_character(value)
  bc_send_input_message(id, list(value = value), session)
}

#' @rdname bc_update_radio_group
#' @export
bc_update_combobox <- function(
  id,
  value,
  session = shiny::getDefaultReactiveDomain()
) {
  check_character(value)
  bc_send_input_message(id, list(value = value), session)
}

#' @rdname bc_update_radio_group
#' @export
bc_update_accordion <- function(
  id,
  open,
  session = shiny::getDefaultReactiveDomain()
) {
  check_character(open)
  bc_send_input_message(id, list(open = open), session)
}

#' @rdname bc_update_radio_group
#' @export
bc_update_dialog <- function(
  id,
  open,
  session = shiny::getDefaultReactiveDomain()
) {
  check_bool(open)
  bc_send_input_message(id, list(open = open), session)
}

#' @rdname bc_update_radio_group
#' @export
bc_update_sidebar <- function(
  id,
  open,
  session = shiny::getDefaultReactiveDomain()
) {
  check_bool(open)
  bc_send_input_message(id, list(open = open), session)
}

#' @rdname bc_update_radio_group
#' @param mode a character scalar. `"light"` or `"dark"`.
#' @export
bc_update_theme_switcher <- function(
  id,
  mode,
  session = shiny::getDefaultReactiveDomain()
) {
  mode <- arg_match(mode, c("light", "dark"))
  bc_send_input_message(id, list(value = mode), session)
}

bc_send_input_message <- function(id, message, session) {
  check_string(id, allow_empty = FALSE)

  if (is.null(session)) {
    cli::cli_abort("Call this from inside a Shiny {.arg session}.")
  }

  session$sendInputMessage(id, message)
  invisible(NULL)
}
