#' Trace
#'
#' Show the steps of a task in order, such as the commands an agent ran, with
#' optional timing and expandable output.
#'
#' @param ... for `bc_trace()`, steps from `bc_trace_step()`. For
#'   `bc_trace_step()`, output shown when the step is expanded.
#' @param label a character scalar, default `"Activity"`. The trace's
#'   accessible name.
#' @param class a character vector, default `NULL`. Extra CSS classes.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_trace(
#'   bc_trace_step("Ran pnpm install", meta = "4s"),
#'   bc_trace_step(
#'     "Ran node --version",
#'     bc_code_block("v24.18.0", copy = FALSE),
#'     meta = "1s"
#'   ),
#'   bc_trace_step("Read README.md", href = "https://github.com/ricochet-rs/basecoat"),
#'   bc_trace_step("Running pnpm build", shimmer = TRUE)
#' )
bc_trace <- function(..., label = "Activity", class = NULL) {
  check_string(label, allow_empty = FALSE)
  check_character(class, allow_null = TRUE, allow_empty = TRUE)

  bc_tag(tags$ol(
    role = "list",
    `aria-label` = label,
    class = c("trace", class),
    lapply(list(...), tags$li)
  ))
}

#' @rdname bc_trace
#' @param title a character scalar. What happened in the step.
#' @param meta a character scalar, default `NULL`. A short detail shown beside
#'   the title, such as a duration.
#' @param icon an `htmltools::tag`, default `NULL`. An icon shown before the title.
#' @param href a character scalar, default `NULL`. Where the step links to.
#' @param open a logical scalar, default `FALSE`. Show the output from the
#'   start.
#' @param shimmer a logical scalar, default `FALSE`. Animate the title to show
#'   the step is still running.
#' @param class a character vector, default `NULL`. Extra CSS classes for the
#'   step's line, such as `"text-destructive"` for a step that failed.
#' @export
bc_trace_step <- function(
  title,
  ...,
  meta = NULL,
  icon = NULL,
  href = NULL,
  open = FALSE,
  shimmer = FALSE,
  class = NULL
) {
  check_character(class, allow_null = TRUE, allow_empty = TRUE)
  line_class <- c("trace-line", class)
  check_string(title, allow_empty = FALSE)
  check_string(meta, allow_null = TRUE, allow_empty = FALSE)
  check_string(href, allow_null = TRUE, allow_empty = FALSE)
  check_bool(open)
  check_bool(shimmer)

  line <- list(
    icon,
    span(class = if (shimmer) "shimmer", title),
    if (!is.null(meta)) tags$small(meta)
  )

  output <- list(...)

  if (length(output)) {
    if (!is.null(href)) {
      cli::cli_abort("A step can have {.arg href} or output, not both.")
    }
    return(bc_tag(tags$details(
      open = if (open) NA,
      tags$summary(class = line_class, line),
      div(output)
    )))
  }

  if (!is.null(href)) {
    return(bc_tag(tags$a(class = line_class, href = href, line)))
  }

  bc_tag(p(class = line_class, line))
}
