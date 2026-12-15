#' Select
#'
#' Create a dropdown for selecting one or more options.
#'
#' @param ... options from [bc_select_option()], or a character vector of
#'   values. For custom content, pass a tag with `role = "option"`.
#' @param placeholder a character scalar, default `NULL`. Text shown while
#'   nothing is chosen.
#' @param name a character scalar, default `NULL`. The form field name. When
#'   `NULL`, `id` is used.
#' @param id a character scalar, default `NULL`. The select's ID. When `NULL`,
#'   a random ID is used.
#' @param selected a character vector, default `NULL`. The starting value, or
#'   values when `multiple = TRUE`. When `NULL`, a single select with no
#'   `placeholder` starts on its first option.
#' @param disabled a logical scalar, default `FALSE`. Whether the select is
#'   disabled.
#' @param invalid a logical scalar, default `FALSE`. Whether to show the
#'   invalid state.
#' @param multiple a logical scalar, default `FALSE`. Whether the user can
#'   select several options.
#' @param close_on_select a logical scalar, default `!multiple`. Whether
#'   selecting an option closes the list.
#' @param class a character vector, default `NULL`. CSS classes for the select
#'   button. Set the width here, such as `w-full`. When `NULL`, the width is
#'   `w-[180px]`.
#' @param aria_label a character scalar, default `NULL`. Accessible name for
#'   the select. Set it when there is no visible label.
#' @return An htmltools tag.
#' @details
#' Submits a string, or a JSON array when `multiple = TRUE`.
#' @seealso [bc_select_option()]
#' @export
#' @examples
#' bc_select(
#'   "Apple",
#'   "Banana",
#'   "Blueberry",
#'   placeholder = "Select a fruit"
#' )
#'
#' bc_select(
#'   bc_select_option("light", "Light"),
#'   bc_select_option("dark", "Dark"),
#'   bc_select_option("system", "System"),
#'   placeholder = "Theme",
#'   name = "appearance",
#'   selected = "dark"
#' )
#'
#' bc_select(
#'   "tank",
#'   "healer",
#'   "dps",
#'   placeholder = "Any role",
#'   multiple = TRUE,
#'   selected = c("tank", "healer"),
#'   class = "w-full"
#' )
bc_select <- function(
  ...,
  placeholder = NULL,
  name = NULL,
  id = NULL,
  selected = NULL,
  disabled = FALSE,
  invalid = FALSE,
  multiple = FALSE,
  close_on_select = !multiple,
  class = NULL,
  aria_label = NULL
) {
  check_string(placeholder, allow_null = TRUE, allow_empty = TRUE)
  check_string(name, allow_null = TRUE, allow_empty = FALSE)
  check_string(id, allow_null = TRUE, allow_empty = FALSE)
  check_character(selected, allow_null = TRUE, allow_empty = TRUE)
  check_bool(disabled)
  check_bool(invalid)
  check_bool(multiple)
  check_bool(close_on_select)
  check_character(class, allow_null = TRUE, allow_empty = TRUE)
  check_string(aria_label, allow_null = TRUE, allow_empty = FALSE)

  if (is.null(id)) {
    id <- paste0(
      "select-",
      paste0(sample(1:9, 8, replace = TRUE), collapse = "")
    )
  }

  name <- name %||% id
  chosen <- selected[nzchar(selected)]
  items <- list2(...)
  options <- select_items(items, chosen)

  if (!multiple && !length(chosen) && is.null(placeholder)) {
    chosen <- select_first_value(options)
    options <- select_items(items, chosen)
  }

  trigger <- tags$button(
    type = "button",
    class = c(if (is.null(class)) "w-[180px]", class),
    id = paste0(id, "-trigger"),
    `aria-haspopup` = "listbox",
    `aria-expanded` = "false",
    `aria-controls` = paste0(id, "-listbox"),
    disabled = if (disabled) NA,
    `aria-invalid` = if (invalid) "true",
    `aria-label` = aria_label,
    span(class = "truncate", select_label(placeholder, chosen, multiple)),
    bc_icon("caret-down", class = "text-muted-foreground opacity-50 shrink-0")
  )

  bc_tag(htmltools::attachDependencies(
    div(
      class = "select",
      id = id,
      `data-placeholder` = placeholder,
      `data-close-on-select` = tolower(close_on_select),
      `data-disabled` = if (disabled) NA,
      `data-invalid` = if (invalid) NA,
      trigger,
      div(
        id = paste0(id, "-popover"),
        `data-popover` = NA,
        `aria-hidden` = "true",
        div(
          role = "listbox",
          id = paste0(id, "-listbox"),
          `aria-orientation` = "vertical",
          `aria-labelledby` = paste0(id, "-trigger"),
          # The script reads multiple from here, not from the root.
          `aria-multiselectable` = if (multiple) "true",
          options
        )
      ),
      tags$input(
        type = "hidden",
        name = name,
        value = select_value(chosen, multiple)
      )
    ),
    bc_script_dep("select", popover = TRUE)
  ))
}

# A string, a `bc_select_option()`, a tag that already is an option, or a list
# of any of those, since building options with `lapply()` is the common case.
select_items <- function(items, chosen) {
  unlist(
    lapply(items, function(item) select_item(item, chosen)),
    recursive = FALSE
  )
}

select_item <- function(item, chosen) {
  if (inherits(item, "shiny.tag") || inherits(item, "shiny.tag.list")) {
    return(list(item))
  }

  if (is.character(item)) {
    return(lapply(item, function(value) {
      select_option_tag(list(value = value), chosen)
    }))
  }

  # A list with no `value` is a list of options rather than one option.
  if (is.list(item) && is.null(item$value)) {
    return(select_items(item, chosen))
  }

  list(select_option_tag(item, chosen))
}

# The script seeds a single select from `aria-selected` and a multiple one from
# the hidden input, so both are written.
select_option_tag <- function(option, chosen) {
  div(
    role = "option",
    `data-value` = option$value,
    `aria-selected` = if (option$value %in% chosen) "true",
    option$label %||% option$value
  )
}

select_first_value <- function(options) {
  for (option in options) {
    value <- if (inherits(option, "shiny.tag")) option$attribs[["data-value"]]
    if (!is.null(value)) {
      return(value)
    }
  }
  NULL
}

# What the trigger reads before any script runs, so the closed control is not
# blank on a server rendered page.
select_label <- function(placeholder, chosen, multiple) {
  if (!length(chosen)) {
    return(placeholder)
  }

  if (multiple) {
    return(paste(chosen, collapse = ", "))
  }

  chosen[[1]]
}

select_value <- function(chosen, multiple) {
  if (!multiple) {
    return(if (length(chosen)) chosen[[1]] else "")
  }

  if (!length(chosen)) {
    return("[]")
  }

  paste0("[", paste(sprintf('"%s"', chosen), collapse = ", "), "]")
}
#' Select Option
#'
#' Create one option for [bc_select()].
#'
#' @param value a character scalar. The option's value.
#' @param label a character scalar, default `NULL`. The text shown. When
#'   `NULL`, `value` is used.
#' @return A list with `value` and `label`.
#' @export
#' @examples
#' bc_select_option("dark", "Dark")
#'
#' bc_select(
#'   bc_select_option("us-east-1", "US East"),
#'   bc_select_option("eu-west-1", "EU West"),
#'   placeholder = "Region"
#' )
bc_select_option <- function(value, label = NULL) {
  check_string(value, allow_empty = FALSE)

  list(
    value = value,
    label = label %||% value
  )
}
