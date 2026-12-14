# The components added with basecoat-css 1.4.5, one section each.
#
# source(system.file("examples", "new-components.R", package = "basecoat"))
#
# new_components()
# new_components("rhea")

library(basecoat)
library(htmltools)

demo_section <- function(title, ...) {
  tags$section(
    class = "flex flex-col gap-4",
    tags$h2(class = "text-lg font-semibold", title),
    div(class = "flex flex-wrap items-start gap-4", ...)
  )
}

demo_content <- div(
  class = "mx-auto flex max-w-3xl flex-col gap-12 p-6",
  demo_section(
    "Menubar",
    bc_menubar(
      bc_menubar_menu(
        "File",
        bc_dropdown_item("New tab", shortcut = "Ctrl+T"),
        bc_dropdown_item("New window", shortcut = "Ctrl+N"),
        bc_dropdown_separator(),
        bc_dropdown_item("Print", shortcut = "Ctrl+P")
      ),
      bc_menubar_menu(
        "View",
        bc_dropdown_checkbox("Word wrap", checked = TRUE),
        bc_dropdown_checkbox("Show line numbers")
      ),
      label = "Editor"
    )
  ),
  demo_section(
    "Navigation menu",
    bc_navigation_menu(
      bc_navigation_menu_item(
        "Getting started",
        bc_navigation_menu_link(
          "Introduction",
          "#",
          description = "What basecoat is and when to use it."
        ),
        bc_navigation_menu_link(
          "Installation",
          "#",
          description = "Install the package and load its assets."
        ),
        class = "w-72"
      ),
      bc_navigation_menu_item("About", href = "#")
    )
  ),
  demo_section(
    "Context menu",
    bc_context_menu(
      "Right click here",
      bc_dropdown_item("Back"),
      bc_dropdown_item("Forward", disabled = TRUE),
      bc_dropdown_item("Reload"),
      bc_dropdown_separator(),
      bc_dropdown_checkbox("Show bookmarks", checked = TRUE),
      class = "flex h-36 w-72 items-center justify-center rounded-lg border border-dashed text-sm"
    )
  ),
  demo_section(
    "Hover card",
    bc_hover_card(
      tags$a(href = "#", class = "btn", `data-variant` = "link", "ricochet-rs"),
      p(class = "text-sm", "Ricochet builds tools for deploying R and Python.")
    )
  ),
  demo_section(
    "Sheet",
    bc_sheet(
      bc_input(id = "project-name", label = "Name", value = "Basecoat"),
      title = "Project details",
      description = "Review the information for this project.",
      trigger = "Project details",
      actions = bc_dialog_close("Save")
    )
  ),
  demo_section(
    "Carousel",
    bc_carousel(
      bc_card(bc_card_body("First")),
      bc_card(bc_card_body("Second")),
      bc_card(bc_card_body("Third")),
      label = "Featured items",
      class = "mx-12 w-full max-w-xs"
    )
  ),
  demo_section(
    "Resizable",
    bc_resizable(
      div(class = "p-4", "Files"),
      div(class = "p-4", "Preview"),
      label = "Files",
      size = 30,
      class = "h-48 w-full rounded-lg border"
    )
  ),
  demo_section(
    "Input OTP",
    bc_input_otp("code", "Verification code", groups = c(3, 3))
  ),
  demo_section(
    "Date picker",
    div(
      class = "w-64",
      bc_date_picker("due", label = "Due date")
    ),
    div(
      class = "w-72",
      bc_date_picker(
        "trip",
        label = "Trip",
        value = c("2026-01-20", "2026-02-09"),
        range = TRUE,
        months = 2
      )
    ),
    div(
      class = "w-64",
      bc_date_picker(
        "birthday",
        label = "Date of birth",
        format = "n/j/Y",
        dropdowns = TRUE
      )
    )
  ),
  demo_section(
    "Calendar",
    bc_calendar("meeting", value = "2026-12-14"),
    bc_calendar(
      "stay",
      value = c("2026-12-08", "2026-12-12"),
      mode = "range",
      week_numbers = TRUE
    )
  ),
  demo_section(
    "Code block",
    bc_code_block(
      c("library(basecoat)", "", "bc_button(\"Save\")"),
      title = "app.R",
      line_numbers = TRUE,
      class = "w-full"
    )
  ),
  demo_section(
    "Messages",
    bc_message_list(
      bc_message(
        bc_bubble("Deploying to prod real quick."),
        sender = "You",
        show_sender = FALSE,
        avatar = bc_avatar(fallback = "JP"),
        align = "end"
      ),
      bc_message(
        bc_bubble(
          "It is 4:55 PM. On a Friday.",
          variant = "muted",
          reactions = c("+1")
        ),
        sender = "Oliver",
        avatar = bc_avatar(fallback = "OL"),
        footer = "Read"
      )
    ),
    bc_marker("Conversation compacted", variant = "separator"),
    bc_marker("Thinking", status = TRUE, shimmer = TRUE)
  ),
  demo_section(
    "Attachments",
    bc_attachment_group(
      bc_attachment("report.pdf", "PDF, 2.4 MB"),
      bc_attachment("sales.csv", "Uploading, 64%", state = "uploading")
    )
  ),
  demo_section(
    "Trace",
    bc_trace(
      bc_trace_step("Ran pnpm install", meta = "4s"),
      bc_trace_step(
        "Ran node --version",
        bc_code_block("v24.18.0", copy = FALSE),
        meta = "1s"
      ),
      bc_trace_step("Running pnpm build", shimmer = TRUE)
    )
  )
)

new_components <- function(
  style = NULL,
  file = tempfile("basecoat-new-components-", fileext = ".html"),
  browse = TRUE
) {
  page <- tags$main(demo_content)

  save_html(
    attachDependencies(page, bc_deps(style = style)),
    file,
    background = "var(--background)"
  )

  if (browse) {
    utils::browseURL(file)
  }

  invisible(file)
}

new_components()
