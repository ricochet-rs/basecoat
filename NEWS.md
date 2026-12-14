# basecoat (development version)

* Updated the bundled `basecoat-css` to 1.4.6.
* `bc_menubar()` and `bc_navigation_menu()` create application menus and site navigation.
* `bc_context_menu()` opens a menu when an area is right-clicked.
* `bc_sheet()` and `bc_hover_card()` add a side panel and a preview on hover.
* `bc_carousel()` and `bc_resizable()` create scrolling slides and panels that can be resized.
* `bc_input_otp()` creates an input for one-time codes.
* `bc_date_picker()` and `bc_calendar()` choose a date or a range of dates, and work as Shiny inputs.
* `bc_code_block()` displays code with an optional title, line numbers, and a copy button.
* `bc_message()`, `bc_bubble()`, `bc_attachment()`, `bc_marker()`, and `bc_trace()` build conversation and agent activity views.

# basecoat 0.1.0

* Initial CRAN release.
* `bc_page_sidebar()` and `bc_page_navbar()` create full pages, and `bc_page()` writes a page as a string for servers.
* Components cover buttons, forms, menus, dialogs, toasts, tabs, and sidebars.
* `bc_deps()` adds the bundled stylesheet and scripts, with a choice of style pack or your own theme.
* `bc_shiny_deps()` adds Shiny inputs for `bc_radio_group()`, `bc_slider()`, `bc_select()`, `bc_combobox()`, and `bc_accordion()`.
* `bc_show_toast()` shows a toast from a Shiny server.
* `bc_update_radio_group()`, `bc_update_slider()`, `bc_update_select()`, `bc_update_combobox()`, `bc_update_accordion()`, `bc_update_dialog()`, `bc_update_sidebar()`, and `bc_update_theme_switcher()` change those inputs from a Shiny server.
* `bc_theme_builder()` builds a theme in your browser and imports themes from tweakcn.
* Components render at the console and in knitr and Quarto without a `bc_deps()` call.
