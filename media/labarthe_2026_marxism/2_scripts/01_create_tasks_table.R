# meta --------------------------------------------------------------------
#' @title   create tasks table in csv
#' @author  Simon Labarthe
#' @date    Sys.date()
#' @objective create tasks and deadlines
#--------------------------------------------------------------------------

library(tibble)
library(readr)

tasks <- tibble::tribble(
  ~task,                      ~deadline,             ~status,
  "read abstracts", as.Date("2026-10-30"), 1,
  "organise literature",        as.Date("2026-11-01"), 0.8,
  "spot debate in literature", as.Date("2026-11-01"), 0.8,
  "upload last version",     as.Date("2026-11-01"), 1,
  "narrow research question", as.Date("2026-11-08"), 1,
  "draft theory section",     as.Date("2026-11-15"), 0,
  "upload last version",     as.Date("2026-11-18"), 0,
  "final redaction",       as.Date("2026-11-22"), 0
)

write_csv(tasks, here::here("3_derived_data", "tasks.csv"))
