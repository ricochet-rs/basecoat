#' Radio Group
#'
#' Create a set of radio buttons where the user selects one.
#'
#' @param ... radio buttons from [bc_radio()].
#' @param name a character scalar. The form field name for the group.
#' @param label a character scalar, default `name`. Accessible name for the
#'   group.
#' @param id a character scalar, default `name`. The group ID. With
#'   [bc_shiny_deps()], the selected value is `input$id`.
#' @param disabled a logical scalar, default `FALSE`. Whether the group is
#'   disabled.
#' @param invalid a logical scalar, default `FALSE`. Whether to show the
#'   invalid state.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_radio_group(
#'   name = "density",
#'   bc_radio("default", "Default"),
#'   bc_radio("comfortable", "Comfortable"),
#'   bc_radio("compact", "Compact")
#' )
#'
#' bc_radio_group(
#'   name = "plan",
#'   bc_radio("monthly", "Monthly", checked = TRUE),
#'   bc_radio("yearly", "Yearly"),
#'   bc_radio("lifetime", "Lifetime")
#' )
bc_radio_group <- function(
  ...,
  name,
  label = name,
  id = name,
  disabled = FALSE,
  invalid = FALSE
) {
  check_string(name, allow_empty = FALSE)
  check_string(label, allow_empty = FALSE)
  check_string(id, allow_empty = FALSE)
  check_bool(disabled)
  check_bool(invalid)

  bc_tag(div(
    id = id,
    role = "radiogroup",
    `aria-label` = label,
    `data-slot` = "radio-group",
    class = "w-fit",
    `data-disabled` = if (disabled) NA,
    `data-invalid` = if (invalid) NA,
    radio_group_scope(list(...), name, id, radio_group_ids(list(...)))
  ))
}

radio_group_ids <- function(tag) {
  if (inherits(tag, "shiny.tag")) {
    c(tag$attribs[["id"]], unlist(lapply(tag$children, radio_group_ids)))
  } else if (is.list(tag)) {
    unlist(lapply(tag, radio_group_ids))
  }
}

radio_group_scope <- function(tag, name, prefix, ids) {
  if (inherits(tag, "shiny.tag")) {
    if (identical(tag$name, "input") && identical(tag$attribs$type, "radio")) {
      tag$attribs$name <- name
    }
    for (attr in c("id", "for", "aria-describedby")) {
      value <- tag$attribs[[attr]]
      if (!is.null(value)) {
        refs <- strsplit(value, " ", fixed = TRUE)[[1]]
        scoped <- refs %in% ids
        refs[scoped] <- paste0(prefix, "-", refs[scoped])
        tag$attribs[[attr]] <- paste(refs, collapse = " ")
      }
    }
    tag$children <- lapply(
      tag$children,
      radio_group_scope,
      name = name,
      prefix = prefix,
      ids = ids
    )
  } else if (is.list(tag)) {
    tag <- lapply(
      tag,
      radio_group_scope,
      name = name,
      prefix = prefix,
      ids = ids
    )
  }
  tag
}

#' Radio Button
#'
#' Create a radio button with a label.
#'
#' @param id a character scalar. The input ID, also used as the radio's value.
#' @param label a character scalar or `htmltools::tag`. The label.
#' @param ... extra tag attributes for the radio.
#' @param checked a logical scalar, default `FALSE`. Whether the radio starts
#'   selected.
#' @param disabled a logical scalar, default `FALSE`. Whether the radio is
#'   disabled.
#' @param invalid a logical scalar, default `FALSE`. Whether to show the
#'   invalid state.
#' @param description a character scalar or `htmltools::tag`, default `NULL`. Helper text
#'   shown under the label.
#' @param name a character scalar, default `id`. The input name.
#' @return An htmltools tag.
#' @export
#' @examples
#' bc_radio("default", "Default")
#'
#' bc_radio("comfortable", "Comfortable", checked = TRUE, disabled = TRUE)
bc_radio <- function(
  id,
  label,
  ...,
  checked = FALSE,
  disabled = FALSE,
  invalid = FALSE,
  description = NULL,
  name = id
) {
  check_string(id, allow_empty = FALSE)
  check_bool(checked)
  check_bool(disabled)
  check_bool(invalid)
  check_string(name, allow_empty = FALSE)

  described_by <- if (!is.null(description)) paste0(id, "-description")

  input <- tags$input(
    type = "radio",
    id = id,
    name = name,
    value = id,
    class = "input",
    checked = if (checked) NA,
    disabled = if (disabled) NA,
    `aria-invalid` = if (invalid) "true",
    `aria-describedby` = described_by,
    ...
  )

  label_tag <- tags$label(`for` = id, label)

  body <- if (is.null(description)) {
    label_tag
  } else {
    tags$section(label_tag, tags$p(id = described_by, description))
  }

  bc_field(
    orientation = "horizontal",
    disabled = disabled,
    invalid = invalid,
    input,
    body
  )
}
