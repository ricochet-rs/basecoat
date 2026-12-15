# An avatar is `<span class="avatar">` with the image first and a fallback
# `<span>` after it, so a missing or slow image falls back to initials. A badge
# is a further `<span class="avatar-badge">`, and a group is a parent
# `<div class="avatar-group">` that overlaps its children.

bc_avatar_sizes <- c("default", "sm", "lg")

#' Avatar
#'
#' Create a small round image with an initials fallback.
#'
#' @param ... tag attributes and content.
#' @param src a character scalar, default `NULL`. The image URL. When `NULL`,
#'   only the initials are shown.
#' @param alt a character scalar, default `NULL`. Alt text for the image.
#' @param fallback a character scalar, default `NULL`. Initials or short text
#'   shown when the image is missing.
#' @param size a character scalar, default `"default"`. One of
#'   `r toString(bc_avatar_sizes)`.
#' @param badge a [bc_avatar_badge()], default `NULL`.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_avatar(src = "https://github.com/shadcn.png", alt = "@shadcn", fallback = "CN")
#'
#' bc_avatar(fallback = "JP", size = "lg")
bc_avatar <- function(
  ...,
  src = NULL,
  alt = NULL,
  fallback = NULL,
  size = "default",
  badge = NULL
) {
  size <- arg_match(size, bc_avatar_sizes)
  check_string(src, allow_null = TRUE, allow_empty = FALSE)
  check_string(alt, allow_null = TRUE)
  check_string(fallback, allow_null = TRUE, allow_empty = FALSE)

  bc_tag(span(
    class = "avatar",
    `data-size` = if (size != "default") size,
    ...,
    if (!is.null(src)) tags$img(src = src, alt = alt),
    if (!is.null(fallback)) span(fallback),
    badge
  ))
}

#' @rdname bc_avatar
#' @param count a character scalar or `htmltools::tag`, default `NULL`. Text or an icon
#'   shown after the last avatar.
#' @export
#' @examples
#'
#' bc_avatar_group(
#'   bc_avatar(fallback = "CN"),
#'   bc_avatar(fallback = "LR"),
#'   count = "+3"
#' )
bc_avatar_group <- function(..., count = NULL) {
  bc_tag(div(
    class = "avatar-group",
    ...,
    if (!is.null(count)) span(`data-count` = NA, count)
  ))
}

#' @rdname bc_avatar
#' @export
#' @examples
#'
#' bc_avatar(
#'   fallback = "CN",
#'   badge = bc_avatar_badge(class = "bg-green-600")
#' )
bc_avatar_badge <- function(...) {
  bc_tag(span(class = "avatar-badge", ...))
}
