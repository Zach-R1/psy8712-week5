# Script Settings and Resources
setwd(dirname(rstudioapi::getActiveDocumentContext()$path))
library(tidyverse)

# Data Import
Adata_tbl <- read_delim(file = "../data/Aparticipants.dat", col_names = c("casenum", "parnum", "stimver", "datadate", "qs"), delim = "-")
Anotes_tbl <- read_csv(file = "../data/Anotes.csv", col_names = TRUE)
Bnotes_tbl <- read_tsv(file = "../data/Bnotes.txt", col_names = TRUE)
Bdata_tbl <- read_tsv(file = "../data/Bparticipants.dat", col_names = c("casenum", "parnum", "stimver", "datadate", paste0("q", 1:10)))

# Data Cleaning
Aclean_tbl <- Adata_tbl %>%
  separate(qs, into = paste0("q", 1:5), sep = " - ") %>%
  mutate(datadate = parse_date_time(datadate, orders = "b d y HMS")) %>%
  mutate(across(q1:q5, as.integer)) %>%
  left_join(Anotes_tbl, by = "parnum") %>%
  filter(is.na(notes))
ABclean_tbl <- Bdata_tbl %>%
  mutate(datadate = parse_date_time(datadate, orders = "b d y HMS")) %>%
  mutate(across(q1:q10, as.integer)) %>%
  left_join(Bnotes_tbl, by = "parnum") %>%
  filter(is.na(notes)) %>%
  bind_rows(B = ., A = Aclean_tbl, .id = "dataset_id") %>%
  select(-notes)