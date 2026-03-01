############################################################
# 03_price_leakage_analysis.R
# Purpose: Identify cost leakage and savings opportunities
############################################################

library(tidyverse)
library(here)

df <- read_csv(here("data", "processed", "feature_engineered.csv"))

# ---------------------------------------------------------
# 1. Total Price Leakage
# ---------------------------------------------------------
total_leakage <- df %>%
  summarise(total_price_leakage = sum(price_leakage, na.rm = TRUE))

print(total_leakage)

# ---------------------------------------------------------
# 2. Leakage by Supplier
# ---------------------------------------------------------
supplier_leakage <- df %>%
  group_by(supplier) %>%
  summarise(
    total_spend = sum(spend, na.rm = TRUE),
    total_leakage = sum(price_leakage, na.rm = TRUE)
  ) %>%
  arrange(desc(total_leakage))

print(supplier_leakage)

# ---------------------------------------------------------
# 3. Leakage by Category
# ---------------------------------------------------------
category_leakage <- df %>%
  group_by(item_category) %>%
  summarise(total_leakage = sum(price_leakage, na.rm = TRUE)) %>%
  arrange(desc(total_leakage))

print(category_leakage)


# 4. Compliance vs Non-Compliance Impact

compliance_impact <- df %>%
  group_by(compliance_flag) %>%
  summarise(
    total_spend = sum(spend, na.rm = TRUE),
    leakage = sum(price_leakage, na.rm = TRUE)
  )

print(compliance_impact)

# Save outputs
write_csv(supplier_leakage, here("data", "processed", "supplier_leakage.csv"))
write_csv(category_leakage, here("data", "processed", "category_leakage.csv"))

print("Price leakage analysis completed.")