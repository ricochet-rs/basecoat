#' Resizable
#'
#' Create two panels separated by a handle that can be dragged to resize
#' them.
#'
#' @param primary Tag. The first panel's content. `size`, `min`, and `max`
#'   apply to this panel.
#' @param secondary Tag. The second panel's content. Another
#'   `bc_resizable()` nests a further split.
#' @param label String. The accessible name of the handle, usually the
#'   primary panel's title.
#' @param orientation String. `"horizontal"` (default) places the panels side
#'   by side and `"vertical"` stacks them.
#' @param size Number. The primary panel's starting size, as a percentage.
#'   Defaults to `50`.
#' @param min,max Number. The smallest and largest size, as a percentage, the
#'   primary panel can be resized to. Default to `0` and `100`.
#' @param id String. The primary panel's ID. Defaults to a random ID.
#' @param class Character vector. Extra CSS classes, such as a height for
#'   stacked panels.
#' @return An htmltools tag.
#' @details
#' The handle also responds to the arrow keys, Home, and End. Panels hide
#' content that does not fit, so add `overflow-auto` to a panel's content
#' when it should scroll instead.
#' @export
#' @examples
#' bc_resizable(
#'   htmltools::div(class = "p-4", "Files"),
#'   htmltools::div(class = "p-4", "Preview"),
#'   label = "Files",
#'   size = 30,
#'   class = "h-48 rounded-lg border"
#' )
#'
#' bc_resizable(
#'   htmltools::div(class = "p-4", "Editor"),
#'   htmltools::div(class = "p-4", "Console"),
#'   label = "Editor",
#'   orientation = "vertical",
#'   min = 20,
#'   max = 80,
#'   class = "h-64 rounded-lg border"
#' )
bc_resizable <- function(
  primary,
  secondary,
  label,
  orientation = "horizontal",
  size = 50,
  min = 0,
  max = 100,
  id = NULL,
  class = NULL
) {
  check_string(label, allow_empty = FALSE)
  orientation <- arg_match(orientation, c("horizontal", "vertical"))
  check_number_decimal(min, min = 0, max = 100)
  check_number_decimal(max, min = min, max = 100)
  check_number_decimal(size, min = min, max = max)
  check_string(id, allow_null = TRUE, allow_empty = FALSE)
  check_character(class, allow_null = TRUE, allow_empty = TRUE)

  if (is.null(id)) {
    id <- paste0(
      "resizable-",
      paste0(sample(1:9, 8, replace = TRUE), collapse = "")
    )
  }

  # A vertical handle is what divides panels laid out side by side.
  handle_orientation <- if (orientation == "horizontal") {
    "vertical"
  } else {
    "horizontal"
  }

  bc_tag(htmltools::attachDependencies(
    div(
      class = c("resizable", class),
      style = paste0("--resizable-size: ", size),
      div(id = id, primary),
      div(
        role = "separator",
        `aria-label` = label,
        `aria-controls` = id,
        `aria-orientation` = handle_orientation,
        `aria-valuemin` = if (min != 0) min,
        `aria-valuemax` = if (max != 100) max
      ),
      # A nested group is the second panel itself, so it fills the space.
      if (inherits(secondary, "shiny.tag") && grepl("\\bresizable\\b", secondary$attribs$class %||% "")) {
        secondary
      } else {
        div(secondary)
      }
    ),
    bc_script_dep("resizable")
  ))
}
