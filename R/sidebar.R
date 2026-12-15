# A sidebar is a fixed `<aside>` beside page content. Basecoat handles the fixed
# positioning and overlay behaviour, and the app provides the navigation data and
# current route, so the inner builders are named structure markers: a group is
# a heading and its `<ul>`, an item is the `<a>` or `<button>` that has the
# route attributes, and a submenu is a `<details>` disclosure. The nav wraps an
# optional header, a scrollable content `<section>` and an optional footer.

bc_sidebar_variants <- c("default", "outline")
bc_sidebar_sizes <- c("default", "sm", "lg")

bc_sidebar_id <- function(prefix) {
  paste0(prefix, "-", paste0(sample(1:9, 8, replace = TRUE), collapse = ""))
}

#' Sidebar
#'
#' Create a collapsible sidebar for navigation.
#'
#' @param ... for `bc_sidebar()`, sidebar content such as
#'   [bc_sidebar_group()] and [bc_sidebar_separator()]. It scrolls when tall.
#' @param side a character scalar, default `"left"`. The side of the page,
#'   `"left"` or `"right"`.
#' @param header an `htmltools::tag`, default `NULL`. Content for the top of the sidebar, such
#'   as a logo or workspace picker.
#' @param footer an `htmltools::tag`, default `NULL`. Content for the bottom of the sidebar,
#'   such as an account menu.
#' @param aria_label a character scalar, default `"Sidebar navigation"`.
#'   Accessible name for the sidebar.
#' @param initial_open a logical scalar, default `NULL`. Whether the sidebar
#'   starts open on wide screens.
#' @param initial_mobile_open a logical scalar, default `NULL`. Whether the
#'   sidebar starts open on small screens.
#' @param breakpoint a character scalar, default `NULL`. The screen width below
#'   which the sidebar switches to its mobile layout, such as `"48rem"`.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_sidebar(
#'   id = "sidebar",
#'   bc_sidebar_group(
#'     "Getting started",
#'     bc_sidebar_item("Playground", href = "#", aria_current = TRUE),
#'     bc_sidebar_item("Models", href = "#"),
#'     bc_sidebar_submenu(
#'       "Settings",
#'       bc_sidebar_item("General", href = "#"),
#'       bc_sidebar_item("Limits", href = "#")
#'     )
#'   ),
#'   bc_sidebar_separator(),
#'   bc_sidebar_group(
#'     "Account",
#'     bc_sidebar_item("Billing", href = "#")
#'   )
#' )
bc_sidebar <- function(
  id = NULL,
  ...,
  side = "left",
  header = NULL,
  footer = NULL,
  aria_label = "Sidebar navigation",
  initial_open = NULL,
  initial_mobile_open = NULL,
  breakpoint = NULL
) {
  side <- arg_match(side, c("left", "right"))
  check_string(aria_label, allow_empty = FALSE)
  check_bool(initial_open, allow_null = TRUE)
  check_bool(initial_mobile_open, allow_null = TRUE)
  check_string(breakpoint, allow_null = TRUE, allow_empty = FALSE)

  bc_tag(htmltools::attachDependencies(
    tags$aside(
      id = id,
      class = "sidebar",
      `data-input` = if (!is.null(id)) NA,
      `data-side` = side,
      `data-initial-open` = if (!is.null(initial_open)) tolower(initial_open),
      `data-initial-mobile-open` = if (!is.null(initial_mobile_open)) {
        tolower(initial_mobile_open)
      },
      `data-breakpoint` = breakpoint,
      tags$nav(
        `aria-label` = aria_label,
        if (!is.null(header)) tags$header(header),
        tags$section(class = "scrollbar scrollbar-thin", ...),
        if (!is.null(footer)) tags$footer(footer)
      )
    ),
    bc_script_dep("sidebar")
  ))
}

#' @rdname bc_sidebar
#' @param title a character scalar. The group title, also used as its accessible name.
#' @param id a character scalar, default `NULL`. The ID. `bc_sidebar_group()`
#'   and `bc_sidebar_submenu()` use a random ID when `NULL`. With [bc_shiny_deps()],
#'   `input$id` is `TRUE` while a `bc_sidebar()` given an `id` is open.
#' @param ... for `bc_sidebar_group()` and `bc_sidebar_submenu()`, items such
#'   as [bc_sidebar_item()]. For `bc_sidebar_item()`, extra tag attributes.
#' @export
#' @examples
#'
#' bs_group <- bc_sidebar_group(
#'   "Workspace",
#'   bc_sidebar_item("Dashboard", href = "#")
#' )
bc_sidebar_group <- function(title, ..., id = NULL) {
  check_string(title, allow_empty = FALSE)
  check_string(id, allow_null = TRUE, allow_empty = FALSE)

  if (is.null(id)) {
    id <- bc_sidebar_id("sidebar-group")
  }

  bc_tag(div(
    role = "group",
    `aria-labelledby` = id,
    tags$h3(id = id, title),
    tags$ul(lapply(list(...), tags$li))
  ))
}

