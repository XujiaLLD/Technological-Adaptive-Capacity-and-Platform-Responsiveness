****************************************************
* Master Script (FINAL)
* Reproduce all Stata analyses
* Technological Adaptive Capacity and Platform Responsiveness
*
* Step 0: Build analysis dataset by appending:
*   data/TAC_clean1.dta + data/TAC_clean2.dta -> data/TAC_clean.dta
****************************************************

clear all
set more off
version 16.0

display "======================================"
display "Replication pipeline started"
display "======================================"

****************************************************
* 0) Ensure folders exist
****************************************************
capture mkdir output
capture mkdir output/tables
capture mkdir output/figures

capture mkdir data   // in case data folder does not exist

****************************************************
* 1) Build TAC_clean.dta from split files
****************************************************
display "--------------------------------------"
display "Step 1: Building data/TAC_clean.dta ..."
display "--------------------------------------"

* Check file existence (fail fast with clear messages)
capture confirm file "data/TAC_clean1.dta"
if _rc {
    di as error "Missing file: data/TAC_clean1.dta"
    exit 601
}
capture confirm file "data/TAC_clean2.dta"
if _rc {
    di as error "Missing file: data/TAC_clean2.dta"
    exit 601
}

use "data/TAC_clean1.dta", clear

* If the two parts may have slightly different variables, uncomment the next line:
* append using "data/TAC_clean2.dta", force
append using "data/TAC_clean2.dta"

compress
save "data/TAC_clean.dta", replace

display "Saved merged dataset: data/TAC_clean.dta"

****************************************************
* 2) Run analysis scripts
****************************************************
display "======================================"
display "Running replication scripts"
display "======================================"

****************************************************
* Main Results
****************************************************
display "Running Figure 1..."
do code/01_figure_1.do

display "Running Figure 2..."
do code/02_figure_2.do

display "Running Table 2..."
do code/03_table_2.do

display "Running Table 3..."
do code/04_table_3.do

display "Running Table 4..."
do code/05_table_4.do

display "Running Table 5..."
do code/06_table_5.do

****************************************************
* Appendix Results
****************************************************
display "Running Appendix Table A1..."
do code/08_appendix_table_A1.do

display "Running Appendix Table A2..."
do code/09_appendix_table_A2.do

display "Running Appendix Tables B1-B2..."
do code/10_appendix_table_B1B2.do

display "Running Appendix Table C1..."
do code/11_appendix_table_C1.do

display "Running Appendix Table D1..."
do code/12_appendix_table_D1.do

display "======================================"
display "All Stata analyses completed."
display "======================================"