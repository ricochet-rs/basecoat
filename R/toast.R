#' Toast
#'
#' Create a short notification shown in a [bc_toaster()].
#'
#' @param title a character scalar. The toast's title.
#' @param ... for `bc_toast()`, content shown under the title, before the
#'   description. For `bc_toaster()`, toasts from `bc_toast()`. For
#'   `bc_toast_trigger()`, extra tag attributes.
#' @param description a character scalar, default `NULL`. Text under the
#'   title.
#' @param category a character scalar, default `"info"`. One of `"info"`,
#'   `"success"`, `"warning"`, or `"error"`. Sets the color and the icon.
#' @param duration a scalar integer, default `NULL`. Milliseconds before the toast
#'   closes, or `-1` to keep it open. When `NULL`, the toast closes after
#'   `3000`, or `5000` for `"error"` toasts.
#' @param action a named list, default `NULL`. The main button, with `label` and
#'   either `href` or `onclick`.
#' @param cancel a named list, default `NULL`. A second button, with `label` and an
#'   optional `onclick`.
#' @param icon an `htmltools::tag`, default `NULL`. An icon before the text, replacing the
#'   category's icon.
#' @return An htmltools tag.
#' @details
#' Append to a [bc_toaster()].
#' @export
#' @examples
#' bc_toast(
#'   "Saved",
#'   description = "Your changes are in place.",
#'   category = "success",
#'   cancel = list(label = "Dismiss")
#' )
#'
#' bc_toaster(
#'   bc_toast("Upload failed", category = "error"),
#'   align = "start"
#' )
bc_toast <- function(
  title,
  ...,
  description = NULL,
  category = "info",
  duration = NULL,
  action = NULL,
  cancel = NULL,
  icon = NULL
) {
  check_string(title, allow_empty = FALSE)
  check_string(description, allow_null = TRUE, allow_empty = TRUE)
  category <- arg_match(category, c("info", "success", "warning", "error"))
  check_number_whole(duration, min = -1, allow_null = TRUE)

  if (is.null(duration)) {
    duration <- if (category == "error") 5000 else 3000
  }

  footer <- if (!is.null(action) || !is.null(cancel)) {
    tags$footer(
      if (!is.null(cancel)) toast_action(cancel),
      if (!is.null(action)) toast_action(action)
    )
  }

  bc_tag(div(
    class = "toast",
    role = "status",
    `aria-atomic` = "true",
    `aria-hidden` = "false",
    `data-category` = category,
    `data-duration` = duration,
    div(
      class = "toast-content",
      icon %||% toast_icon(category),
      tags$section(
        tags$h2(title),
        ...,
        if (!is.null(description)) p(description)
      ),
      footer
    )
  ))
}

#' @rdname bc_toast
#' @param id a character scalar, default `"toaster"`. The toaster's ID.
#' @param align a character scalar, default `"end"`. Where toasts stack. One of
#'   `"start"`, `"center"`, or `"end"`.
#' @return An htmltools tag.
#' @details
#' Use one toaster per page, at the end of the page content.
#' @export
bc_toaster <- function(..., id = "toaster", align = "end") {
  align <- arg_match(align, c("start", "center", "end"))
  check_string(id, allow_empty = FALSE)

  bc_tag(htmltools::attachDependencies(
    div(
      id = id,
      class = "toaster",
      `data-align` = align,
      ...
    ),
    bc_script_dep("toast")
  ))
}

#' @rdname bc_toast
#' @param label a character scalar. The button's label.
#' @param get a character scalar. A URL that returns a [bc_toast()].
#' @param toaster a character scalar, default `"#toaster"`. CSS selector of the
#'   [bc_toaster()] to add the toast to.
#' @param variant a character scalar, default `"outline"`. The button variant,
#'   as in [bc_button()].
#' @param size a character scalar, default `"default"`. The button size, as in
#'   [bc_button()].
#' @return An htmltools tag.
#' @details
#' A click fetches `get` with htmx and adds the toast to `toaster`. The page
#' needs htmx loaded.
#' @export
#' @examples
#' bc_toast_trigger(
#'   "Toast from backend (with HTMX)",
#'   get = "/fragments/toast/success"
#' )
bc_toast_trigger <- function(
  label,
  ...,
  get,
  toaster = "#toaster",
  variant = "outline",
  size = "default"
) {
  check_string(label, allow_empty = FALSE)
  check_string(get, allow_empty = FALSE)
  check_string(toaster, allow_empty = FALSE)
  variant <- arg_match(variant, bc_button_variants)
  size <- arg_match(size, bc_button_sizes)

  bc_tag(tags$button(
    type = "button",
    class = "btn",
    `data-variant` = if (variant != "primary") variant,
    `data-size` = if (size != "default") size,
    `hx-get` = get,
    `hx-trigger` = "click",
    `hx-select` = "unset",
    `hx-target` = toaster,
    `hx-swap` = "beforeend",
    label,
    ...
  ))
}

toast_action <- function(action) {
  if (is.null(action$label)) {
    cli::cli_abort(
      "Toast actions need a {.arg label}.",
      call = rlang::caller_env()
    )
  }

  tag <- if (!is.null(action$href)) tags$a else tags$button

  tag(
    type = if (is.null(action$href)) "button",
    class = "btn",
    `data-toast-action` = NA,
    href = action$href,
    onclick = action$onclick,
    action$label
  )
}

toast_icon <- function(category) {
  paths <- c(
    info = '<circle cx="12" cy="12" r="10" /><path d="M12 16v-4" /><path d="M12 8h.01" />',
    success = '<circle cx="12" cy="12" r="10" /><path d="m9 12 2 2 4-4" />',
    warning = '<path d="m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 20h16a2 2 0 0 0 1.73-2" /><path d="M12 9v4" /><path d="M12 17h.01" />',
    error = '<circle cx="12" cy="12" r="10" /><path d="m15 9-6 6" /><path d="m9 9 6 6" />'
  )

  HTML(paste0(
    '<svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" ',
    'viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" ',
    'stroke-linecap="round" stroke-linejoin="round">',
    paths[[category]],
    "</svg>"
  ))
}

#' Show a Toast from Shiny
#'
#' Show a toast from the server of a Shiny app.
#' The page needs a [bc_toaster()] for the toast to appear in.
#'
#' @param toast a [bc_toast()].
#' @param toaster a character scalar, default `"toaster"`. The ID of the
#'   [bc_toaster()].
#' @param session the Shiny session, default
#'   `shiny::getDefaultReactiveDomain()`, which is the current session.
#' @return `NULL`, invisibly.
#' @export
#' @examples
#' if (interactive()) {
#'   library(shiny)
#'
#'   ui <- bc_page_sidebar(
#'     bc_shiny_deps(),
#'     sidebar = bc_sidebar(id = "sidebar"),
#'     bc_button("Save", id = "save"),
#'     bc_toaster()
#'   )
#'
#'   server <- function(input, output, session) {
#'     observeEvent(input$save, {
#'       bc_show_toast(bc_toast("Saved", category = "success"))
#'     })
#'   }
#'
#'   shinyApp(ui, server)
#' }
bc_show_toast <- function(
  toast,
  toaster = "toaster",
  session = shiny::getDefaultReactiveDomain()
) {
  check_string(toaster, allow_empty = FALSE)
  if (is.null(session)) {
    cli::cli_abort("Call this from inside a Shiny {.arg session}.")
  }

  shiny::insertUI(
    paste0("#", toaster),
    where = "beforeEnd",
    ui = toast,
    immediate = TRUE,
    session = session
  )
  invisible(NULL)
}
