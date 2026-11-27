---
title: "习题 ML098：Carseats销量回归与定性预测变量"
topic: statistical-learning
topic_label: 统计学习
difficulty: intermediate
status: not-started
tags:
  - exercise
  - statistical-learning
source: "[[00 - 首页/教材归档/DS013 - Introduction to Statistical Learning R|ISLR（DS013）]]"
source_id: DS013
source_chapter: 3
source_exercise: "3.10"
source_refs: ["DS013 §3.7 Exercise 10(a)–(h)，印刷124–125／PDF物理135–136", "DS013 §3.3.1 二元因子指示变量，印刷83–84／PDF物理94–95", "DS013 §3.3.3 离群与杠杆，印刷98–99／PDF物理109–110", "DS013 §3.6.6 Carseats 数据与因子，印刷119／PDF物理130", "ISLR2 1.3-2 数据帮助 Carseats"]
source_status: verified
solution_status: computationally-checked
created: 2026-11-27
---

# 习题 ML098：Carseats销量回归与定性预测变量

## 题目

### 英文原题

> [!question] 英文原题
> **10.** This question should be answered using the `Carseats` data set.
>
> (a) Fit a multiple regression model to predict `Sales` using `Price`, `Urban`, and `US`.
>
> (b) Provide an interpretation of each coefficient in the model. Be careful—some of the variables in the model are qualitative!
>
> (c) Write out the model in equation form, being careful to handle the qualitative variables properly.
>
> (d) For which of the predictors can you reject the null hypothesis $H_0:\beta_j=0$?
>
> (e) On the basis of your response to the previous question, fit a smaller model that only uses the predictors for which there is evidence of association with the outcome.
>
> (f) How well do the models in (a) and (e) fit the data?
>
> (g) Using the model from (e), obtain 95 % confidence intervals for the coefficient(s).
>
> (h) Is there evidence of outliers or high leverage observations in the model from (e)?

### 中文转述

> [!question] 中文转述
> **10.** 使用 `Carseats` 数据集作答。
>
> (a) 用 `Price`、`Urban`、`US` 拟合多元回归模型，预测 `Sales`。
>
> (b) 解释模型中每个系数的意义。注意，模型的部分变量是定性的（qualitative）。
>
> (c) 将模型写成方程，妥善处理定性变量。
>
> (d) 对哪些预测变量能拒绝零假设 $H_0:\beta_j=0$？
>
> (e) 根据上一问，拟合一个更小的模型，其中只保留有证据表明与结果有关联的预测变量。
>
> (f) (a) 和 (e) 的模型在数据上的拟合效果如何？
>
> (g) 用 (e) 中的模型算出系数的 95% 置信区间。
>
> (h) (e) 的模型是否有离群点（outliers）或高杠杆观测（high leverage observations）的迹象？

## 提示

> [!hint]- 提示 1
> 先把 `Urban` 和 `US` 的基准水平固定为 `No`。用一个只取 0 或 1 的指示变量表示各自的 `Yes` 水平。

> [!hint]- 提示 2
> 比较同一数据上的 $R^2$、调整 $R^2$ 与残差标准误。用学生化残差判断响应是否异常，用帽子矩阵对角线判断预测变量组合是否异常。

## 解答

