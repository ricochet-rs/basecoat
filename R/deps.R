# The asset binding. Basecoat ships one stylesheet per style pack and one
# script per interactive component, so choosing a style and a set of components
# is the whole of the configuration.

# The version of basecoat-css these bindings are written against, and the
# version vendored in inst/basecoat. The markup a component function emits is
# only promised to match this release. Bumping it means bumping package.json
# and running the `vendor` recipe in the justfile.
bc_version <- "1.4.6"

#' Style Packs
#'
#' The bundled style packs.
#'
#' @format A character vector of `r length(bc_styles)` names.
#' @export
#' @examples
#' bc_styles
#'
#' lapply(bc_styles, function(style) bc_deps(style, js = FALSE))
bc_styles <- c(
  "vega",
  "nova",
  "maia",
  "lyra",
  "mira",
  "luma",
  "sera",
  "rhea"
)

# What `style` accepts. `base` is the styleless layer: tokens and component
# structure, with the visual decisions left to whoever brings a theme.
bc_style_choices <- c("base", bc_styles)

# The components that need JavaScript. Every other component is CSS only, so
# asking for none of these is a page with no script at all.
bc_scripts <- c(
  "accordion",
  "carousel",
  "code-block",
  "combobox",
  "command",
  "context-menu",
  "date-picker",
  "drawer",
  "dropdown-menu",
  "input-otp",
  "menubar",
  "navigation-menu",
  "popover",
  "range",
  "resizable",
  "select",
  "sidebar",
  "tabs",
  "toast"
)

