#' Code Block
#'
#' Display code or terminal output with an optional title and a copy button.
#'
#' @param code a character vector. The code, one element per line or a single
#'   string with line breaks.
#' @param title a character scalar or `htmltools::tag`, default `NULL`. A filename or title
#'   shown above the code.
#' @param copy a logical scalar, default `TRUE`. Show a button that copies the
#'   code.
#' @param line_numbers a logical scalar, default `FALSE`. Number each line.
#' @param wrap a logical scalar, default `FALSE`. Wrap long lines instead of
#'   scrolling.
#' @param label a character scalar, default `NULL`. The accessible name of the
#'   code. When `NULL`, `title` is used when it is a string, otherwise
#'   `"Code"`.
#' @param size a character scalar, default `"default"`. Use `"sm"` for a more
#'   compact block, such as output inside a [bc_trace_step()].
#' @param class a character vector, default `NULL`. Extra CSS classes.
#' @return An htmltools tag.
#' @details
#' Without a `title`, the copy button appears when the block is hovered or
#' focused. Copying needs the page to be served over HTTPS or from localhost.
#' @export
#' @examples
#' bc_code_block("install.packages(\"basecoat\")")
#'
#' bc_code_block(
#'   c(
#'     "library(basecoat)",
#'     "",
#'     "bc_button(\"Save\")"
#'   ),
#'   title = "R console",
#'   line_numbers = TRUE
#' )
bc_code_block <- function(
  code,
  title = NULL,
  copy = TRUE,
  line_numbers = FALSE,
  wrap = FALSE,
  label = NULL,
  size = "default",
  class = NULL
) {
  check_character(code)
  size <- arg_match(size, c("default", "sm"))
  check_bool(copy)
  check_bool(line_numbers)
  check_bool(wrap)
  check_string(label, allow_null = TRUE, allow_empty = FALSE)
  check_character(class, allow_null = TRUE, allow_empty = TRUE)

  label <- label %||% if (is.character(title)) title else "Code"

  lines <- unlist(strsplit(paste(code, collapse = "\n"), "\n", fixed = TRUE))

  # Whitespace inside a <pre> is shown, so the code is written as one string
  # rather than as tags htmltools would indent. Numbered lines are spans with a
  # real newline between each, which keeps the numbers out of copied text.
  lines <- htmltools::htmlEscape(lines)
  if (line_numbers) {
    lines <- paste0("<span>", lines, "</span>")
  }
  body <- HTML(paste0("<code>", paste(lines, collapse = "\n"), "</code>"))

  copy_button <- if (copy) {
    tags$button(
      type = "button",
      class = "btn",
      `data-variant` = "ghost",
      `data-size` = "icon-xs",
      `data-copy` = NA,
      `aria-label` = "Copy code",
      title = "Copy code",
      bc_icon("copy"),
      bc_icon("check")
    )
  }

  pre <- tags$pre(
    class = "scrollbar",
    tabindex = "0",
    `aria-label` = label,
    `data-line-numbers` = if (line_numbers) NA,
    `data-wrap` = if (wrap) NA,
    body,
    .noWS = "inside"
  )

  block <- div(
    class = c("code-block", class),
    `data-size` = if (size != "default") size,
    if (!is.null(title)) {
      tags$header(span(title), if (copy) div(copy_button))
    } else if (copy) {
      div(copy_button)
    },
    pre
  )

  if (!copy) {
    return(bc_tag(block))
  }

  bc_tag(htmltools::attachDependencies(block, bc_script_dep("code-block")))
}
