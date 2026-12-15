test_that("every component in the reference has an example in the components article", {
  pkgdown <- test_path("../../_pkgdown.yml")
  article <- test_path("../../vignettes/articles/Components.qmd")
  skip_if_not(file.exists(pkgdown) && file.exists(article))

  component_groups <- c(
    "Layout",
    "Actions",
    "Inputs",
    "Navigation",
    "Overlays",
    "Display",
    "Conversation"
  )

  lines <- readLines(pkgdown)
  group <- sub("^\\s*- title:\\s*", "", lines)
  group[!grepl("^\\s*- title:", lines)] <- NA
  group <- Reduce(
    function(prev, x) if (is.na(x)) prev else x,
    group,
    accumulate = TRUE
  )

  topic <- sub("^\\s*- (bc_\\w+)\\s*$", "\\1", lines)
  is_topic <- grepl("^\\s*- bc_\\w+\\s*$", lines)
  topics <- topic[is_topic & group %in% component_groups]
  expect_gt(length(topics), 50)

  text <- paste(readLines(article), collapse = "\n")
  missing <- topics[
    !vapply(
      topics,
      function(x) grepl(paste0(x, "("), text, fixed = TRUE),
      logical(1)
    )
  ]

  expect_identical(missing, character(0))
})
