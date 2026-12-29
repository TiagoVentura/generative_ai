# Generative AI for Applied Research - Spring 2027

Repository for the Generative AI for Applied Research class at Georgetown's McCourt School of Public Policy

## Instructor

[Professor Tiago Ventura](https://www.venturatiago.com/)

-   Pronouns: He/Him
-   Email: [tv186\@georgetown.edu](mailto:tv186@georgetown.edu)

## Class Website

<https://tiagoventura.github.io/generative_ai/>

## Building the website

-   `quarto render` builds the full site into `docs/`.
-   The syllabus lives outside this folder, in `../syllabus.qmd`. Edit that file and never the copy here. Each render copies it, without the hidden comments, together with `../syllabus.pdf`.
-   After editing the syllabus, first run `quarto render syllabus.qmd --to pdf` one folder up, so the PDF is also updated.
-   The final project page, the home page and `presentation_papers.csv` do not update automatically. If you change those parts of the syllabus, change them here too.

## Posting a new week

Only the weeks listed in `schedule.qmd` are published. The remaining weeks are in `_schedule_upcoming.qmd`, which Quarto skips. To post a week, move its block to the end of `schedule.qmd`, add the links to the slides and code, and run `quarto render`.
