#' Hover Card
#'
#' Show a preview of content when a link or button is hovered or focused.
#'
#' @param trigger an `htmltools::tag`. The link or button that shows the preview, such as an
#'   `<a>` or a [bc_button()].
#' @param ... preview content.
#' @param side a character scalar, default `"bottom"`. Where the preview opens
#'   next to the trigger. One of `"top"`, `"right"`, `"bottom"`, `"left"`,
#'   `"inline-start"`, or `"inline-end"`.
#' @param align a character scalar, default `"center"`. Alignment of the
#'   preview along that side. One of `"start"`, `"center"`, or `"end"`.
#' @param inline a logical scalar, default `FALSE`. Use the hover card within a
#'   sentence.
#' @param class a character vector, default `NULL`. CSS classes for the
#'   preview. When set, they replace the `w-64` width.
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
