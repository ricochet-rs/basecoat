#' Context Menu
#'
#' Create a menu that opens when an area is right-clicked.
#'
#' @param target an `htmltools::tag` or character scalar. The area that opens the menu.
#' @param ... menu items from [bc_dropdown_item()], [bc_dropdown_checkbox()],
#'   [bc_dropdown_radio()], [bc_dropdown_group()], and
#'   [bc_dropdown_separator()]. A string becomes a [bc_dropdown_item()].
#' @param id a character scalar, default `NULL`. The ID. When `NULL`, a random
#'   ID is used.
#' @param class a character vector, default `NULL`. Extra CSS classes for the
#'   target.
#' @return An htmltools tag.
#' @details
#' Keyboard users open the menu by focusing the target and pressing Shift+F10
#' or the Menu key. Touch screens may not open it at all, so offer the same
#' actions somewhere else when they matter.
#' @export
#' @examples
#' bc_context_menu(
#'   "Right click here",
#'   bc_dropdown_item("Back", shortcut = "Alt+Left"),
#'   bc_dropdown_item("Forward", disabled = TRUE),
#'   bc_dropdown_item("Reload"),
#'   bc_dropdown_separator(),
#'   bc_dropdown_checkbox("Show bookmarks", checked = TRUE),
#'   class = "flex h-36 w-72 items-center justify-center rounded-lg border border-dashed text-sm"
#' )
bc_context_menu <- function(target, ..., id = NULL, class = NULL) {
  check_character(class, allow_null = TRUE, allow_empty = TRUE)

  if (is.null(id)) {
    id <- paste0(
      "context-menu-",
      paste0(sample(1:9, 8, replace = TRUE), collapse = "")
    )
  }

  bc_tag(htmltools::attachDependencies(
    div(
      class = "context-menu",
      id = id,
      div(
        id = paste0(id, "-target"),
        class = class,
        tabindex = "0",
        `aria-controls` = paste0(id, "-menu"),
        target
      ),
      div(
        role = "menu",
        id = paste0(id, "-menu"),
        `aria-labelledby` = paste0(id, "-target"),
        popover = "manual",
        hidden = NA,
        dropdown_items(list(...))
      )
    ),
    bc_script_dep("context-menu")
  ))
}
