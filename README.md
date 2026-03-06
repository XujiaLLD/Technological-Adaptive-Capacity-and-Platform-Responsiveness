# Technological Adaptive Capacity and Platform Responsiveness

Replication materials for the article:

**"Who Gets Heard and Helped? Technological Adaptive Capacity and Platform Responsiveness Across Urban and Rural China"**

This repository provides the data and code required to reproduce all empirical results reported in the manuscript.

---

# Repository Structure
│
├── README.md
├── run_all.do
│
├── code/
│ ├── 01_figure_1.do
│ ├── 03_table_2.do
│ ├── 04_table_3.do
│ ├── 05_table_4.do
│ ├── 06_table_5.do
│ ├── 07_interaction_plot.R
│ ├── 08_appendix_table_A1.do
│ ├── 09_appendix_table_A2.do
│ ├── 10_appendix_table_B1B2.do
│ ├── 11_appendix_table_C1.do
│ └── 12_appendix_table_D1.do
│
├── data/
│ ├── TAC_clean1.do
│ └── TAC_clean2.do
│
└── output/
├── tables/
└── figures/


---

# Replication Instructions

### Step 1. Download repository

Download or clone the repository.
git clone https://github.com/XXXX/Technological-Adaptive-Capacity-and-Platform-Responsiveness

---

### Step 2. Run Stata analysis

Open Stata and run:
do run_all.do

This script will reproduce:

- Figure 1
- Table 2–5
- Appendix Tables A1–D1

Outputs will be saved to:
output/tables
output/figures

---

### Step 3. Reproduce interaction plot

Open **R** and run:
source("code/07_interaction_plot.R")

The interaction plot will be saved to:
output/figures/interaction_plot.png

---

# Software Requirements

### Stata

Stata 17 or later

Required packages:
ssc install estout
ssc install reghdfe


---

### R

R version 4.3 or later

Required packages:
install.packages(c("ggplot2","dplyr","haven","grid"))


---

# Data Description

The dataset contains complaint messages submitted to the Chinese **Message Board for Leaders** platform.

To protect user privacy:

- Personal identifiers have been removed
- Sensitive individual information has been anonymized

The dataset provided here contains only the variables necessary to reproduce the statistical analyses in the paper.

---

# File Mapping to Manuscript Results

| File | Output |
|-----|------|
| 01_figure_1.do | Figure 1 |
| 03_table_2.do | Table 2 |
| 04_table_3.do | Table 3 |
| 05_table_4.do | Table 4 |
| 06_table_5.do | Table 5 |
| 07_interaction_plot.R | Interaction plot |
| 08_appendix_table_A1.do | Appendix Table A1 |
| 09_appendix_table_A2.do | Appendix Table A2 |
| 10_appendix_table_B1B2.do | Appendix Tables B1–B2 |
| 11_appendix_table_C1.do | Appendix Table C1 |
| 12_appendix_table_D1.do | Appendix Table D1 |

