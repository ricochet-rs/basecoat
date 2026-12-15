#' Carousel
#'
#' Create a row of slides that scrolls one slide at a time.
#'
#' @param ... slides. Each one becomes its own slide.
#' @param label a character scalar. The carousel's accessible name.
#' @param orientation a character scalar, default `"horizontal"`. Either
#'   `"horizontal"` or `"vertical"`.
#' @param buttons a logical scalar, default `TRUE`. Show previous and next
#'   buttons.
#' @param class a character vector, default `NULL`. Extra CSS classes.
#' @return An htmltools tag.
#' @details
#' Scrolling, swiping, and snapping to each slide work without JavaScript.
#' The buttons appear once the script has loaded.
#'
#' The buttons are placed outside the slides, so give the carousel room on
#' each side, for example with `class = "mx-12"`.
#' @export
#' @examples
#' bc_carousel(
#'   bc_card(bc_card_body("First")),
#'   bc_card(bc_card_body("Second")),
#'   bc_card(bc_card_body("Third")),
#'   label = "Featured items",
#'   class = "mx-12 max-w-xs"
#' )
bc_carousel <- function(
  ...,
  label,
  orientation = "horizontal",
  buttons = TRUE,
  class = NULL
) {
  check_string(label, allow_empty = FALSE)
  orientation <- arg_match(orientation, c("horizontal", "vertical"))
  check_bool(buttons)
  check_character(class, allow_null = TRUE, allow_empty = TRUE)

  vertical <- orientation == "vertical"

  # Previous and Next are found by their order, so they are written in it.
  carousel_button <- function(label, icon, position) {
    tags$button(
      type = "button",
      class = c(
        "btn absolute my-auto",
        if (vertical) "inset-x-0 mx-auto rotate-90" else "inset-y-0",
        position
      ),
      `data-variant` = "outline",
      `data-size` = "icon-sm",
      `aria-label` = label,
      hidden = NA,
      bc_icon(icon, class = "rtl:rotate-180")
    )
  }

  bc_tag(htmltools::attachDependencies(
    div(
      class = c("carousel", class),
      role = "region",
      `aria-roledescription` = "carousel",
      `aria-label` = label,
      `data-orientation` = if (vertical) "vertical",
      tags$ul(
        role = "list",
        class = "scrollbar gap-4",
        tabindex = "0",
        `aria-label` = "Slides",
        lapply(list2(...), tags$li)
      ),
      if (buttons) {
        tagList(
          carousel_button(
            "Previous slide",
            "caret-left",
            if (vertical) "-top-12" else "-start-12"
          ),
          carousel_button(
            "Next slide",
            "caret-right",
            if (vertical) "-bottom-12" else "-end-12"
          )
        )
      }
    ),
    bc_script_dep("carousel")
  ))
}
