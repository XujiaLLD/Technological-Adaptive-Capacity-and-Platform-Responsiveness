*******************************************************
**Table 2
*******************************************************
use "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\data\TAC_clean.dta", clear
keep if rural_sample==1
tabstat GovInten GovWords GovCorre GovHandle TextExpress LogicalAnaly InfoAcquis EmoCommu ///
        TittleLen GDPpc LGBR EduExp TelecomRev NAP, ///
        stat(n mean sd min max) format(%9.3f)