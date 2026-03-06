*******************************************************
** Table A1
*******************************************************
cap which esttab
if _rc ssc install estout, replace

use "data/TAC_clean.dta", clear
keep if rural_sample==1

estpost tabstat GovInten GovWords GovCorre GovHandle TextExpress LogicalAnaly InfoAcquis EmoCommu ///
                Obj Type Topic TittleLen GDPpc LGBR EduExp TelecomRev NAP, ///
                by(groupvar) statistics(mean count) columns(statistics)

esttab using "output/tables/Table_A1_group_comparison_rural.rtf", replace ///
    cells("mean(fmt(2)) count(fmt(0))") ///
    nonumber nomtitle noobs unstack ///
    collabels("Mean" "N")