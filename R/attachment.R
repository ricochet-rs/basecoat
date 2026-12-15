bc_attachment_states <- c("done", "idle", "uploading", "processing", "error")

#' Attachment
#'
#' Show a file with its name, details, a preview, and actions.
#'
#' @param name a character scalar. The file name.
#' @param ... details shown under the name, such as the file type and size.
#' @param icon an `htmltools::tag`, default `NULL`. An icon for the file. When `NULL`, a file
#'   icon is used.
#' @param image a character scalar, default `NULL`. URL of an image preview,
#'   shown in place of the icon.
#' @param href a character scalar, default `NULL`. Where the attachment links
#'   to when it is clicked.
#' @param actions an `htmltools::tag` or `htmltools::tagList`, default `NULL`. Buttons, such as remove or
#'   cancel, shown at the end. Use ghost icon buttons from [bc_button()].
#' @param state a character scalar, default `"done"`. One of
#'   `r toString(bc_attachment_states)`. Uploading and processing animate the
#'   file name.
#' @param size a character scalar, default `"default"`. One of `"default"`,
#'   `"sm"`, or `"xs"`.
#' @param orientation a character scalar, default `"horizontal"`. Use
#'   `"vertical"` to show an image preview above the name.
#' @return An htmltools tag.
#' @details
#' Your app handles the upload itself. Update `state` as it progresses, and
#' describe the progress in `...`, as in `"Uploading, 64%"`.
#' @export
#' @examples
#' bc_attachment("report.pdf", "PDF, 2.4 MB")
#'
#' bc_attachment("sales.csv", "Uploading, 64%", state = "uploading")
#'
#' bc_attachment_group(
#'   bc_attachment("report.pdf", "PDF, 2.4 MB"),
#'   bc_attachment("notes.txt", "Text, 3 KB", size = "sm")
#' )
bc_attachment <- function(
  name,
  ...,
  icon = NULL,
  image = NULL,
  href = NULL,
  actions = NULL,
  state = "done",
  size = "default",
  orientation = "horizontal"
) {
  check_string(name, allow_empty = FALSE)
  check_string(image, allow_null = TRUE, allow_empty = FALSE)
  check_string(href, allow_null = TRUE, allow_empty = FALSE)
  state <- arg_match(state, bc_attachment_states)
  size <- arg_match(size, c("default", "sm", "xs"))
  orientation <- arg_match(orientation, c("horizontal", "vertical"))

  figure <- if (!is.null(image)) {
    tags$figure(tags$img(src = image, alt = "", loading = "lazy"))
  } else {
    tags$figure(`aria-hidden` = "true", bc_icon_or(icon, "file"))
  }

  details <- lapply(list(...), function(x) if (is.character(x)) p(x) else x)

  bc_tag(div(
    class = "attachment",
    `data-state` = if (state != "done") state,
    `data-size` = if (size != "default") size,
    `data-orientation` = if (orientation == "vertical") "vertical",
    figure,
    tags$section(p(dir = "auto", name), details),
    # The link spans the whole card, so it comes before the actions to keep
    # them clickable.
    if (!is.null(href)) {
      tags$a(href = href, `aria-label` = paste("Open", name))
    },
    if (!is.null(actions)) div(actions)
  ))
}

#' @rdname bc_attachment
#' @param label a character scalar, default `"Attachments"`. The group's
#'   accessible name.
#' @export
bc_attachment_group <- function(..., label = "Attachments") {
  check_string(label, allow_empty = FALSE)

  items <- lapply(list(...), function(item) {
    if (inherits(item, "shiny.tag")) {
      item$name <- "li"
    }
    item
  })

  bc_tag(tags$ul(
    class = "attachment-group w-full",
    tabindex = "0",
    role = "list",
    `aria-label` = label,
    items
  ))
}
