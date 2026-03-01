# Procure-to-Inventory Cost Leakage Analytics (R)

Before running the file run R then run renv::restore() in your terminal 

This project demonstrates how procurement behavior and supplier reliability directly impact inventory levels, working capital and cost savings opportunities.

It simulates how a real organization would connect Sourcing Analytics + Inventory Analytics to drive business decisions.

Business Problem

Organizations often face two problems at the same time:

• Procurement costs keep rising
• Inventory and working capital keep increasing

This usually happens because of:

Paying above negotiated supplier prices

Contract compliance gaps

Unreliable supplier delivery times

Excess safety stock held as a buffer

The goal of this project is to quantify these issues and identify data-driven cost-saving opportunities.

Project Objectives

This project answers four key business questions:

How much money is lost due to price leakage?

Which suppliers and categories drive the most leakage?

How does supplier reliability affect inventory levels?

How much working capital is locked in extra inventory?

Stakeholders

This analysis supports decision-making for:

Procurement Team

Inventory Planning Team

Finance / Working Capital Team

Dataset

Procurement KPI Analysis Dataset (Kaggle)

The dataset simulates real procurement transactions including:

Purchase orders

Supplier details

Negotiated vs actual prices

Lead times and delivery performance

Spend and quantities

Tech Stack

Language

R

Environment

renv (reproducible project environment)

Libraries

tidyverse

here

ggplot2

rmarkdown

Tools

RStudio / VS Code

Git & GitHub

Project Structure
Procure-to-Inventory-Analytics/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── R/
│   ├── 01_ingest_clean.R
│   ├── 02_feature_engineering.R
│   ├── 03_price_leakage_analysis.R
│   └── 04_inventory_impact.R
│
├── reports/
│   └── procurement_report.Rmd
│
├── renv.lock
├── PROJECT_STRUCTURE.md
└── README.md
Analytics Workflow

This project follows a real industry analytics pipeline.

1. Data Ingestion & Cleaning

Script: 01_ingest_clean.R

Load raw procurement dataset

Clean column names

Convert dates and data types

Remove inconsistencies

2. Feature Engineering

Script: 02_feature_engineering.R

New business metrics created:

Procurement spend

Negotiated spend baseline

Price leakage per order

Supplier lead time

Delivery delays

Defect rate indicators

These features form the foundation of KPI analysis.

3. Price Leakage Analysis

Script: 03_price_leakage_analysis.R

Key outputs:

Total price leakage

Leakage by supplier

Leakage by item category

Business goal:
Identify renegotiation and compliance opportunities.

4. Supplier Reliability & Inventory Impact

Script: 04_inventory_impact.R

We model how supplier variability drives:

Safety stock requirements

Inventory value

Working capital impact

This step connects Sourcing → Inventory → Finance.

Executive Report

The final deliverable is an HTML business report generated with RMarkdown.

Report includes:

Executive KPI dashboard

Supplier leakage charts

Category leakage charts

Supplier risk matrix

Working capital impact visualization

Business recommendations

Key Insights

The analysis reveals:

Significant procurement spend is lost to price leakage

A small group of suppliers drives most leakage

Supplier delivery variability increases safety stock

Extra inventory locks substantial working capital

Business Recommendations
Procurement

Enforce negotiated pricing contracts

Renegotiate high-leakage suppliers

Strengthen category sourcing governance

Inventory Planning

Reduce dependence on high-variability suppliers

Track supplier performance continuously

Optimize safety stock policies

Finance

Reduce leakage to improve margins

Reduce safety stock to free working capital

Improve cash conversion cycle

How to Run This Project
1. Clone repo
git clone <repo-url>
2. Open project in RStudio
3. Restore environment
renv::restore()
4. Run scripts in order
R/01_ingest_clean.R
R/02_feature_engineering.R
R/03_price_leakage_analysis.R
R/04_inventory_impact.R
5. Generate report

Open and Knit:

reports/procurement_report.Rmd
Why This Project Matters

This project demonstrates the ability to:

Translate business problems into analytics

Build an end-to-end analytics pipeline

Connect sourcing decisions to financial impact

Communicate insights through executive reporting