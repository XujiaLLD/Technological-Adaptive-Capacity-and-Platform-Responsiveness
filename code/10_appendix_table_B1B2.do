*******************************************************
**Table B1 B2
*******************************************************
use "data/TAC_clean.dta", clear
keep if rural_sample==1
rename ReplyWords GovWords
rename ReplySim_cosine GovCorre
rename AppealHandled GovHandle
local vars   GovWords GovCorre GovHandle
foreach v of local vars {
    swilk `v'
    sktest `v'
}
