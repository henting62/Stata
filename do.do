* 演示代码：城市企业政策评估实证示例
* 用途：会计学硕士论文实证方法练习
* 作者：XXX
*=============================================

clear all
set more off
set seed 12345

* 模拟面板数据
* firmid 企业 id，year 年份，treat 政策处理组，y 被解释变量
* x1 x2 控制变量
local N = 300
local T = 12

* 生成面板
set obs `N'*`T'
gen firmid = ceil(_n / `T')
gen year = mod(_n - 1, `T') + 2012

* 生成处理组：部分企业在 2017 年后受到政策冲击
gen treat = (firmid <= 100)
gen post = (year >= 2017)
gen did = treat * post

* 控制变量
gen x1 = rnormal(5, 2)
gen x2 = rnormal(2, 1)

* 被解释变量
gen y = 0.3 * did + 0.2 * x1 + 0.1 * x2 + rnormal(0, 1)

* 基准 DID 回归
reg y did x1 x2 i.firmid i.year, robust

* 输出结果
estimates store did_result
esttab did_result using "did_result.rtf", replace star(* 0.1 ** 0.05 *** 0.01)