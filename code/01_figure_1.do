
*******************************************************
**Figure 1
*******************************************************
use "data/TAC_clean.dta", clear
keep if rural_sample==1
local vars GovWords GovHandle GovCorre 
foreach v of local vars {
    twoway ///
        (histogram `v', percent color(gs12) lcolor(white)) ///
        (kdensity `v', lcolor(blue) lwidth(medthick)), ///
        title("Distribution of `v'") ///
        ylabel(, angle(horizontal)) ///
        legend(off)
    graph export "output/figures/`v'_dist.png", replace
}
 

