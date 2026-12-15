# A breadcrumb is a `nav` landmark with an ordered list of the page hierarchy.
# Each separator is a hidden `<li>` between items, and the current page
# is marked with `aria-current="page"`.

#' Breadcrumb
#'
#' Create a trail of links from the top of the site to the current page.
#'
#' @param ... items from [bc_breadcrumb_item()]. Separators are added between
#'   items for you.
#' @param label a character scalar, default `"Breadcrumb"`. Accessible name
#'   for the breadcrumb.
#' @param separator a character scalar, default `"chevron-right"`. The
#'   separator icon, `"chevron-right"` or `"dot"`.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_breadcrumb(
#'   bc_breadcrumb_item("Home", href = "#"),
#'   bc_breadcrumb_item("Components", href = "#"),
#'   bc_breadcrumb_item("Breadcrumb", current = TRUE)
#' )
#'
#' bc_breadcrumb(
#'   bc_breadcrumb_item("Docs", href = "#"),
#'   bc_breadcrumb_item("Theming", current = TRUE),
#'   separator = "dot"
#' )
#'
#' bc_breadcrumb_separator("dot")
bc_breadcrumb <- function(
  ...,
  label = "Breadcrumb",
  separator = "chevron-right"
) {
  separator <- arg_match(separator, c("chevron-right", "dot"))
  check_string(label, allow_empty = FALSE)

  items <- list(...)
  if (length(items) > 1) {
    items <- c(
      unlist(
        lapply(seq_len(length(items) - 1), function(i) {
          list(items[[i]], bc_breadcrumb_separator(separator))
        }),
        recursive = FALSE
      ),
      items[length(items)]
    )
  }

  bc_tag(tags$nav(
    class = "breadcrumb",
    `aria-label` = label,
    tags$ol(items)
  ))
}

#' @rdname bc_breadcrumb
#' @param item a character scalar. The item's label.
#' @param href a character scalar, default `NULL`. The link URL.
#' @param current a logical scalar, default `FALSE`. Whether this is the
#'   current page, shown as text instead of a link.
#' @export
bc_breadcrumb_item <- function(item, href = NULL, current = FALSE) {
  check_string(item, allow_empty = FALSE)
  check_string(href, allow_null = TRUE, allow_empty = FALSE)
  check_bool(current)

  if (current) {
    return(bc_tag(tags$li(span(`aria-current` = "page", item))))
  }

  bc_tag(tags$li(a(href = href, item)))
}

#' @rdname bc_breadcrumb
#' @param icon a character scalar, default `"chevron-right"`. The separator
#'   icon, `"chevron-right"` or `"dot"`.
#' @export
bc_breadcrumb_separator <- function(icon = "chevron-right") {
  icon <- arg_match(icon, c("chevron-right", "dot"))

  bc_tag(tags$li(
    `aria-hidden` = "true",
    breadcrumb_icon(icon)
  ))
}

breadcrumb_icon <- function(icon) {
  if (icon == "dot") {
    return(bc_icon("dot"))
  }

  # data-rtl-flip is what turns the chevron around under dir="rtl".
  HTML(sub(
    "<svg ",
    '<svg data-rtl-flip ',
    as.character(bc_icon("caret-right")),
    fixed = TRUE
  ))
}
