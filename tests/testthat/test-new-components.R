test_that("one-time code slots match the length", {
  otp <- bc_input_otp("code", "Code", groups = c(3, 3))
  slots <- htmltools::tagQuery(otp)$find("span")$selectedTags()
  expect_length(slots, 6)

  expect_error(bc_input_otp("code", "Code", groups = c(2, 2)), "add up")
})

test_that("numbered code lines stay one per span", {
  html <- as.character(bc_code_block(c("a", "", "b"), line_numbers = TRUE))
  expect_match(
    html,
    "<code><span>a</span>\n<span></span>\n<span>b</span></code>",
    fixed = TRUE
  )
})

test_that("no whitespace is added inside the code", {
  html <- as.character(bc_code_block("<b>x</b>", copy = FALSE))
  expect_match(html, "><code>&lt;b&gt;x&lt;/b&gt;</code></pre>", fixed = TRUE)
})

test_that("a trace step is a link or has output, not both", {
  expect_error(
    bc_trace_step("Read", "output", href = "#"),
    "not both"
  )
  expect_identical(bc_trace_step("Read", href = "#")$name, "a")
  expect_identical(bc_trace_step("Ran", "output")$name, "details")
})

test_that("attachments in a group become list items", {
  group <- bc_attachment_group(bc_attachment("a.pdf"), bc_attachment("b.pdf"))
  names <- vapply(group$children[[1]], function(x) x$name, character(1))
  expect_identical(names, c("li", "li"))
})

test_that("menubar menus point at their own panels", {
  menu <- bc_menubar_menu("File", "New", id = "file")
  trigger <- menu$children[[1]]
  panel <- menu$children[[2]]
  expect_identical(trigger$attribs$`aria-controls`, panel$attribs$id)
})

test_that("dates are written as YYYY-MM-DD", {
  expect_identical(bc_dates(as.Date("2026-01-05")), "2026-01-05")
  expect_identical(bc_dates("2026-01-05"), "2026-01-05")
  expect_null(bc_dates(NULL))
  expect_error(bc_dates("January 5"), "YYYY-MM-DD")
  expect_error(bc_dates(c("2026-01-05", "2026-01-06"), max_n = 1), "at most")
})

test_that("a range calendar joins its dates the way Flatpickr does", {
  cal <- bc_calendar("stay", c("2026-01-12", "2026-01-18"), mode = "range")
  input <- cal$children[[1]]
  expect_identical(input$attribs$value, "2026-01-12 to 2026-01-18")
  expect_identical(input$attribs$`data-mode`, "range")

  expect_error(bc_calendar(value = c("2026-01-12", "2026-01-18")), "at most")
})

test_that("a range date picker has a start and an end field", {
  picker <- bc_date_picker(
    "trip",
    value = c("2026-01-20", "2026-02-09"),
    range = TRUE
  )
  fields <- htmltools::tagQuery(picker)$find("input")$selectedTags()
  dates <- Filter(function(x) identical(x$attribs$type, "date"), fields)
  expect_identical(
    unname(vapply(dates, function(x) x$attribs$name, character(1))),
    c("trip-start", "trip-end")
  )
})

test_that("the date picker loads Flatpickr before its own script", {
  files <- bc_script_files("date-picker")
  expect_true(
    match("flatpickr.min.js", files) < match("date-picker.min.js", files)
  )
  expect_true("popover.min.js" %in% files)

  deps <- htmltools::htmlDependencies(bc_date_picker("due"))
  names <- vapply(deps, function(x) x$name, character(1))
  expect_true(
    match("basecoat-flatpickr", names) < match("basecoat-date-picker", names)
  )
})

test_that("the CDN serves Flatpickr from its own package", {
  deps <- bc_deps(source = "cdn", js = "date-picker")
  expect_identical(deps[[1]]$name, "flatpickr")
  expect_false(any(grepl("flatpickr", unlist(deps[[2]]$script), fixed = TRUE)))
})
