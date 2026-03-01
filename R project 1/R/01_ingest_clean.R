# 01_ingest_clean.R
# Purpose: Load raw procurement data and perform initial cleaning


# ---- Load Libraries ----
library(tidyverse)
library(lubridate)
library(janitor)
library(here)
library(skimr)

# ---- Define File Path ----
raw_file_path <- here("data", "raw", "procurement_kpi_data.csv")

# ---- Load Data ----
procurement_raw <- read_csv(raw_file_path)

# ---- Initial Inspection ----
glimpse(procurement_raw)
skim(procurement_raw)

# ---- Clean Column Names ----
procurement_clean <- procurement_raw %>%
  clean_names()

# ---- Convert Date Columns (Edit names if needed) ----
# Example columns: order_date, delivery_date
# Adjust according to your dataset

procurement_clean <- procurement_clean %>%
  mutate(
    order_date = as_date(order_date),
    delivery_date = as_date(delivery_date)
  )

# ---- Remove Completely Missing Rows ----
procurement_clean <- procurement_clean %>%
  drop_na()

# ---- Export Clean Data ----
write_csv(
  procurement_clean,
  here("data", "processed", "clean_procurement.csv")
)

print("Data cleaning completed successfully.")