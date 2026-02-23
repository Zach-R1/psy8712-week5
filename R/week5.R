# Script Settings and Resources
setwd(dirname(rstudioapi::getActiveDocumentContext()$path))
library(tidyverse)

# Data Import
Adata_tbl <- read_delim(file = "../data/Aparticipants.dat", col_names = c("casenum", "parnum", "stimver", "datadate", "qs"), delim = "-")
Anotes_tbl <- read_csv(file = "../data/Anotes.csv", col_names = TRUE)
Bnotes_tbl <- read_tsv(file = "../data/Bnotes.txt", col_names = TRUE)
Bdata_tbl <- read_tsv(file = "../data/Bparticipants.dat", col_names = c("casenum", "parnum", "stimver", "datadate", paste0("q", 1:10)))

# Data Cleaning












