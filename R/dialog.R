#' Dialog
#'
#' Create a modal dialog with a title, content, and actions.
#'
#' @param id a character scalar. The dialog's ID, which [bc_dialog_trigger()] targets.
#'   With [bc_shiny_deps()], `input$id` is `TRUE` while the dialog is open.
#' @param title a character scalar or `htmltools::tag`, default `NULL`. The dialog title.
#' @param description a character scalar or `htmltools::tag`, default `NULL`. Text under
#'   the title.
#' @param content an `htmltools::tag` or `htmltools::tagList`, default `NULL`. The main content, which
#'   scrolls when tall.
#' @param actions an `htmltools::tag` or `htmltools::tagList`, default `NULL`. Buttons at the bottom of
#'   the dialog.
#' @param ... extra tag attributes.
#' @param open a logical scalar, default `FALSE`. Whether the dialog starts
#'   open.
#' @param close_on_click a logical scalar, default `TRUE`. Whether a click
#'   outside the dialog closes it.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_dialog_trigger("profile-dialog", class = "btn", "Edit profile")
#'
#' bc_dialog(
#'   id = "profile-dialog",
#'   title = "Edit profile",
#'   description = "Make changes to your profile here.",
#'   content = bc_input(id = "name", label = "Name", value = "Pedro Duarte"),
#'   actions = htmltools::tagList(
#'     bc_dialog_close("Cancel", variant = "outline"),
#'     bc_dialog_close("Save changes")
#'   )
#' )
bc_dialog <- function(
  id,
  title = NULL,
  description = NULL,
  content = NULL,
  actions = NULL,
  ...,
  open = FALSE,
  close_on_click = TRUE
) {
  check_string(id, allow_empty = FALSE)
  check_bool(open)
  check_bool(close_on_click)

  # Generate IDs for title and description if not provided
  title_id <- if (!is.null(title)) paste0(id, "-title")
  desc_id <- if (!is.null(description)) paste0(id, "-description")

  # Build dialog structure
  dialog_content <- div(
    class = "sm:max-w-sm",
    tags$header(
      tags$h2(id = title_id, title),
      if (!is.null(description)) p(id = desc_id, description)
    ),
    # The panel is a capped flex column with no overflow of its own, so tall
    # content pushes the footer past the bottom edge unless the body scrolls.
    if (!is.null(content)) {
      tags$section(class = "min-h-0 overflow-y-auto", content)
    },
    if (!is.null(actions)) tags$footer(actions),
    # Close button
    tags$button(
      type = "button",
      class = "btn",
      `data-variant` = "ghost",
      `data-size` = "icon-sm",
      `aria-label` = "Close dialog",
      onclick = paste0("this.closest('dialog').close()"),
      bc_icon("x")
    )
  )

  # Build the dialog element
  dialog <- tags$dialog(
    id = id,
    class = "dialog",
    `data-input` = NA,
    `aria-labelledby` = if (!is.null(title)) title_id,
    `aria-describedby` = if (!is.null(description)) desc_id,
    onclick = if (close_on_click) {
      paste0("if (event.target === this) this.close()")
    },
    dialog_content
  )

  # Add the open attribute if needed
  if (open) {
    dialog <- htmltools::tagAppendAttributes(dialog, `open` = NA)
  }

  bc_tag(dialog)
}

#' Dialog Trigger Button
#'
#' Create a button that opens a dialog.
#'
#' @param dialog_id a character scalar. The ID of the dialog to open.
#' @param ... tag attributes and content, such as the label.
#' @param aria_label a character scalar, default `NULL`. Accessible name for
#'   the button. Set it when the button has no visible text, such as an
#'   icon-only button.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_dialog_trigger("terms-dialog", class = "btn", "Open Dialog")
#'
#' bc_dialog(
#'   id = "terms-dialog",
#'   title = "Terms",
#'   description = "The dialog the button above opens."
#' )
bc_dialog_trigger <- function(dialog_id, ..., aria_label = NULL) {
  check_string(dialog_id, allow_empty = FALSE)
  check_string(aria_label, allow_null = TRUE, allow_empty = FALSE)

  bc_tag(tags$button(
    type = "button",
    `aria-label` = aria_label,
    onclick = paste0("document.getElementById('", dialog_id, "').showModal()"),
    ...
  ))
}
#' @rdname bc_dialog
#' @param label a character scalar or `htmltools::tag`, default `"Close"`. The button's
#'   label.
#' @param variant a character scalar, default `"primary"`. The button variant,
#'   as in [bc_button()].
#' @export
#' @examples
#'
#' bc_dialog_close("Cancel", variant = "outline")
bc_dialog_close <- function(label = "Close", ..., variant = "primary") {
  bc_button(
    label,
    ...,
    variant = variant,
    onclick = "this.closest('dialog').close()"
  )
}
