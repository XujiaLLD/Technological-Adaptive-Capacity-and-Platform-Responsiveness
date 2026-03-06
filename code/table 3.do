*******************************************************
** Table 3: Logit (GovInten) — Full / Rural / Non-rural
*******************************************************

clear all
set more off

cap which esttab
if _rc ssc install estout, replace

*-----------------------------
* 1) Prep
*-----------------------------
cap program drop prep_logit
program define prep_logit
    * --- safety: drop generated vars if rerun ---
    cap drop Z_gdp Z_fiscal Z_education Z_telecom Z_hukou

    * --- log transform (requires non-negative) ---
    foreach v in LogicalAnaly GovHandle InfoAcquis TittleLen {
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
end

*-----------------------------
* 2) Run model (store only)
*-----------------------------
cap program drop run_logit
program define run_logit
    syntax, STORE(name)

    local X TextExpress LogicalAnaly InfoAcquis EmoCommu ///
            Z_gdp Z_fiscal Z_education Z_telecom Z_hukou ///
            Obj Type TittleLen

    quietly logistic GovInten `X' i.Topic i.year i.cityid
    eststo `store'
end

*-----------------------------
* 3) Estimate: Full / Rural / Non-rural
*-----------------------------
eststo clear

use "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\data\TAC_clean.dta", clear
prep_logit
run_logit, store(full)

use "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\data\TAC_clean.dta", clear
keep if rural_sample==1
prep_logit
run_logit, store(rural)

use "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\data\TAC_clean.dta", clear
keep if rural_sample==0
prep_logit
run_logit, store(urban)

*-----------------------------
* 4) Output Table 3
*-----------------------------
local keepvars TextExpress LogicalAnaly InfoAcquis EmoCommu ///
               Z_gdp Z_fiscal Z_education Z_telecom Z_hukou ///
               Obj Type TittleLen

esttab full rural urban, ///
    eform ///
    keep(`keepvars') ///
    cells(b(star fmt(3)) se(par fmt(3))) ///
    mtitle("Full" "Rural" "Non-rural") ///
    stats(N r2_p ll, fmt(0 3 0) labels("N" "Pseudo R2" "Log Likelihood")) ///
    star(* 0.10 ** 0.05 *** 0.01)