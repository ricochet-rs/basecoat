# Kbd is the singleton root class on a `<kbd>`: the key label is the child, and
# everything else is an attribute in `...`. Grouping keys is a wrapper's job, and
# a page usually does that with a flex layout, either Tailwind's `inline-flex`
# utilities or inline styles. Keyboard labels are direction-neutral.

#' Keyboard Key
#'
#' Create a keyboard key label.
#'
#' @param label a character scalar. Text on the key, such as `"\u2318K"`.
#' @param ... extra tag attributes.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_kbd("\u2318K")
#'
#' bc_kbd("\u23CE", `data-icon` = "inline-end")
bc_kbd <- function(label, ...) {
  check_string(label, allow_empty = FALSE)
  bc_tag(tags$kbd(class = "kbd", ..., label))
}
