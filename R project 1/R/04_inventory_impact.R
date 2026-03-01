# 04_inventory_impact.R
# Purpose: Quantify how supplier lead-time variability increases inventory needs

library(tidyverse)
library(here)

# Load engineered dataset
data <- read_csv(here("data", "processed", "feature_engineered.csv"))

# ---- Lead Time Variability by Supplier ----
supplier_variability <- data %>%
  filter(is_delivered == TRUE) %>%
  group_by(supplier) %>%
  summarise(
    avg_lead_time = mean(lead_time_days, na.rm = TRUE),
    sd_lead_time = sd(lead_time_days, na.rm = TRUE),
    orders = n()
  ) %>%
  arrange(desc(sd_lead_time))

print("Supplier Lead Time Variability:")
print(supplier_variability)

# ---- Safety Stock Model ----
# Simple industry approximation:
# Safety Stock ≈ Z * σ(Lead Time) * Avg Daily Demand

Z <- 1.65  # 95% service level

inventory_impact <- data %>%
  filter(is_delivered == TRUE) %>%
  group_by(supplier) %>%
  summarise(
    avg_daily_demand = mean(quantity) / 30,
    lead_time_sd = sd(lead_time_days, na.rm = TRUE),
    safety_stock = Z * lead_time_sd * avg_daily_demand
  ) %>%
  arrange(desc(safety_stock))

print("Estimated Safety Stock by Supplier:")
print(inventory_impact)

# ---- Working Capital Impact ----
# Inventory value = Safety Stock * Avg Price

working_capital <- data %>%
  group_by(supplier) %>%
  summarise(avg_price = mean(negotiated_price, na.rm = TRUE)) %>%
  inner_join(inventory_impact, by = "supplier") %>%
  mutate(
    inventory_value = safety_stock * avg_price
  ) %>%
  arrange(desc(inventory_value))

print("Working Capital Locked in Inventory:")
print(working_capital)

# ---- Save outputs ----
write_csv(supplier_variability,
          here("data","processed","supplier_variability.csv"))

write_csv(working_capital,
          here("data","processed","working_capital_impact.csv"))

print("Inventory impact analysis completed.")
