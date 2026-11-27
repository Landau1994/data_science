---
title: "习题 ML096：Auto数据的一元回归与预测区间"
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
source_exercise: "3.8"
source_refs: ["DS013 §3.7 Exercise 8(a)–(c)，印刷123–124／PDF物理134–135", "DS013 §3.2.2 预测区间与均值置信区间，印刷82–83／PDF物理93–94", "DS013 §3.3.3 图3.9 非线性诊断，印刷93–94／PDF物理104–105", "DS013 §3.6.2 R预测与诊断，印刷113–114／PDF物理124–125", "ISLR2 1.3-2 数据帮助 Auto"]
source_status: verified
solution_status: computationally-checked
created: 2026-11-27
---

# 习题 ML096：Auto数据的一元回归与预测区间

## 题目

### 英文原题

> [!question] 英文原题
> **8.** This question involves the use of simple linear regression on the `Auto` data set.
>
> (a) Use the `lm()` function to perform a simple linear regression with `mpg` as the response and `horsepower` as the predictor. Use the `summary()` function to print the results. Comment on the output. For example:
>
> **i.** Is there a relationship between the predictor and the response?
>
> **ii.** How strong is the relationship between the predictor and the response?
>
> **iii.** Is the relationship between the predictor and the response positive or negative?
>
> **iv.** What is the predicted `mpg` associated with a `horsepower` of 98? What are the associated 95 % confidence and prediction intervals?
>
> (b) Plot the response and the predictor. Use the `abline()` function to display the least squares regression line.
>
> (c) Use the `plot()` function to produce diagnostic plots of the least squares regression fit. Comment on any problems you see with the fit.

### 中文转述

> [!question] 中文转述
> **8.** 本题在 `Auto` 数据集上应用一元线性回归（simple linear regression）。
>
> (a) 用 `lm()` 拟合一元线性回归，以燃油经济性 `mpg`（每加仑英里数）为响应，以马力 `horsepower` 为预测变量。用 `summary()` 打印结果并评论输出。例如回答以下问题。
>
> **i.** 预测变量与响应之间是否存在关联？
>
> **ii.** 预测变量与响应之间的关联有多强？
>
> **iii.** 两者是正关联还是负关联？
>
> **iv.** 马力为 98 的车辆，其 `mpg` 预测值是多少？对应的 95% 置信区间（confidence interval）与预测区间（prediction interval）分别是多少？
>
> (b) 绘制响应与预测变量的散点图。用 `abline()` 画出最小二乘回归直线。
>
> (c) 对最小二乘回归拟合调用 `plot()` 生成诊断图（diagnostic plots）。评论所见的拟合问题。

## 提示

> [!hint]- 提示 1
> 先查看斜率的符号、标准误和检验，再用 $R^2$ 与残差标准误描述样本内拟合。

> [!hint]- 提示 2
> 用同一个 `newdata` 分别计算 `interval = "confidence"` 和 `interval = "prediction"`。检查残差散点的中心是否随拟合值系统变化，再看离散程度和极端观测。

## 解答

> [!success]- 解答
> **(a)(i)–(iii) 一元线性模型。** 用配套包中的 392 条完整观测执行 `lm(mpg ~ horsepower, data = Auto)`。拟合式为
>
> $$
> \widehat{\mathrm{mpg}}=39.9359-0.157845\,\mathrm{horsepower}.
> $$
>
> 斜率标准误为 $0.006446$，$t=-24.489$，双侧 $p=7.03\times10^{-81}$。在通常线性模型推断的假设下，数据给出很强的负线性关联证据。马力多 10 的车辆，拟合的燃油经济性平均约低 $1.58$ mpg。样本内 $R^2=0.6059$，即直线拟合解释了约 60.6% 的 `mpg` 总离差平方和。残差标准误为 $4.906$ mpg，说明预测误差的量级仍可观。[[工具/ISLR/运行结果/2026-11-27/第3章/3.8/model-summary.txt|R 的完整摘要]]
>
> **(a)(iv) 马力 98。** `predict()` 给出的点预测为 $24.467$ mpg。平均响应的 95% 置信区间是 $[23.973,\,24.961]$ mpg，单辆同马力新车的 95% 预测区间是 $[14.809,\,34.125]$ mpg。
>
> 在线性均值正确且误差独立、正态、同方差的模型下，设 $h_0=1/n+(98-\bar{x})^2/\sum_i(x_i-\bar{x})^2$，$s$ 为残差标准误。两种区间都以同一点预测为中心，半宽分别为 $t_{0.975,n-2}s\sqrt{h_0}$ 和 $t_{0.975,n-2}s\sqrt{1+h_0}$。第二式的额外项来自新观测本身的误差。这里的区间按拟合模型计算，名义覆盖依赖模型假设。[[工具/ISLR/运行结果/2026-11-27/第3章/3.8/prediction-at-98.csv|点预测和两类区间]]
>
> **(b) 散点与最小二乘直线。** 用 `abline(auto_simple)` 叠加回归直线，空心点标出马力 98 处的拟合值。散点整体随马力增大而下降，数据云的走势还表现出弯曲。
>
> ![[附件/习题图/ISLR-3.8-Auto一元拟合.png|马力与燃油经济性的散点及拟合直线]]
>
> **(c) 诊断。** 残差对拟合值图的平滑线呈明显 U 形，提示条件均值用直线描述不足。尺度–位置图中，中间拟合值处的残差比两端集中，提示离散程度可能随拟合值而变。Q–Q 图的右尾上翘。第 321、328 行的外部学生化残差约为 $3.509$、$3.150$，值得查看。第 116 行的马力为 230，在样本中杠杆值最高，为 $0.02975$。这些是模型诊断线索，支持审慎解读上述线性模型的检验与区间。[[工具/ISLR/运行结果/2026-11-27/第3章/3.8/diagnostic-values.csv|逐行残差、杠杆与 Cook 距离]]
>
> ![[附件/习题图/ISLR-3.8-Auto一元诊断.png|Auto 一元模型的四幅诊断图]]

## 相关概念

- [[04 - 统计学习/概念/一元最小二乘回归|一元最小二乘回归]]
- [[02 - 数理统计/概念/区间估计|区间估计]]
- [[02 - 数理统计/概念/假设检验|假设检验]]
- [[04 - 统计学习/概念/模型评价|模型评价]]

## 备注

- 原题 (a) 对照 [[附件/books/ISLR.pdf#page=134|印刷 123／PDF 物理 134]]，(b)–(c) 对照 [[附件/books/ISLR.pdf#page=135|印刷 124／PDF 物理 135]]。正文原页说明[[附件/books/ISLR.pdf#page=93|均值置信区间与预测区间]]、[[附件/books/ISLR.pdf#page=104|Auto 的残差非线性]]与[[附件/books/ISLR.pdf#page=124|R 中的预测与诊断]]。
- 在 WSL Ubuntu 20.04.6 的 R 4.5.2 中实际运行。`ISLR2` 1.3-2 的 `Auto` 包含 392 条完整记录，和第 2.9 题已核对一致的官网数据相同。行号按清理后数据计。此处使用全部观测拟合。[[04 - 统计学习/习题/习题 ML087 - Auto数据的缺失处理与探索|第 2.9 题数据核验]]、[[工具/ISLR/islr_ch3_auto_carseats.R|运行脚本]]、[[工具/ISLR/运行结果/2026-11-27/第3章/3.8/session-info.txt|运行环境]]、[ISLR2 的 Auto 数据帮助](https://search.r-project.org/CRAN/refmans/ISLR2/html/Auto.html)
