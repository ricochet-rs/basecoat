bc_bubble_variants <- c(
  "default",
  "secondary",
  "muted",
  "tinted",
  "outline",
  "ghost",
  "destructive"
)

#' Bubble
#'
#' Show a piece of conversation in a message bubble, with optional reactions.
#'
#' @param ... bubble content. A string becomes a paragraph.
#' @param variant a character scalar, default `"default"`. One of
#'   `r toString(bc_bubble_variants)`. `"default"` uses the theme's primary
#'   color.
#' @param align a character scalar, default `"start"`. Use `"start"` for an
#'   incoming bubble or `"end"` for an outgoing one.
#' @param reactions a character vector, default `NULL`. Reactions shown on the
#'   edge of the bubble, such as emoji.
#' @param reactions_label a character scalar, default `NULL`. A description of
#'   the reactions for screen readers. When `NULL`, the reactions themselves
#'   are used.
#' @return An htmltools tag.
#' @details
#' Use `bc_bubble()` on its own or inside a [bc_message()], which adds the
#' sender and an avatar.
#' @export
#' @examples
#' bc_bubble("Deploying to prod real quick.", align = "end")
#'
#' bc_bubble(
#'   "It is 4:55 PM. On a Friday.",
#'   variant = "muted",
#'   reactions = c("\U0001F440", "\U0001F680")
#' )
#'
#' bc_bubble_group(
#'   bc_bubble("Here is the error from the logs.", variant = "muted"),
#'   bc_bubble("It only happens in production.", variant = "muted")
#' )
bc_bubble <- function(
  ...,
  variant = "default",
  align = "start",
  reactions = NULL,
  reactions_label = NULL
) {
  variant <- arg_match(variant, bc_bubble_variants)
  align <- arg_match(align, c("start", "end"))
  check_character(reactions, allow_null = TRUE)
  check_string(reactions_label, allow_null = TRUE, allow_empty = FALSE)

  if (!is.null(reactions) && is.null(reactions_label)) {
    reactions_label <- paste("Reactions:", toString(reactions))
  }

  # The stylesheet takes the first child as the message and any following one
  # as the reactions, so several pieces of content share one wrapper.
  content <- lapply(list(...), function(x) if (is.character(x)) p(x) else x)
  content <- if (length(content) == 1) content[[1]] else div(content)

  bc_tag(div(
    class = "bubble",
    `data-variant` = if (variant != "default") variant,
    `data-align` = if (align == "end") "end",
    content,
    if (!is.null(reactions)) {
      div(
        role = "img",
        `aria-label` = reactions_label,
        lapply(reactions, span)
      )
    }
  ))
}

#' @rdname bc_bubble
#' @export
bc_bubble_group <- function(...) {
  bc_tag(div(class = "bubble-group", ...))
}
