#' Navigation Menu
#'
#' Create a row of links for navigating a website, where an item can open a
#' panel of further links.
#'
#' @param ... for `bc_navigation_menu()`, items from
#'   `bc_navigation_menu_item()`. For `bc_navigation_menu_item()`, links from
#'   `bc_navigation_menu_link()` shown in the item's panel.
#' @param label a character scalar, default `"Main navigation"`. The menu's
#'   accessible name.
#' @param class a character vector, default `NULL`. Extra CSS classes. For
#'   `bc_navigation_menu_item()`, classes for the list of links in the panel,
#'   such as a width or a grid.
#' @return An htmltools tag.
#' @details
#' Panels open on hover or click. Use [bc_menubar()] for application menus
#' rather than links.
#' @export
#' @examples
#' bc_navigation_menu(
#'   bc_navigation_menu_item(
#'     "Getting started",
#'     bc_navigation_menu_link(
#'       "Introduction",
#'       "/introduction",
#'       description = "What basecoat is and when to use it."
#'     ),
#'     bc_navigation_menu_link(
#'       "Installation",
#'       "/installation",
#'       description = "Install the package and load its assets."
#'     ),
#'     class = "w-72"
#'   ),
#'   bc_navigation_menu_item("About", href = "/about")
#' )
bc_navigation_menu <- function(..., label = "Main navigation", class = NULL) {
  check_string(label, allow_empty = FALSE)
  check_character(class, allow_null = TRUE, allow_empty = TRUE)

  bc_tag(htmltools::attachDependencies(
    tags$nav(
      class = c("navigation-menu", class),
      `aria-label` = label,
      tags$ul(...)
    ),
    bc_script_dep("navigation-menu")
  ))
}

#' @rdname bc_navigation_menu
#' @param title a character scalar. The item's label.
#' @param href a character scalar, default `NULL`. Where the item links to.
#'   Give `href` for a plain link and `...` for a panel.
#' @param align a character scalar, default `"start"`. Alignment of the panel
#'   under the item. One of `"start"`, `"center"`, or `"end"`.
#' @param id a character scalar, default `NULL`. The panel's ID. When `NULL`, a
#'   random ID is used.
#' @export
bc_navigation_menu_item <- function(
  title,
  ...,
  href = NULL,
  align = "start",
  id = NULL,
  class = NULL
) {
  check_string(title, allow_empty = FALSE)
  check_string(href, allow_null = TRUE, allow_empty = FALSE)
  align <- arg_match(align, c("start", "center", "end"))
  check_string(id, allow_null = TRUE, allow_empty = FALSE)
  check_character(class, allow_null = TRUE, allow_empty = TRUE)

  if (!is.null(href)) {
    return(bc_tag(tags$li(tags$a(href = href, title))))
  }

  if (is.null(id)) {
    id <- paste0(
      "navigation-menu-",
      paste0(sample(1:9, 8, replace = TRUE), collapse = "")
    )
  }

  bc_tag(tags$li(
    tags$button(
      type = "button",
      `aria-controls` = id,
      `aria-expanded` = "false",
      title,
      # The script rotates a trailing SVG as the chevron.
      bc_icon("caret-down")
    ),
    div(
      id = id,
      `data-popover` = NA,
      `data-align` = if (align != "start") align,
      `aria-hidden` = "true",
      inert = NA,
      tags$ul(class = c("grid gap-2", class), lapply(list(...), tags$li))
    )
  ))
}

#' @rdname bc_navigation_menu
#' @param description a character scalar, default `NULL`. Text under the
#'   link's title.
#' @export
bc_navigation_menu_link <- function(title, href, description = NULL) {
  check_string(title, allow_empty = FALSE)
  check_string(href, allow_empty = FALSE)
  check_string(description, allow_null = TRUE, allow_empty = TRUE)

  if (is.null(description)) {
    return(bc_tag(tags$a(href = href, title)))
  }

  bc_tag(tags$a(
    href = href,
    class = "flex-col items-start gap-1",
    div(class = "font-medium leading-none", title),
    p(class = "line-clamp-2 leading-snug text-muted-foreground", description)
  ))
}