#' Basecoat Assets
#'
#' Load the Basecoat stylesheet and scripts into a page. Files come from this
#' package by default, or from jsDelivr.
#'
#' @param style String or `NULL`. A style pack, one of `r toString(bc_styles)`,
#'   or `"base"` for no visual style. `NULL` uses `"vega"`.
#' @param js Bool or character vector. Scripts to load. Defaults to `FALSE`,
#'   since components attach their own scripts. `TRUE` loads all of them
#'   except `"date-picker"`, or name the ones to load.
#' @param theme String or `NULL`. Path to a CSS file of your own, loaded after
#'   the style pack so its tokens win. See [bc_theme()].
#' @param source String. `"local"` (default) serves the bundled files. `"cdn"`
#'   serves the upstream files from jsDelivr, where several components render
#'   wrong. A URL prefix such as `"/basecoat/"` or `"./basecoat/"` points at a
#'   copy of the bundled files you serve yourself.
#' @param viewport Bool. Add the mobile viewport setting to the page. Defaults
#'   to `TRUE`.
#' @param version String. The `basecoat-css` release to serve. Only
#'   `r bc_version` is bundled, so any other release needs `source = "cdn"`.
#' @return An [htmltools::htmlDependency()], or a list of two when `theme` is
#'   given.
#' @details
#' Call once per page. Components attach their own scripts, so you need `js`
#' only for hand-written HTML.
#'
#' Load any other Tailwind build before this one, never after.
#'
#' @section Serving the files yourself:
#' Serve `system.file("basecoat", package = "basecoat")` under a path, then
#' name that path as `source`.
#'
#' ```r
#' plumber2::api_statics(api, at = "/basecoat/", path = system.file("basecoat", package = "basecoat"))
#' htmltools::renderDependencies(list(bc_deps(source = "/basecoat/")), "href")
#' ```
#' @export
#' @examples
#' bc_deps()
#'
#' bc_deps(style = "maia", js = c("select", "toast"))
#'
#' bc_deps(source = "cdn")
#'
#' bc_deps(style = "lyra", source = "/basecoat/")
#'
#' css <- tempfile(fileext = ".css")
#' writeLines(":root { --primary: oklch(0.54 0.16 320); }", css)
#'
#' htmltools::attachDependencies(bc_button("Save"), bc_deps(theme = css))
bc_deps <- function(
  style = NULL,
  js = FALSE,
  theme = NULL,
  source = c("local", "cdn"),
  viewport = TRUE,
  version = bc_version
) {
  style <- style %||% "vega"
  style <- arg_match(style, bc_style_choices)
  if (length(source) > 1) {
    source <- source[[1]]
  }
  check_string(source, allow_empty = FALSE)
  check_bool(viewport)
  check_string(version, allow_empty = FALSE)

  mount <- !source %in% c("local", "cdn")

  if (mount && !grepl("^(\\.{1,2}/|/|https?://)", source)) {
    cli::cli_abort(c(
      "{.arg source} must be {.val local}, {.val cdn}, or a URL prefix.",
      i = "A prefix starts with {.val /}, {.val ./}, or {.val http}, as in {.val /basecoat/}."
    ))
  }

  if (!mount && source == "local" && !identical(version, bc_version)) {
    cli::cli_abort(c(
      "Only {.val {bc_version}} of {.pkg basecoat-css} is bundled.",
      i = "Use {.code source = \"cdn\"} to serve {.val {version}}."
    ))
  }

  # The bundled stylesheets are this package's own Tailwind build, so they include
  # the utilities the component functions write and the CDN files do not.
  src <- if (mount) {
    c(href = sub("/+$", "", source))
  } else {
    switch(
      source,
      local = c(file = "basecoat"),
      cdn = c(
        href = paste0(
          "https://cdn.jsdelivr.net/npm/basecoat-css@",
          version,
          "/dist"
        )
      )
    )
  }

  stylesheet <- if (!mount && source == "cdn") {
    paste0("basecoat-", style, ".cdn.min.css")
  } else {
    paste0("basecoat-", style, ".min.css")
  }

  files <- bc_script_files(js)

  # jsDelivr serves Flatpickr from its own package, not from basecoat-css, so
  # on the CDN it is a dependency of its own that comes first.
  flatpickr <- NULL
  if (!mount && source == "cdn" && "flatpickr.min.js" %in% files) {
    files <- setdiff(files, "flatpickr.min.js")
    flatpickr <- htmltools::htmlDependency(
      name = "flatpickr",
      version = bc_flatpickr_version,
      src = c(
        href = paste0(
          "https://cdn.jsdelivr.net/npm/flatpickr@",
          bc_flatpickr_version,
          "/dist"
        )
      ),
      script = list(src = "flatpickr.min.js", defer = NA)
    )
  }

  scripts <- lapply(files, function(file) {
    list(src = paste0("js/", file), defer = NA)
  })

  dep <- htmltools::htmlDependency(
    name = "basecoat",
    version = version,
    src = src,
    package = if (!mount && source == "local") "basecoat",
    stylesheet = stylesheet,
    script = if (length(scripts)) scripts,
    head = if (viewport) {
      '<meta name="viewport" content="width=device-width, initial-scale=1">'
    },
    all_files = FALSE
  )

  if (!is.null(flatpickr)) {
    dep <- list(flatpickr, dep)
  }

  if (is.null(theme)) {
    return(dep)
  }

  if (inherits(dep, "html_dependency")) {
    dep <- list(dep)
  }

  # The theme comes last, which is what lets its tokens win.
  c(dep, list(bc_theme(theme)))
}

#' Custom Theme Stylesheet
#'
#' Load a CSS file of your own as an [htmltools::htmlDependency()]. Prefer the
#' `theme` argument of [bc_deps()], which loads it after the style pack for
#' you.
#'
#' @param path String. Path to a `.css` file defining Basecoat's tokens.
#' @return An [htmltools::htmlDependency()].
#' @details
#' Place it after [bc_deps()] on the page. The file needs only the tokens it
#' changes, in `:root` and `.dark`.
#'
#' A tweakcn export works as is. Load any web fonts it names yourself.
#' @seealso [bc_theme_builder()]
#' @export
#' @examples
#' css <- tempfile(fileext = ".css")
#' writeLines(":root { --primary: oklch(0.54 0.16 320); }", css)
#'
#' bc_theme(css)
bc_theme <- function(path) {
  check_string(path, allow_empty = FALSE)

  if (!file.exists(path)) {
    cli::cli_abort("No file at {.path {path}}.")
  }

  path <- normalizePath(path, "/", mustWork = TRUE)
  file <- basename(path)

  # Called outside the namespace, because htmlDependency() warns about absolute
  # paths from one. The warning is aimed at paths baked in at build time, and
  # this one is the caller's own, given at run time.
  local(htmltools::htmlDependency(
    name = paste0(
      "basecoat-theme-",
      sub("\\.css$", "", file, ignore.case = TRUE)
    ),
    version = "1.0.0",
    src = c(file = dirname(path)),
    stylesheet = file,
    # The file's own directory is the caller's, so copy no other file from
    # it into the rendered page.
    all_files = FALSE
  ))
}

