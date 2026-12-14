#' Hover Card
#'
#' Show a preview of content when a link or button is hovered or focused.
#'
#' @param trigger Tag. The link or button that shows the preview, such as an
#'   `<a>` or a [bc_button()].
#' @param ... Preview content.
#' @inheritParams bc_popover
#' @param inline Bool. Use the hover card within a sentence. Defaults to
#'   `FALSE`.
#' @param class Character vector. CSS classes for the preview. Replaces the
#'   default `w-64` width.
#' @return An htmltools tag.
#' @details
#' Hover cards need no JavaScript. Because a touch screen has no hover, keep
#' anything essential at the link's destination.
#' @export
#' @examples
#' bc_hover_card(
#'   htmltools::a(
#'     href = "https://github.com/ricochet-rs",
#'     class = "btn",
#'     `data-variant` = "link",
#'     "ricochet-rs"
#'   ),
#'   htmltools::p("Ricochet builds tools for deploying R and Python.")
#' )
bc_hover_card <- function(
  trigger,
  ...,
  side = "bottom",
  align = "center",
  inline = FALSE,
  class = NULL
) {
  side <- arg_match(
    side,
    c("top", "right", "bottom", "left", "inline-start", "inline-end")
  )
  align <- arg_match(align, c("start", "center", "end"))
  check_bool(inline)
  check_character(class, allow_null = TRUE, allow_empty = TRUE)

  wrapper <- if (inline) span else div
  content <- if (inline) span else div

  bc_tag(wrapper(
    class = c("hover-card", if (!inline) "w-fit"),
    trigger,
    content(
      `data-popover` = NA,
      `data-side` = if (side != "bottom") side,
      `data-align` = if (align != "center") align,
      class = class %||% "w-64",
      ...
    )
  ))
}
