# A badge is `class="badge"` plus a `data-variant` for anything but the default.
# Inline SVG children are spaced by the badge's own gap.

bc_badge_variants <- c(
  "default",
  "secondary",
  "destructive",
  "outline",
  "ghost"
)

#' Badge
#'
#' Create a small inline status label.
#'
#' @param ... tag attributes and content, such as the label text.
#' @param variant a character scalar, default `"default"`. One of
#'   `r toString(bc_badge_variants)`.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_badge("stable")
#'
#' bc_badge("wipe", variant = "destructive")
bc_badge <- function(..., variant = "default") {
  variant <- arg_match(variant, bc_badge_variants)

  bc_tag(span(
    class = "badge",
    `data-variant` = if (variant != "default") variant,
    ...
  ))
}
