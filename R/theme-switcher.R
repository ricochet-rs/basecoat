# The theme switcher is an icon button that calls the runtime's theme API. The
# two Phosphor SVGs are in `dark:` styled spans: the sun shows only in dark
# mode and the moon only in light mode. The swap relies on Tailwind utilities
# that Basecoat does not ship, so the button attaches them as a head dependency
# and stands no Tailwind build in the way of a page that uses it.

#' Theme Switcher
#'
#' Create a button that switches the page between light and dark mode.
#'
#' @param ... extra tag attributes.
#' @param id a character scalar, default `NULL`. The switcher's ID. With
#'   [bc_shiny_deps()], `input$id` is `"light"` or `"dark"`.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_theme_switcher()
bc_theme_switcher <- function(..., id = NULL) {
  check_string(id, allow_null = TRUE, allow_empty = FALSE)

  # A centred tooltip at the right edge hangs off the page, widening it even while hidden.
  dots <- list2(...)
  align <- dots[["data-align"]] %||% "end"
  dots[["data-align"]] <- NULL

  button <- tags$button(
    type = "button",
    id = id,
    `data-slot` = "theme-switcher",
    `aria-label` = "Toggle dark mode",
    `data-tooltip` = "Toggle dark mode",
    `data-side` = "bottom",
    `data-align` = align,
    onclick = "window.basecoat.theme.toggle()",
    class = "btn size-8",
    `data-variant` = "outline",
    `data-size` = "icon",
    !!!dots,
    span(class = "hidden dark:block", bc_icon("sun")),
    span(class = "block dark:hidden", bc_icon("moon"))
  )

  bc_tag(htmltools::attachDependencies(
    button,
    c(bc_script_dep(), list(bc_theme_switcher_shim()))
  ))
}

# The utilities and initial-mode script behind the button, as a dependency so
# several switchers on one page render them once.
bc_theme_switcher_shim <- function() {
  htmltools::htmlDependency(
    name = "basecoat-theme-switcher",
    version = bc_version,
    src = c(file = "basecoat"),
    package = "basecoat",
    # Nothing but the head is served, so no file is copied out of the package.
    all_files = FALSE,
    head = HTML(c(
      "<style>",
      ".size-8 { width: 2rem; height: 2rem; }",
      ".block { display: block; }",
      ".hidden { display: none; }",
      ".dark .dark\\:block { display: block; }",
      ".dark .dark\\:hidden { display: none; }",
      "</style>",
      "<script>",
      "(function () {",
      "  try {",
      '    var stored = localStorage.getItem("themeMode");',
      '    if (stored ? stored === "dark" : matchMedia("(prefers-color-scheme: dark)").matches) {',
      '      document.documentElement.classList.add("dark");',
      "    }",
      "  } catch (_) {}",
      "})();",
      "</script>"
    ))
  )
}