> [!success]- 解答
> **(a) 全模型。** 在配套包的 400 家模拟门店上拟合 `lm(Sales ~ Price + Urban + US, data = Carseats)`。销量以千件计。两项二元因子都以 `No` 为基准。
>
> | 项 | 系数估计 | 标准误 | 双侧 $p$ 值 |
> | --- | ---: | ---: | ---: |
> | 截距 | $13.04347$ | $0.65101$ | $3.63\times10^{-62}$ |
> | `Price` | $-0.05446$ | $0.00524$ | $1.61\times10^{-22}$ |
> | `UrbanYes` | $-0.02192$ | $0.27165$ | $0.936$ |
> | `USYes` | $1.20057$ | $0.25904$ | $4.86\times10^{-6}$ |
>
> **(b) 系数解释。** 截距 $13.04347$ 是非城市且非美国门店在价格为零处的拟合值。价格为零超出本数据观察范围，因此它主要是方程基准。城市属性和地区固定时，价格每高 1 个单位，拟合销量平均约少 $0.05446$ 千件。价格和美国属性固定时，城市门店的拟合销量比非城市门店低约 $0.02192$ 千件。价格和城市属性固定时，美国门店拟合销量比非美国门店高约 $1.20057$ 千件。这些都是模型中的条件比较。[[工具/ISLR/运行结果/2026-11-27/第3章/3.10/full-coefficients.csv|完整模型系数]]
>
> **(c) 方程。** 用 $\mathbf{1}\{\cdot\}$ 表示条件成立时取 1、否则取 0。全模型的拟合均值为
>
> $$
> \widehat{\mathrm{Sales}}
> =13.04347-0.05446\,\mathrm{Price}
> -0.02192\,\mathbf{1}\{\mathrm{Urban}=\mathrm{Yes}\}
> +1.20057\,\mathbf{1}\{\mathrm{US}=\mathrm{Yes}\}.
> $$
>
> **(d)–(e) 检验与精简。** 在名义 0.05 水平，`Price` 和 `US` 可拒绝各自的零斜率假设。`Urban` 的 $p=0.936$，数据对这一条件差异证据很弱。删去 `Urban` 后重新拟合，截距、价格与 `USYes` 系数分别为 $13.03079$、$-0.05448$、$1.19964$。[[工具/ISLR/运行结果/2026-11-27/第3章/3.10/reduced-summary.txt|精简模型的 R 摘要]]
>
> **(f) 样本内拟合。** 全模型与精简模型解释的总离差平方和都约为 23.9%，剩余波动较大。删去 `Urban` 后，$R^2$ 只从 $0.239275$ 降至 $0.239263$，调整 $R^2$ 由 $0.23351$ 升至 $0.23543$，残差标准误由 $2.47249$ 略降至 $2.46940$ 千件。比较两个嵌套模型的 $F=0.00651$、$p=0.936$，加入 `Urban` 带来的样本内改善很小。[[工具/ISLR/运行结果/2026-11-27/第3章/3.10/model-comparison.csv|拟合指标]]、[[工具/ISLR/运行结果/2026-11-27/第3章/3.10/nested-test.txt|嵌套模型检验]]
>
> **(g) 精简模型的 95% 区间。** 用 `confint()` 计算常规系数区间。截距为 $[11.7903,\,14.2713]$，`Price` 为 $[-0.06476,\,-0.04420]$，`USYes` 为 $[0.69152,\,1.70777]$。区间来自同一数据筛选变量后的拟合，未校正选择过程，也没有单独提供样本外误差。[[工具/ISLR/运行结果/2026-11-27/第3章/3.10/reduced-intervals.csv|精简模型的系数区间]]
>
> **(h) 离群与杠杆。** 残差中点附近基本围绕零，Q–Q 图总体接近参考线。样本中外部学生化残差绝对值最大的是第 377 行，约 $2.891$。以绝对值大于 3 作粗略筛查时，没有记录入选。精简模型有三个拟合系数，平均杠杆为 $3/400=0.0075$。以两倍均值作提示阈值，20 行超过 $0.015$。其中第 43 行价格为 24，杠杆值约 $0.04334$，学生化残差约 $-0.535$，是高杠杆候选，但它的响应相对拟合值并不特别异常。第 26 行的 Cook 距离最大，约 $0.0261$。应结合杠杆、残差和数据背景判断观测的影响。[[工具/ISLR/运行结果/2026-11-27/第3章/3.10/diagnostic-values.csv|逐行诊断值]]
>
> ![[附件/习题图/ISLR-3.10-Carseats精简模型诊断.png|Carseats 精简模型的四幅诊断图]]

## 相关概念

- [[04 - 统计学习/概念/一元最小二乘回归|最小二乘回归]]
- [[04 - 统计学习/概念/模型选择|模型选择]]
- [[04 - 统计学习/概念/模型评价|模型评价]]
- [[02 - 数理统计/概念/区间估计|区间估计]]

## 备注

- (a)–(c) 对照 [[附件/books/ISLR.pdf#page=135|印刷 124／PDF 物理 135]]，(d)–(h) 对照 [[附件/books/ISLR.pdf#page=136|印刷 125／PDF 物理 136]]。正文关于[[附件/books/ISLR.pdf#page=94|二元因子的指示编码]]、[[附件/books/ISLR.pdf#page=109|离群与高杠杆]]及 [[附件/books/ISLR.pdf#page=130|Carseats 的 R 示例]]均核对到原页。
- 在 WSL Ubuntu 20.04.6 的 R 4.5.2 中实际运行，数据为 `ISLR2` 1.3-2 中的模拟门店数据，共 400 行、11 列，无缺失。两个模型使用相同观测，无随机抽样。[[工具/ISLR/运行结果/2026-11-27/第3章/3.10/Carseats.csv|数据快照]]、[[工具/ISLR/islr_ch3_auto_carseats.R|运行脚本]]、[[工具/ISLR/运行结果/2026-11-27/第3章/3.10/session-info.txt|运行环境]]、[ISLR2 的 Carseats 数据帮助](https://search.r-project.org/CRAN/refmans/ISLR2/html/Carseats.html)
