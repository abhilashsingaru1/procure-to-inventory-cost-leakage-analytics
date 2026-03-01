# 02_feature_engineering.R
# Purpose: Create procurement + inventory-impact features

library(tidyverse)
library(lubridate)
library(janitor)
library(here)

# ---- Load cleaned data ----
df <- read_csv(here("data", "processed", "clean_procurement.csv")) %>%
  clean_names()

# ---- Feature engineering ----
df_fe <- df %>%
  mutate(
    # Spend metrics
    spend = quantity * unit_price,
    negotiated_spend = quantity * negotiated_price,

    # Price leakage: how much extra paid vs negotiated
    price_leakage_per_unit = unit_price - negotiated_price,
    price_leakage = pmax(price_leakage_per_unit, 0) * quantity,

    # Lead time (inventory impact)
    lead_time_days = as.integer(delivery_date - order_date),

    # Basic flags
    is_delivered = order_status == "Delivered",
    is_cancelled = order_status == "Cancelled",
    compliance_flag = compliance == "Yes"
  )

# ---- Quick sanity checks ----
summary(select(df_fe, spend, negotiated_spend, price_leakage, lead_time_days))

# ---- Save feature engineered dataset ----
write_csv(df_fe, here("data", "processed", "feature_engineered.csv"))

print("Feature engineering completed successfully.")