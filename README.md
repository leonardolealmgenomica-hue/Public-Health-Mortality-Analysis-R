# Public Health Analysis: Mortality in Jalisco, Mexico (2022) 📊🏥

A professional epidemiological visualization project analyzing the leading causes of death in the state of Jalisco using official INEGI data.

## Project Overview
This repository provides a clean and impactful visualization of mortality trends in Jalisco. It focuses on identifying the top 12 causes of death (including cardiovascular and renal diseases) and presenting them in a "Lancet-style" format suitable for clinical and public health reporting.

## Key Features
- **Epidemiological Analysis:** Processing of official mortality records (EDR 2022) for the state of Jalisco.
- **Data Standardization:** Clean-up and categorization of clinical causes of death.
- **Publication-Ready Visualizations:**
    - Implementation of horizontal bar charts using `ggplot2`.
    - **Lancet-style** design: minimalist, high contrast, and professionally labeled.
    - High-resolution output (300 DPI) for medical and scientific presentations.
- **Risk Factor Assessment:** Includes specialized scripts for analyzing risk factors in specific populations (e.g., normal-weight individuals).

## Directory Structure
- `mortalidad_jalisco_2022.R`: Main script for data processing and top-12 visualization.
- `normopeso_FRM_lancet.R`: Analysis of metabolic risk factors in patients with normal BMI.
- `mortalidad_jalisco_2022.csv`: Curated mortality dataset (Source: INEGI).
- `mortalidad_jalisco_2022_lancetType.png`: Final high-resolution visualization.

## Requirements
- **R** (Version 4.0+)
- Key Libraries: `tidyverse` (ggplot2, dplyr), `scales`.

## Usage
1. Load the `mortalidad_jalisco_2022.csv` dataset.
2. Run the main R script to generate the mortality ranking.
3. Review the high-resolution plots for public health assessment and regional comparisons.

## Author
- **Leal-Mercado L.**
- *Bioinformatics and Public Health Analyst*

---
*Note: This project demonstrates the ability to transform raw demographic data into actionable public health insights.*
