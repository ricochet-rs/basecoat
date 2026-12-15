#' Marker
#'
#' Show a short inline note, a status line, or a labelled separator.
#'
#' @param label a character scalar or `htmltools::tag`. The marker's text.
#' @param icon an `htmltools::tag`, default `NULL`. An icon shown before the text.
#' @param variant a character scalar, default `"default"`. Use `"separator"`
#'   for a label between two lines, or `"border"` for a row with a line above
#'   it.
#' @param status a logical scalar, default `FALSE`. Announce changes to the
#'   text to screen readers.
#' @param shimmer a logical scalar, default `FALSE`. Animate a highlight across
#'   the text to show that work is in progress.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_marker("Conversation compacted", variant = "separator")
#'
#' bc_marker("Thinking", status = TRUE, shimmer = TRUE)
#'
#' bc_marker("Today", variant = "separator")
bc_marker <- function(
  label,
  icon = NULL,
  variant = "default",
  status = FALSE,
  shimmer = FALSE
) {
  variant <- arg_match(variant, c("default", "separator", "border"))
  check_bool(status)
  check_bool(shimmer)

  bc_tag(div(
    class = "marker",
    role = if (status) "status",
    `data-variant` = if (variant != "default") variant,
    icon,
    span(class = if (shimmer) "shimmer", label)
  ))
}
