*******************************************************
** Table 2
*******************************************************
use "data/TAC_clean.dta", clear
keep if rural_sample==1

estpost tabstat GovInten GovWords GovCorre GovHandle TextExpress LogicalAnaly InfoAcquis EmoCommu ///
                TittleLen GDPpc LGBR EduExp TelecomRev NAP, ///
                statistics(n mean sd min max) columns(statistics)

esttab using "output/tables/Table2_descriptive_rural.rtf", replace ///
    cells("count(fmt(0)) mean(fmt(3)) sd(fmt(3)) min(fmt(3)) max(fmt(3))") ///
    nonumber nomtitle noobs ///
    collabels("N" "Mean" "SD" "Min" "Max")