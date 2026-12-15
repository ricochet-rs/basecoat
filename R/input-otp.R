#' One-Time Code Input
#'
#' Create an input for a one-time code, shown as a row of single-character
#' slots.
#'
#' @param id a character scalar. The input's ID and form name.
#' @param label a character scalar. The input's accessible name.
#' @param length a scalar integer, default `6`. How many characters the code
#'   has.
#' @param groups an integer vector, default `NULL`. How many slots each group
#'   shows, adding up to `length`. When `NULL`, all slots are in one group.
#' @param value a character scalar, default `""`. The starting value.
#' @param numeric a logical scalar, default `TRUE`. Allow only digits.
#' @param pattern a character scalar, default `NULL`. A regular expression
#'   each typed or pasted character must match, in place of the one `numeric`
#'   sets.
#' @return An htmltools tag.
#' @details
#' The slots are drawn over a single text input, so the form submits the whole
#' code under `id`. Without JavaScript, the plain input is shown instead.
#' @export
#' @examples
#' bc_input_otp("code", "Verification code")
#'
#' bc_input_otp("code", "Verification code", groups = c(3, 3))
#'
#' bc_input_otp(
#'   "invite",
#'   "Invite code",
#'   length = 8,
#'   groups = c(4, 4),
#'   numeric = FALSE
#' )
bc_input_otp <- function(
  id,
  label,
  length = 6,
  groups = NULL,
  value = "",
  numeric = TRUE,
  pattern = NULL
) {
  check_string(id, allow_empty = FALSE)
  check_string(label, allow_empty = FALSE)
  check_number_whole(length, min = 1)
  groups <- groups %||% length
  if (!is.numeric(groups) || sum(groups) != length) {
    cli::cli_abort("{.arg groups} must add up to {.arg length} ({length}).")
  }
  check_string(value, allow_empty = TRUE)
  check_bool(numeric)
  check_string(pattern, allow_null = TRUE, allow_empty = FALSE)

  pattern <- pattern %||% if (numeric) "[0-9]+"

  # The SVG between groups is decorative, so a plain dot stands in for the
  # dash upstream draws.
  slot_groups <- lapply(seq_along(groups), function(i) {
    tagList(
      if (i > 1) bc_icon("dot", size = 16),
      div(lapply(seq_len(groups[[i]]), function(j) span()))
    )
  })

  bc_tag(htmltools::attachDependencies(
    div(
      class = "input-otp",
      id = paste0(id, "-otp"),
      tags$input(
        class = "input",
        type = "text",
        id = id,
        name = id,
        `aria-label` = label,
        inputmode = if (numeric) "numeric",
        autocomplete = "one-time-code",
        spellcheck = "false",
        maxlength = length,
        pattern = pattern,
        `data-filter` = if (!is.null(pattern)) NA,
        value = value,
        dir = "ltr"
      ),
      div(`aria-hidden` = "true", slot_groups)
    ),
    bc_script_dep("input-otp")
  ))
}
