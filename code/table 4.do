*******************************************************
** Table 4: Double-hurdle models (Rural vs Non-rural)
*******************************************************

version 17.0
set more off
cap which esttab
if _rc ssc install estout, replace

*-----------------------------
* 1) Prep
*-----------------------------
cap program drop prep_dhreg
program define prep_dhreg
    * --- safety: drop generated vars if rerun ---
    cap drop Z_gdp Z_fiscal Z_education Z_telecom Z_hukou
    cap drop y_* t_*

    * --- log transform (requires non-negative) ---
    foreach v in GovWords GovCorre GovHandle LogicalAnaly InfoAcquis TittleLen {
        cap assert `v' >= 0 if !missing(`v')
        if _rc {
            di as err "Variable `v' contains negative values; log10(1+`v') invalid."
            exit 459
        }
        replace `v' = log10(1 + `v')
    }

    * --- standardize controls ---
    egen Z_gdp       = std(GDPpc)
    egen Z_fiscal    = std(LGBR)
    egen Z_education = std(EduExp)
    egen Z_telecom   = std(TelecomRev)
    egen Z_hukou     = std(NAP)

    * --- fixed effects dummies ---
    tab year,  gen(y_)
    tab Topic, gen(t_)

    cap drop y_1
    cap drop t_1
end

*-----------------------------
* 2) Run dhreg
*-----------------------------
cap program drop run_dhreg
program define run_dhreg
    syntax varlist(min=1 max=1), STORE(name)
    local dep `varlist'
    di as txt ">> dhreg dependent variable = `dep'"

    local X TextExpress LogicalAnaly InfoAcquis EmoCommu ///
            Z_gdp Z_fiscal Z_education Z_telecom Z_hukou ///
            Obj Type TittleLen

    unab YFE : y_*
    unab TFE : t_*

    quietly dhreg `dep' `X' `TFE' `YFE'
    eststo `store'
end

*-----------------------------
* 3) Estimate models
*-----------------------------
eststo clear
use "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\data\TAC_clean.dta", clear

* Rural
preserve
    keep if rural_sample==1
    prep_dhreg
    run_dhreg GovWords,  store(r_w)
    run_dhreg GovCorre,  store(r_c)
    run_dhreg GovHandle, store(r_h)
restore

* Non-rural
preserve
    keep if rural_sample==0
    prep_dhreg
    run_dhreg GovWords,  store(u_w)
    run_dhreg GovCorre,  store(u_c)
    run_dhreg GovHandle, store(u_h)
restore

*-----------------------------
* 4) Output Table 4
*-----------------------------
local keepvars TextExpress LogicalAnaly InfoAcquis EmoCommu ///
               Z_gdp Z_fiscal Z_education Z_telecom Z_hukou ///
               Obj Type TittleLen

esttab r_w u_w r_c u_c r_h u_h ///
    using "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\Table4_dhreg_rural_urban.rtf", replace ///
    keep(`keepvars') ///
    cells(b(star fmt(3)) se(par fmt(3))) ///
    mtitle("Rural: GovWords" "Non-rural: GovWords" ///
           "Rural: GovCorre" "Non-rural: GovCorre" ///
           "Rural: GovHandle" "Non-rural: GovHandle") ///
    stats(N ll, fmt(0 0) labels("N" "Log Likelihood")) ///
    star(* 0.10 ** 0.05 *** 0.01)