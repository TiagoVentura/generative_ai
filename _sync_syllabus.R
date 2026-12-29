# Runs before every render. Copies the main syllabus (one folder up) into the website,
# removes all the hidden comments, and swaps the header. Edit ../syllabus.qmd, never the copy here.
library(tidyverse)

main_qmd <- "../syllabus.qmd"
main_pdf <- "../syllabus.pdf"

if (file.exists(main_qmd)) {
  header <- str_c(
    "---\n",
    "title: \"Syllabus: Generative AI for Applied Research\"\n",
    "subtitle: \"McCourt School of Public Policy, Georgetown University\"\n",
    "format: html\n",
    "---\n\n",
    "[**Download a PDF Version here**](syllabus_generative_ai.pdf)\n"
  )

  body <- read_file(main_qmd) |>
    str_remove(regex("\\A---\\n.*?\\n---\\n", dotall = TRUE)) |>
    str_remove_all(regex("[ \\t]*<!--.*?-->", dotall = TRUE)) |>
    str_replace_all("\\n{3,}", "\n\n")

  stopifnot(!str_detect(body, "<!--"), str_detect(body, "## Course Description"))

  new <- str_c(header, body)
  old <- if (file.exists("syllabus.qmd")) read_file("syllabus.qmd") else ""
  if (!identical(new, old)) write_file(new, "syllabus.qmd")

  if (file.exists(main_pdf)) {
    file.copy(main_pdf, "syllabus_generative_ai.pdf", overwrite = TRUE)
    if (file.mtime(main_pdf) < file.mtime(main_qmd)) {
      message("WARNING: syllabus.pdf is older than syllabus.qmd. Render the PDF again.")
    }
  }
}
