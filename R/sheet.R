#' Sheet
#'
#' Create a modal panel that slides in from the side of the page, for viewing
#' or editing information next to the current page.
#'
#' @param ... sheet content.
#' @param side a character scalar, default `"right"`. The edge the sheet slides
#'   from. One of `"right"`, `"left"`, `"top"`, or `"bottom"`.
#' @param trigger a character scalar, default `"Open Sheet"`. Label for a
#'   button that opens the sheet. Use `NULL` for no button.
#' @param close a logical scalar, default `TRUE`. Show a close button in the
#'   corner.
#' @inheritParams bc_drawer
#' @return A tag list of the button and the sheet. With `trigger = NULL`, an
#'   htmltools tag.
#' @details
#' Open a sheet without a trigger from your own button with
#' [bc_dialog_trigger()], and close it from inside with [bc_dialog_close()].
#' @export
#' @examples
#' bc_sheet(
#'   bc_input(id = "project-name", label = "Name", value = "Basecoat"),
#'   title = "Project details",
#'   description = "Review the information for this project.",
#'   trigger = "Project details",
#'   actions = bc_dialog_close("Save")
#' )
bc_sheet <- function(
  ...,
  id = NULL,
  side = "right",
  trigger = "Open Sheet",
  title = NULL,
  description = NULL,
  actions = NULL,
  close = TRUE,
  class = NULL
) {
  side <- arg_match(side, c("right", "left", "top", "bottom"))
  check_string(trigger, allow_null = TRUE, allow_empty = FALSE)
  check_string(title, allow_null = TRUE, allow_empty = FALSE)
  check_string(description, allow_null = TRUE, allow_empty = TRUE)
  check_bool(close)
  check_character(class, allow_null = TRUE, allow_empty = TRUE)

  if (is.null(id)) {
    id <- paste0(
      "sheet-",
      paste0(sample(1:9, 8, replace = TRUE), collapse = "")
    )
  }

  title_id <- paste0(id, "-title")
  desc_id <- paste0(id, "-description")

  dialog <- tags$dialog(
    id = id,
    class = c("sheet", class),
    `data-side` = side,
    `aria-labelledby` = if (!is.null(title)) title_id,
    `aria-describedby` = if (!is.null(description)) desc_id,
    div(
      if (!is.null(title)) {
        tags$header(
          tags$h2(id = title_id, title),
          if (!is.null(description)) p(id = desc_id, description)
        )
      },
      tags$section(class = "scrollbar", ...),
      if (!is.null(actions)) tags$footer(actions),
      # The stylesheet places the close button in the corner only when it is
      # the last child.
      if (close) {
        tags$button(
          type = "button",
          `aria-label` = "Close",
          onclick = "this.closest('dialog').close()",
          bc_icon("x")
        )
      }
    )
  )

  if (is.null(trigger)) {
    return(bc_tag(htmltools::attachDependencies(
      dialog,
      bc_script_dep("drawer")
    )))
  }

  bc_tag(htmltools::attachDependencies(
    tagList(
      tags$button(
        type = "button",
        class = "btn",
        `data-variant` = "outline",
        onclick = paste0("document.getElementById('", id, "').showModal()"),
        trigger
      ),
      dialog
    ),
    bc_script_dep("drawer")
  ))
}
