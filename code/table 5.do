*******************************************************
** Table 5: Moderating effects
*******************************************************

cap which esttab
if _rc ssc install estout, replace

*******************************************************
* 1) Prep
*******************************************************
cap program drop prep_dhreg
program define prep_dhreg
    * ---- basic checks ----
    foreach v in GovWords GovCorre GovHandle LogicalAnaly InfoAcquis TittleLen ///
                TextExpress EmoCommu DigitalAtten2 GDPpc LGBR EduExp TelecomRev NAP year Topic Obj Type {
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

    cap drop readatten cognatten counatten posatten
    cap confirm numeric variable DigitalAtten2
    if _rc {
        di as err "DigitalAtten2 must be numeric."
        exit 109
    }

    gen readatten = TextExpress  * DigitalAtten2 
    gen cognatten = LogicalAnaly * DigitalAtten2 
    gen counatten = InfoAcquis   * DigitalAtten2 
    gen posatten  = EmoCommu     * DigitalAtten2  

    cap drop y_* t_*
    tab year,  gen(y_)  
    tab Topic, gen(t_) 
    cap drop y_1
    cap drop t_1
end

*******************************************************
* 2) run dhreg
*******************************************************
cap program drop run_dhreg
program define run_dhreg
    syntax varlist(min=1 max=1), STORE(name) [INTER(string)]
    local dep `varlist'
    di as txt ">> dhreg dependent variable = `dep'"

    local X_main TextExpress LogicalAnaly InfoAcquis EmoCommu ///
                 DigitalAtten2 ///
                 Z_gdp Z_fiscal Z_education Z_telecom Z_hukou ///
                 Obj Type TittleLen

    local inter_terms ""
    if "`inter'"=="" | "`inter'"=="all"      local inter_terms readatten cognatten counatten posatten
    else if "`inter'"=="read"               local inter_terms readatten
    else if "`inter'"=="cogn"               local inter_terms cognatten
    else if "`inter'"=="coun"               local inter_terms counatten
    else if "`inter'"=="pos"                local inter_terms posatten
    else if "`inter'"=="none"               local inter_terms ""
    else {
        di as err "INTER() must be one of: all read cogn coun pos none"
        exit 198
    }

    unab YFE : y_*
    unab TFE : t_*

    quietly dhreg `dep' `X_main' `inter_terms' `TFE' `YFE'
    eststo `store'
end

*******************************************************
* 3) full sample
*******************************************************
use "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\data\TAC_clean.dta", clear
prep_dhreg
eststo clear

run_dhreg GovHandle, store(m1_all)  inter(all)
run_dhreg GovHandle, store(m2_read) inter(read)
run_dhreg GovHandle, store(m3_cogn) inter(cogn)
run_dhreg GovHandle, store(m4_coun) inter(coun)
run_dhreg GovHandle, store(m5_pos)  inter(pos)

*******************************************************
* 4) Output Table 5
*******************************************************
local keepvars TextExpress LogicalAnaly InfoAcquis EmoCommu DigitalAtten2 ///
               readatten cognatten counatten posatten ///
               Z_gdp Z_fiscal Z_education Z_telecom Z_hukou ///
               Obj Type TittleLen

esttab m1_all m2_read m3_cogn m4_coun m5_pos ///
    using "Table5_moderation_GovHandle_full.rtf", replace ///
    keep(`keepvars') ///
    cells(b(star fmt(3)) se(par fmt(3))) ///
    mtitle("GovHandle (All)" "GovHandle (Text×GovDigital)" "GovHandle (Logic×GovDigital)" ///
           "GovHandle (Info×GovDigital)" "GovHandle (Emo×GovDigital)") ///
    stats(N ll, fmt(0 0) labels("N" "Log Likelihood")) ///
    star(* 0.10 ** 0.05 *** 0.01)