# Which script files answer a `js` argument. The runtime has to come first when
# individual components are asked for, and is already inside the all-in-one.
bc_script_files <- function(js, call = caller_env()) {
  if (isFALSE(js)) {
    return(character())
  }

  if (isTRUE(js)) {
    return(c("all.min.js", bc_own_scripts))
  }

  js <- arg_match(js, bc_scripts, multiple = TRUE, error_call = call)

  # The date picker opens in a popover and drives Flatpickr, so both have to
  # load before it.
  date_picker <- if ("date-picker" %in% js) {
    js <- union(setdiff(js, "date-picker"), "popover")
    c("flatpickr.min.js", "date-picker.min.js")
  }

  c("basecoat.min.js", paste0(js, ".min.js"), date_picker, bc_own_scripts)
}

# The bundled Flatpickr release, copied from npm by the `vendor` recipe.
bc_flatpickr_version <- "4.6.13"

# This package's own, from `srcjs/`, and always last: they correct vendored
# behaviour by listening after it rather than by forking it.
bc_own_scripts <- "nested-popover.js"

# What a component with a script attaches to its own tag, so calling the R
# function is what asks for the script rather than a separate `js` argument to `bc_deps()`
# the caller has to remember. Every dependency is named after its contents, so
# htmltools de-duplicates the runtime and the nested-popover fix across
# however many components on a page need them, no matter which one loads
# first.
bc_script_dep <- function(name = NULL, popover = FALSE) {
  script_dep <- function(name, file = paste0(name, ".min.js")) {
    htmltools::htmlDependency(
      name = paste0("basecoat-", name),
      version = bc_version,
      src = c(file = "basecoat"),
      package = "basecoat",
      script = list(src = paste0("js/", file), defer = NA),
      all_files = FALSE
    )
  }

  deps <- list(script_dep("runtime", "basecoat.min.js"))

  # Several names load in the order given. The calendar and date picker
  # scripts look for Flatpickr, so it loads right before them.
  for (one in name) {
    if (one == "date-picker") {
      deps <- c(deps, list(script_dep("flatpickr", "flatpickr.min.js")))
    }
    deps <- c(deps, list(script_dep(one)))
  }

  if (popover) {
    deps <- c(deps, list(script_dep("nested-popover", "nested-popover.js")))
  }

  deps
}

#' Re-initialise Basecoat
#'
#' Create a script that sets up Basecoat components again. Components set
#' themselves up on page load and when new content is added. Use this when
#' content comes back from a cache instead.
#'
#' @param force Bool. Rebuild components that are already set up. This closes
#'   open menus and clears focus. Defaults to `FALSE`.
#' @return An htmltools tag.
#' @details
#' Use it for htmx history restores, where content comes back already set up.
#' @export
#' @examples
#' bc_init(force = TRUE)
bc_init <- function(force = FALSE) {
  check_bool(force)

  tags$script(HTML(paste0(
    "window.basecoat.initAll(",
    if (force) "{ force: true }",
    ")"
  )))
}

#' Shiny Dependencies
#'
#' Load Basecoat in a Shiny app.
#' This calls [bc_deps()] and additionally lets your Shiny app read and update
#' [bc_radio_group()], [bc_slider()], [bc_select()], [bc_combobox()],
#' [bc_date_picker()], [bc_calendar()], and [bc_accordion()].
#'
#' @param ... Arguments passed on to [bc_deps()], such as `style` and `theme`.
#' @return A list of [htmltools::htmlDependency()] objects.
#' @details
#' Use it in place of [bc_deps()] in a Shiny app.
#' @export
#' @examples
#' bc_shiny_deps()
#'
#' bc_shiny_deps(style = "lyra")
bc_shiny_deps <- function(...) {
  deps <- bc_deps(...)
  if (inherits(deps, "html_dependency")) {
    deps <- list(deps)
  }

  c(deps, list(htmltools::htmlDependency(
    name = "basecoat-shiny",
    version = bc_version,
    src = c(file = "basecoat"),
    package = "basecoat",
    script = list(src = "js/shiny.js", defer = NA),
    all_files = FALSE
  )))
}
