# Basecoat has no scroll area component and no script: put `scrollbar` or
# `scrollbar scrollbar-thin` on an element that already scrolls. The class augments native
# scrolling instead of wrapping content.

#' Scroll Area
#'
#' Create a scrollable area with a styled scrollbar.
#'
#' @param ... tag attributes and content.
#' @param size a character scalar, default `"default"`. Use `"sm"` for a
#'   smaller scrollbar.
#' @param overflow a character scalar, default `"auto"`. Which way the content
#'   scrolls. One of `"auto"`, `"x"`, or `"y"`.
#' @param class a character scalar, default `NULL`. Extra CSS classes, such as
#'   a height (`h-72`).
#' @param aria_label a character scalar, default `NULL`. Accessible name for
#'   the scroll area.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_scroll_area(
#'   htmltools::tags$p("Content that scrolls."),
#'   class = "h-72"
#' )
bc_scroll_area <- function(
  ...,
  size = "default",
  overflow = "auto",
  class = NULL,
  aria_label = NULL
) {
  size <- arg_match(size, c("default", "sm"))
  overflow <- arg_match(overflow, c("auto", "x", "y"))
  check_string(class, allow_null = TRUE, allow_empty = TRUE)
  check_string(aria_label, allow_null = TRUE, allow_empty = FALSE)

  bc_tag(div(
    class = paste(
      c(
        if (size == "sm") "scrollbar scrollbar-thin" else "scrollbar",
        if (overflow == "auto") {
          "overflow-auto"
        } else {
          paste0("overflow-", overflow)
        },
        class
      ),
      collapse = " "
    ),
    role = if (!is.null(aria_label)) "region",
    `aria-label` = aria_label,
    ...
  ))
}
