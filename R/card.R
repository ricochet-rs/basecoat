# A card is structural: only the root and the action have a class, and the CSS
# finds the header, the content, and the footer by element name. So the four
# inner functions are named element builders and nothing more, which is what
# makes an image or a divider between them a caller's business rather than an
# argument here.

#' Card
#'
#' Create a card with a header, a body, and a footer.
#'
#' @param ... tag attributes and content. Pass `data-size = "sm"` to
#'   [bc_card()] for a denser card.
#' @return An htmltools tag.
#' @details
#' Parts render in the order written. An [htmltools::img()] before
#' [bc_card_header()] becomes a cover image.
#' @export
#' @examples
#' bc_card(
#'   bc_card_header(
#'     "Production deploy",
#'     htmltools::p("v1.4.2, 3m 12s"),
#'     bc_card_action(bc_badge("passed"))
#'   ),
#'   bc_card_body(htmltools::p("All 128 checks green.")),
#'   bc_card_footer(htmltools::p("Deployed 2 minutes ago."))
#' )
bc_card <- function(...) {
  bc_tag(div(class = "card", ...))
}

#' @rdname bc_card
#' @param title a character scalar or `htmltools::tag`. The card title, shown as a heading.
#' @export
bc_card_header <- function(title, ...) {
  bc_tag(tags$header(tags$h2(title), ...))
}

#' @rdname bc_card
#' @export
bc_card_body <- function(...) {
  bc_tag(tags$section(...))
}

#' @rdname bc_card
#' @export
bc_card_footer <- function(...) {
  bc_tag(tags$footer(...))
}

#' @rdname bc_card
#' @export
bc_card_action <- function(...) {
  bc_tag(div(class = "card-action", ...))
}
