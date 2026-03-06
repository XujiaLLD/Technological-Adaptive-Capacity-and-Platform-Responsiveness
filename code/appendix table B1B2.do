*******************************************************
**Table B1 B2
*******************************************************
use "D:\论文\工作论文\自己选题  农民信息素养与政务服务获取\返修\小修\data\TAC_clean.dta", clear
keep if rural_sample==1
rename ReplyWords GovWords
rename ReplySim_cosine GovCorre
rename AppealHandled GovHandle
local vars   GovWords GovCorre GovHandle
foreach v of local vars {
    swilk `v'
    sktest `v'
}
