*******************************************************
** Table D1: Robustness — First-person messages only
*******************************************************

set more off

cap which esttab
if _rc ssc install estout, replace

*******************************************************
* 1) Prep
*******************************************************
cap program drop prep_dhreg
program define prep_dhreg
    foreach v in GovWords GovCorre GovHandle TextExpress LogicalAnaly InfoAcquis EmoCommu ///
                GDPpc LGBR EduExp TelecomRev NAP Obj Type TittleLen year Topic first_person rural_sample {
        cap confirm variable `v'
        if _rc {
            di as err "Missing required variable: `v'"
            exit 111
        }
    }

    foreach v in GovWords GovCorre GovHandle LogicalAnaly InfoAcquis TittleLen {
        cap assert `v' >= 0 if !missing(`v')
        if _rc {
            di as err "Variable `v' has negative values; log10(1+`v') invalid."
            exit 459
        }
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

*******************************************************
* 2) Run dhreg
*******************************************************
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

*******************************************************
* 3) Estimate models
*******************************************************
eststo clear
use "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\data\TAC_clean.dta", clear
keep if rural_sample==1 & first_person==1

prep_dhreg
run_dhreg GovWords,  store(d1_w)
run_dhreg GovCorre,  store(d1_c)
run_dhreg GovHandle, store(d1_h)

*******************************************************
* 4) Output Table D1
*******************************************************
local keepvars TextExpress LogicalAnaly InfoAcquis EmoCommu ///
               Z_gdp Z_fiscal Z_education Z_telecom Z_hukou ///
               Obj Type TittleLen

esttab d1_w d1_c d1_h ///
    using "Table_D1_FirstPerson_rural.rtf", replace ///
    keep(`keepvars') ///
    cells(b(star fmt(3)) se(par fmt(3))) ///
    mtitle("Rural: GovWords" "Rural: GovCorre" "Rural: GovHandle") ///
    stats(N ll, fmt(0 0) labels("N" "Log Likelihood")) ///
    star(* 0.10 ** 0.05 *** 0.01)