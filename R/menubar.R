#' Menubar
#'
#' Create a row of application menus, such as File, Edit, and View.
#'
#' @param ... for `bc_menubar()`, menus from `bc_menubar_menu()`. For
#'   `bc_menubar_menu()`, menu items from [bc_dropdown_item()],
#'   [bc_dropdown_checkbox()], [bc_dropdown_radio()], [bc_dropdown_group()],
#'   and [bc_dropdown_separator()]. A string becomes a [bc_dropdown_item()].
#' @param label a character scalar. The menu bar's accessible name.
#' @param class a character vector, default `NULL`. Extra CSS classes.
#' @return An htmltools tag.
#' @details
#' Use [bc_navigation_menu()] for links around a website. A menu bar is for
#' actions inside an application.
#' @export
#' @examples
#' bc_menubar(
#'   bc_menubar_menu(
#'     "File",
#'     bc_dropdown_item("New tab", shortcut = "Ctrl+T"),
#'     bc_dropdown_item("New window", shortcut = "Ctrl+N"),
#'     bc_dropdown_separator(),
#'     bc_dropdown_item("Print", shortcut = "Ctrl+P")
#'   ),
#'   bc_menubar_menu(
#'     "View",
#'     bc_dropdown_checkbox("Word wrap", checked = TRUE),
#'     bc_dropdown_checkbox("Show line numbers")
#'   ),
#'   label = "Editor"
#' )
bc_menubar <- function(..., label, class = NULL) {
  check_string(label, allow_empty = FALSE)
  check_character(class, allow_null = TRUE, allow_empty = TRUE)

  bc_tag(htmltools::attachDependencies(
    div(
      class = c("menubar", class),
      role = "menubar",
      `aria-label` = label,
      ...
    ),
    bc_script_dep("menubar")
  ))
}

#' @rdname bc_menubar
#' @param title a character scalar. The label of the menu's button.
#' @param align a character scalar, default `"start"`. Use `"end"` for a menu
#'   near the right edge of the page.
#' @param id a character scalar, default `NULL`. The menu's ID. When `NULL`, a
#'   random ID is used.
#' @export
bc_menubar_menu <- function(title, ..., align = "start", id = NULL) {
  check_string(title, allow_empty = FALSE)
  align <- arg_match(align, c("start", "end"))
  check_string(id, allow_null = TRUE, allow_empty = FALSE)

  if (is.null(id)) {
    id <- paste0(
      "menubar-menu-",
      paste0(sample(1:9, 8, replace = TRUE), collapse = "")
    )
  }

  trigger_id <- paste0(id, "-trigger")
  menu_id <- paste0(id, "-menu")

  bc_tag(div(
    role = "none",
    id = id,
    tags$button(
      type = "button",
      role = "menuitem",
      id = trigger_id,
      `aria-haspopup` = "menu",
      `aria-expanded` = "false",
      `aria-controls` = menu_id,
      title
    ),
    div(
      id = menu_id,
      role = "menu",
      `aria-labelledby` = trigger_id,
      `data-popover` = NA,
      `data-align` = if (align == "end") "end",
      `aria-hidden` = "true",
      inert = NA,
      dropdown_items(list(...))
    )
  ))
}
