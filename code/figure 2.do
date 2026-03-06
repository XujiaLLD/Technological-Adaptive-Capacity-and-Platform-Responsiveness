*******************************************************
** Figure 2
*******************************************************
use "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\data\TAC_clean.dta", clear
foreach var in GovInten GovWords GovCorre GovHandle ///
               TextExpress LogicalAnaly InfoAcquis EmoCommu {
    ttest `var', by(rural_sample)
}