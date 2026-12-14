#' Message
#'
#' Show one turn of a conversation, with the sender, an avatar, and details
#' such as a timestamp.
#'
#' @param ... Message content, usually one or more [bc_bubble()]s.
#' @param sender String or `NULL`. Who sent the message.
#' @param show_sender Bool. Show the sender above the message. When `FALSE`,
#'   the sender is only read out by screen readers. Defaults to `TRUE`.
#' @param avatar Tag or `NULL`. A [bc_avatar()] for the sender.
#' @param footer String, tag, or `NULL`. Details under the message, such as a
#'   timestamp or actions.
#' @param align String. `"start"` (default) for an incoming message or
#'   `"end"` for an outgoing one.
#' @return An htmltools tag.
#' @details
#' Each message is a list item, so place messages in a
#' `bc_message_list()`.
#' @export
#' @examples
#' bc_message_list(
#'   bc_message(
#'     bc_bubble("Deploying to prod real quick."),
#'     sender = "You",
#'     show_sender = FALSE,
#'     avatar = bc_avatar(fallback = "JP"),
#'     align = "end"
#'   ),
#'   bc_message(
#'     bc_bubble("It is 4:55 PM. On a Friday.", variant = "muted"),
#'     sender = "Oliver",
#'     avatar = bc_avatar(fallback = "OL"),
#'     footer = "Read"
#'   )
#' )
bc_message <- function(
  ...,
  sender = NULL,
  show_sender = TRUE,
  avatar = NULL,
  footer = NULL,
  align = "start"
) {
  check_string(sender, allow_null = TRUE, allow_empty = FALSE)
  check_bool(show_sender)
  align <- arg_match(align, c("start", "end"))

  sender_tag <- if (!is.null(sender)) {
    if (show_sender) tags$header(sender) else span(class = "sr-only", sender)
  }

  if (!is.null(avatar)) {
    avatar <- htmltools::tagAppendAttributes(avatar, `aria-hidden` = "true")
  }

  bc_tag(tags$li(
    class = "message",
    `data-align` = if (align == "end") "end",
    avatar,
    div(
      sender_tag,
      ...,
      if (!is.null(footer)) tags$footer(footer)
    )
  ))
}

#' @rdname bc_message
#' @param label String. The conversation's accessible name. Defaults to
#'   `"Conversation"`.
#' @param grouped Bool. Stack consecutive messages from the same sender more
#'   closely. Defaults to `FALSE`.
#' @export
bc_message_list <- function(..., label = "Conversation", grouped = FALSE) {
  check_string(label, allow_empty = FALSE)
  check_bool(grouped)

  bc_tag(tags$ol(
    role = "list",
    `aria-label` = label,
    class = if (grouped) "message-group" else "flex flex-col gap-6",
    ...
  ))
}
