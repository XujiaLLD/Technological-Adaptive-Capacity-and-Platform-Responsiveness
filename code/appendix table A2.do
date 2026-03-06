*******************************************************
** Table A2: Group heterogeneity 
*******************************************************

cap which esttab
if _rc ssc install estout, replace

*-----------------------------
* 1) Prep
*-----------------------------
cap program drop prep_dhreg
program define prep_dhreg
    foreach v in GovWords GovCorre GovHandle LogicalAnaly InfoAcquis TittleLen {
        replace `v' = log10(1 + `v')
    }
    cap drop Z_gdp Z_fiscal Z_education Z_telecom Z_hukou
    egen Z_gdp       = std(GDPpc)
    egen Z_fiscal    = std(LGBR)
    egen Z_education = std(EduExp)
    egen Z_telecom   = std(TelecomRev)
    egen Z_hukou     = std(NAP)

    cap drop y_* t_*
    tab year,  gen(y_)  
    tab Topic, gen(t_) 
    cap drop y_1
    cap drop t_1
end

*-----------------------------
* 2) run dhreg
*-----------------------------
cap program drop run_dhreg
program define run_dhreg
    syntax varlist(min=1 max=1), STORE(name)
    local dep `varlist'
    local X TextExpress LogicalAnaly InfoAcquis EmoCommu ///
            Z_gdp Z_fiscal Z_education Z_telecom Z_hukou ///
            Obj Type TittleLen
    unab YFE : y_*
    unab TFE : t_*
    quietly dhreg `dep' `X' `TFE' `YFE'
    eststo `store'
end

*-----------------------------
* 3) Estimate models (G1/G2/G3)
*-----------------------------
use "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\data\TAC_clean.dta", clear
keep if rural_sample==1
keep if groupvar==1
prep_dhreg
run_dhreg GovWords,  store(r_w)
run_dhreg GovCorre,  store(r_c)
run_dhreg GovHandle, store(r_h)

use "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\data\TAC_clean.dta", clear
keep if rural_sample==1
keep if groupvar==2
prep_dhreg
run_dhreg GovWords,  store(u_w)
run_dhreg GovCorre,  store(u_c)
run_dhreg GovHandle, store(u_h)

use "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\data\TAC_clean.dta", clear
keep if rural_sample==1
keep if groupvar==3
prep_dhreg
run_dhreg GovWords,  store(v_w)
run_dhreg GovCorre,  store(v_c)
run_dhreg GovHandle, store(v_h)


*-----------------------------
* 4) Output table
*-----------------------------
local keepvars TextExpress LogicalAnaly InfoAcquis EmoCommu ///
               Z_gdp Z_fiscal Z_education Z_telecom Z_hukou ///
               Obj Type TittleLen

esttab r_w u_w r_c u_c r_h u_h v_w v_c v_h ///
    using "Table_A2_groupvar_rural.rtf", replace ///
    keep(`keepvars') ///
    cells(b(star fmt(3)) se(par fmt(3))) ///
    mtitle("G1: GovWords" "G2: GovWords" "G3: GovWords" ///
           "G1: GovCorre" "G2: GovCorre" "G3: GovCorre" ///
           "G1: GovHandle" "G2: GovHandle" "G3: GovHandle") ///
    stats(N ll, fmt(0 0) labels("N" "Log Likelihood")) ///
    star(* 0.10 ** 0.05 *** 0.01)