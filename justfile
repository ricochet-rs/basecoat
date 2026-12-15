default:
  just --list

# Regenerate man/ and NAMESPACE from the roxygen comments.
document:
  Rscript -e 'devtools::document()'

# Install the package into the active library.
install:
  R -q -e 'devtools::install()'

# Build and run R CMD check, including the PDF manual CRAN builds.
check:
  Rscript -e 'devtools::check(manual = TRUE)'

# Run the testthat suite.
test:
  Rscript -e 'devtools::test()'

# Format every R file with air.
fmt:
  air format .

lint: 
  arity lint --exclude "import-standalone-*.R" .
  jarl check R/*.R tests/testthat/*.R

# Lint prose in DESCRIPTION and .md, .qmd, .Rmd and .R files with Vale.
syntax:
  prek run --all-files

readme:
  quarto render README.qmd --to gfm

# Rebuild inst/basecoat from srcss/, srcjs/ and the basecoat-css scripts.
vendor:
  bun install
  rm -rf inst/basecoat
  mkdir -p inst/basecoat/js
  for style in base vega nova maia lyra mira luma sera rhea; do \
    bunx @tailwindcss/cli --minify \
      --input srcss/$style.css \
      --output inst/basecoat/basecoat-$style.min.css; \
  done
  cp node_modules/basecoat-css/dist/js/*.min.js inst/basecoat/js/
  # Chart has no component function, so nothing can ask for its script.
  rm inst/basecoat/js/chart.min.js
  # The calendar and date picker scripts drive Flatpickr.
  cp node_modules/flatpickr/dist/flatpickr.min.js inst/basecoat/js/
  # This package's own scripts, loaded after the vendored ones so they can
  # correct behaviour rather than fork it.
  cp srcjs/*.js inst/basecoat/js/
  cp node_modules/basecoat-css/LICENSE.md inst/basecoat/LICENSE.md
  cp node_modules/flatpickr/LICENSE.md inst/basecoat/LICENSE-flatpickr.md
  du -sh inst/basecoat

# Build the website into _site/ and open it (needs the rd2qmd CLI on PATH).
site: document install readme
  R -q -e 'source("dev/site/build.R")'
  open _site/index.html
