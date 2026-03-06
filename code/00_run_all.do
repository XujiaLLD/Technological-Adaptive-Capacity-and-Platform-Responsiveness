****************************************************
* Master Script
* Reproduce all Stata analyses
* Technological Adaptive Capacity and Platform Responsiveness
****************************************************

clear all
set more off

display "======================================"
display "Running replication scripts"
display "======================================"

* create output folders
capture mkdir output
capture mkdir output/tables
capture mkdir output/figures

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