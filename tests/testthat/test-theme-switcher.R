test_that("the theme switcher tooltip aligns to the end by default", {
  expect_identical(bc_theme_switcher()$attribs[["data-align"]], "end")
})

test_that("the theme switcher tooltip alignment can be overridden", {
  switcher <- bc_theme_switcher(`data-align` = "start")
  expect_identical(switcher$attribs[["data-align"]], "start")
  expect_identical(sum(names(switcher$attribs) == "data-align"), 1L)
})
