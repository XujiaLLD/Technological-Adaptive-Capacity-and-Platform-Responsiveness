*******************************************************
** Figure 2
*******************************************************
use "data/TAC_clean.dta", clear
foreach var in GovInten GovWords GovCorre GovHandle ///
               TextExpress LogicalAnaly InfoAcquis EmoCommu {
    ttest `var', by(rural_sample)
}