#' @rdname bc_sidebar
#' @param label a character scalar. Text shown on the item or submenu.
#' @param href a character scalar, default `NULL`. A link URL. When `NULL`, the
#'   item is a button.
#' @param icon an `htmltools::tag`, default `NULL`. An icon shown before the label, such as one
#'   from [phosphoricons](https://dreamrs.github.io/phosphoricons/).
#' @param variant a character scalar, default `"default"`. One of
#'   `r toString(bc_sidebar_variants)`.
#' @param size a character scalar, default `"default"`. One of
#'   `r toString(bc_sidebar_sizes)`.
#' @param active a logical scalar, default `FALSE`. Highlight the item as
#'   active.
#' @param disabled a logical scalar, default `FALSE`. Whether the item is
#'   disabled.
#' @param aria_current a logical scalar, default `FALSE`. Mark the item as the
#'   current page for screen readers.
#' @param keep_mobile_open a logical scalar, default `FALSE`. Keep the mobile
#'   sidebar open when the item is clicked.
#' @export
#' @examples
#'
#' bc_sidebar_item("Profile", href = "/profile", aria_current = TRUE)
bc_sidebar_item <- function(
  label,
  href = NULL,
  ...,
  icon = NULL,
  variant = "default",
  size = "default",
  active = FALSE,
  disabled = FALSE,
  aria_current = FALSE,
  keep_mobile_open = FALSE
) {
  variant <- arg_match(variant, bc_sidebar_variants)
  size <- arg_match(size, bc_sidebar_sizes)
  check_string(label, allow_empty = FALSE)
  check_string(href, allow_null = TRUE, allow_empty = FALSE)
  check_bool(active)
  check_bool(disabled)
  check_bool(aria_current)
  check_bool(keep_mobile_open)

  item_tag <- if (!is.null(href)) tags$a else tags$button

  bc_tag(item_tag(
    href = href,
    type = if (is.null(href)) "button",
    `data-variant` = if (variant != "default") variant,
    `data-size` = if (size != "default") size,
    `data-active` = if (active) "true",
    `data-keep-mobile-sidebar-open` = if (keep_mobile_open) "true",
    `aria-current` = if (aria_current) "page",
    `aria-disabled` = if (disabled && !is.null(href)) "true",
    disabled = if (is.null(href) && disabled) NA,
    ...,
    icon,
    tags$span(label)
  ))
}

#' @rdname bc_sidebar
#' @export
#' @examples
#'
#' bc_sidebar_submenu(
#'   "Settings",
#'   bc_sidebar_item("General", href = "#")
#' )
bc_sidebar_submenu <- function(
  label,
  ...,
  id = NULL,
  icon = NULL,
  variant = "default",
  size = "default",
  active = FALSE,
  keep_mobile_open = FALSE
) {
  check_string(label, allow_empty = FALSE)
  check_string(id, allow_null = TRUE, allow_empty = FALSE)
  variant <- arg_match(variant, bc_sidebar_variants)
  size <- arg_match(size, bc_sidebar_sizes)
  check_bool(active)
  check_bool(keep_mobile_open)

  if (is.null(id)) {
    id <- bc_sidebar_id("sidebar-submenu")
  }
  content_id <- paste0(id, "-content")

  bc_tag(tags$details(
    id = id,
    tags$summary(
      `aria-controls` = content_id,
      `data-variant` = if (variant != "default") variant,
      `data-size` = if (size != "default") size,
      `data-active` = if (active) "true",
      `data-keep-mobile-sidebar-open` = if (keep_mobile_open) "true",
      icon,
      tags$span(label)
    ),
    tags$ul(id = content_id, lapply(list(...), tags$li))
  ))
}

#' @rdname bc_sidebar
#' @export
bc_sidebar_separator <- function() {
  bc_tag(tags$hr(role = "separator"))
}
