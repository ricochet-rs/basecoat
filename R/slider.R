#' Slider
#'
#' Create a slider for selecting a number.
#'
#' @param min a scalar integer. The smallest value.
#' @param max a scalar integer. The largest value.
#' @param value a scalar integer. The starting value.
#' @param ... extra tag attributes for the slider.
#' @param disabled a logical scalar, default `FALSE`. Whether the slider is
#'   disabled.
#' @param id a character scalar, default `NULL`. The input ID. When `NULL`, a
#'   random ID is used.
#' @param label a character scalar or `htmltools::tag`, default `NULL`. A visible label.
#' @param description a character scalar or `htmltools::tag`, default `NULL`. Helper text
#'   shown under the label.
#' @param oninput a character scalar, default `NULL`. JavaScript to run when
#'   the value changes.
#' @param aria_label a character scalar, default `NULL`. Accessible name for
#'   the slider. Set it when there is no `label`.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_slider(0, 100, 50, aria_label = "Volume")
#'
#' bc_slider(
#'   min = 0,
#'   max = 100,
#'   value = 50,
#'   label = "Temperature",
#'   description = "Adjust the temperature setting"
#' )
bc_slider <- function(
  min,
  max,
  value,
  ...,
  disabled = FALSE,
  id = NULL,
  label = NULL,
  description = NULL,
  oninput = NULL,
  aria_label = NULL
) {
  check_number_whole(min)
  check_number_whole(max)
  check_number_whole(value)
  check_bool(disabled)
  check_string(aria_label, allow_null = TRUE, allow_empty = FALSE)

  if (is.null(id)) {
    id <- paste0(
      "slider-",
      paste0(sample(1:9, 8, replace = TRUE), collapse = "")
    )
  }

  described_by <- if (!is.null(description)) paste0(id, "-description")

  input <- htmltools::attachDependencies(
    tags$input(
      type = "range",
      class = "input w-full",
      min = min,
      max = max,
      value = value,
      id = id,
      disabled = if (disabled) NA,
      `aria-describedby` = described_by,
      `aria-label` = if (is.null(label)) aria_label,
      oninput = oninput,
      ...
    ),
    bc_script_dep("range")
  )

  if (is.null(label) && is.null(description)) {
    return(bc_tag(input))
  }

  label_tag <- if (!is.null(label)) {
    tags$label(class = "label", `for` = id, label)
  }

  body <- if (is.null(description)) {
    label_tag
  } else {
    tags$section(label_tag, tags$p(id = described_by, description))
  }

  bc_field(
    orientation = "default",
    disabled = disabled,
    body,
    input
  )
}
