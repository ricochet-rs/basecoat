test_that("a slider's label comes before the slider", {
  field <- bc_slider(0, 10, 5, id = "volume", label = "Volume")
  expect_identical(field$children[[1]]$name, "label")
  expect_identical(field$children[[2]]$attribs$type, "range")
})

test_that("a slider's description sits with its label above the slider", {
  field <- bc_slider(
    0,
    10,
    5,
    id = "volume",
    label = "Volume",
    description = "Loudness"
  )
  expect_identical(field$children[[1]]$name, "section")
  expect_identical(field$children[[2]]$attribs$type, "range")
})
