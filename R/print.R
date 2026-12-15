# Components have a class of their own so that printing one at the console can
# show it rendered. The dependency is attached at print time rather than built
# into the tag, so composing components never accumulates copies of it and never
# fights a style the caller asked for.

bc_tag <- function(x) {
  if (inherits(x, "bc_tag")) {
    return(x)
  }

  class(x) <- c("bc_tag", class(x))
  x
}

#' Print a Component
#'
#' Show a component in the viewer with the Basecoat stylesheet and scripts.
#' Outside an interactive session, print its HTML instead.
#'
#' @param x a component.
#' @param browse a logical scalar, default `interactive()`. Show the rendered
#'   component rather than its HTML.
#' @param ... ignored.
#' @return `x`, invisibly.
#' @export
#' @examples
#' print(bc_badge("stable"), browse = FALSE)
print.bc_tag <- function(x, browse = interactive(), ...) {
  if (!browse) {
    cat(format(x), "\n", sep = "")
    return(invisible(x))
  }

  htmltools::html_print(
    htmltools::browsable(htmltools::attachDependencies(x, bc_deps())),
    background = "var(--background)"
  )

  invisible(x)
}

#' @exportS3Method knitr::knit_print
#' @noRd
knit_print.bc_tag <- function(x, ...) {
  x <- htmltools::attachDependencies(x, bc_deps(), append = TRUE)
  class(x) <- setdiff(class(x), "bc_tag")
  knitr::knit_print(x, ...)
}
