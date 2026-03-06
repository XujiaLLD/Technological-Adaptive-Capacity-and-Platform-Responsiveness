
*******************************************************
**Figure 1
*******************************************************
use "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\data\TAC_clean.dta", clear
keep if rural_sample==1
local vars GovWords GovHandle GovCorre 
foreach v of local vars {
    twoway ///
        (histogram `v', percent color(gs12) lcolor(white)) ///
        (kdensity `v', lcolor(blue) lwidth(medthick)), ///
        title("Distribution of `v'") ///
        ylabel(, angle(horizontal)) ///
        legend(off)
    graph export "`v'_dist.png", replace
}
 

