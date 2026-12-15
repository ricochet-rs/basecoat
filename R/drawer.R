#' Drawer
#'
#' Create a modal panel that slides in from the edge of the screen.
#'
#' @param ... drawer content.
#' @param id a character scalar, default `NULL`. The drawer's ID. When `NULL`,
#'   a random ID is used. With [bc_shiny_deps()], `input$id` is `TRUE` while
#'   the drawer is open when `bc_drawer()` is given an `id`.
#' @param side a character scalar, default `"bottom"`. The edge the drawer
#'   slides from. One of `"bottom"`, `"top"`, `"right"`, or `"left"`.
#' @param trigger a character scalar, default `"Open Drawer"`. Label for a
#'   button that opens the drawer. Use `NULL` for no button.
#' @param title a character scalar, default `NULL`. A title shown above the
#'   content.
#' @param description a character scalar, default `NULL`. Text under the
#'   title, shown only with a `title`.
#' @param actions an `htmltools::tag` or `htmltools::tagList`, default `NULL`. Buttons pinned below the
#'   content.
#' @param class a character scalar, default `NULL`. Extra CSS classes.
#' @return A tag list of the button and the drawer. With `trigger = NULL`, an
#'   htmltools tag.
#' @export
#' @examples
#' bc_drawer(
#'   bc_switch(
#'     "cookies-essential",
#'     "Essential",
#'     checked = TRUE,
#'     disabled = TRUE,
#'     description = "Needed for the site to work. Always on."
#'   ),
#'   bc_switch(
#'     "cookies-analytics",
#'     "Analytics",
#'     description = "Counts visits so we know which pages earn their keep."
#'   ),
#'   bc_switch(
#'     "cookies-marketing",
#'     "Marketing",
#'     description = "Lets advertisers follow you between sites."
#'   ),
#'   title = "Cookies",
#'   description = "Choose what this site may store on your device.",
#'   trigger = "Cookie settings",
#'   actions = htmltools::tagList(
#'     bc_dialog_close("Reject non-essential", variant = "outline"),
#'     bc_dialog_close("Accept all")
#'   )
#' )
bc_drawer <- function(
  ...,
  id = NULL,
  side = "bottom",
  trigger = "Open Drawer",
  title = NULL,
  description = NULL,
  actions = NULL,
  class = NULL
) {
  side <- arg_match(side, c("bottom", "top", "right", "left"))
  check_string(trigger, allow_null = TRUE, allow_empty = FALSE)
  check_string(title, allow_null = TRUE, allow_empty = FALSE)
  check_string(description, allow_null = TRUE, allow_empty = TRUE)
  check_string(class, allow_null = TRUE, allow_empty = TRUE)

  input <- !is.null(id)
  if (is.null(id)) {
    id <- paste0(
      "drawer-",
      paste0(sample(1:9, 8, replace = TRUE), collapse = "")
    )
  }

  title_id <- paste0(id, "-title")
  desc_id <- paste0(id, "-description")

  header <- if (!is.null(title)) {
    tags$header(
      class = "mx-auto w-full max-w-sm",
      tags$h2(id = title_id, title),
      if (!is.null(description)) p(id = desc_id, description)
    )
  }

  footer <- if (!is.null(actions)) {
    tags$footer(class = "mx-auto w-full max-w-sm", actions)
  }

  dialog <- tags$dialog(
    id = id,
    class = paste0("drawer", if (!is.null(class)) paste0(" ", class)),
    `data-input` = if (input) NA,
    `data-side` = if (side != "bottom") side,
    `aria-labelledby` = if (!is.null(title)) title_id,
    `aria-describedby` = if (!is.null(description)) desc_id,
    tags$article(
      header,
      # The drawer runs the full width of the viewport, so the content centres
      # itself on the same measure the header and footer already use.
      tags$section(class = "px-4", div(class = "mx-auto w-full max-w-sm", ...)),
      footer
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
