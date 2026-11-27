---
title: "习题 ML097：Auto数据的多元回归与模型扩展"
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
source_exercise: "3.9"
source_refs: ["DS013 §3.7 Exercise 9(a)–(f)，印刷124／PDF物理135", "DS013 §3.3.3 残差、异常观测与杠杆，印刷93–94、98–99／PDF物理104–105、109–110", "DS013 §3.6.3–3.6.5 R多元回归、交互与变换，印刷114–119／PDF物理125–130", "ISLR2 1.3-2 数据帮助 Auto"]
source_status: verified
solution_status: computationally-checked
created: 2026-11-27
---

# 习题 ML097：Auto数据的多元回归与模型扩展

## 题目

### 英文原题

> [!question] 英文原题
> **9.** This question involves the use of multiple linear regression on the `Auto` data set.
>
> (a) Produce a scatterplot matrix which includes all of the variables in the data set.
>
> (b) Compute the matrix of correlations between the variables using the function `cor()`. You will need to exclude the `name` variable, which is qualitative.
>
> (c) Use the `lm()` function to perform a multiple linear regression with `mpg` as the response and all other variables except `name` as the predictors. Use the `summary()` function to print the results. Comment on the output. For instance:
>
> **i.** Is there a relationship between the predictors and the response?
>
> **ii.** Which predictors appear to have a statistically significant relationship to the response?
>
> **iii.** What does the coefficient for the `year` variable suggest?
>
> (d) Use the `plot()` function to produce diagnostic plots of the linear regression fit. Comment on any problems you see with the fit. Do the residual plots suggest any unusually large outliers? Does the leverage plot identify any observations with unusually high leverage?
>
> (e) Use the `*` and `:` symbols to fit linear regression models with interaction effects. Do any interactions appear to be statistically significant?
>
> (f) Try a few different transformations of the variables, such as $\log(X)$, $\sqrt{X}$, $X^2$. Comment on your findings.

### 中文转述

> [!question] 中文转述
> **9.** 本题在 `Auto` 数据集上应用多元线性回归（multiple linear regression）。
>
> (a) 绘制包含数据集中全部变量的散点图矩阵（scatterplot matrix）。
>
> (b) 用 `cor()` 计算变量之间的相关系数矩阵（correlation matrix）。需要排除定性变量 `name`。
>
> (c) 使用 `lm()` 拟合多元线性回归，以 `mpg` 为响应，除 `name` 外的其他变量均为预测变量。用 `summary()` 打印结果并评论输出。例如回答以下问题。
>
> **i.** 预测变量整体与响应之间是否存在关联？
>
> **ii.** 哪些预测变量似乎与响应存在统计显著的关联？
>
> **iii.** `year` 的系数说明什么？
>
> (d) 对线性回归拟合调用 `plot()`，画出诊断图并评论发现的拟合问题。残差图是否显示异常大的离群点（outliers）？杠杆图（leverage plot）是否显示异常高杠杆的观测？
>
> (e) 使用 `*` 和 `:` 拟合带交互效应（interaction effects）的线性回归。是否有交互项看起来具备统计显著性？
>
> (f) 对变量试做几种不同变换，例如 $\log(X)$、$\sqrt{X}$ 和 $X^2$。评论所得结果。

## 提示

> [!hint]- 提示 1
> 散点矩阵可以把车型名称摆在类别位置上，相关系数则只按题意计算去掉 `name` 后的列。先看全模型的总体 $F$ 检验，再看各系数的条件检验。

> [!hint]- 提示 2
> `x*z` 展开为两个主效应和一个乘积交互项，`x:z` 只写交互项。保留主效应并逐次加入一个交互，用部分 $F$ 检验与同一个基准模型比较。平方项用 `I(x^2)`。

## 解答

> [!success]- 解答
> **(a) 散点图矩阵。** 对配套包中的 392 条完整记录画出全部九列。把 `name` 转为无序因子，每个因子水平分配一个绘图坐标，轴上的序号没有距离意义。`mpg` 与重量、排量、马力的散点趋势向下。重量与排量、排量与缸数的散点呈明显正关联。
>
> ![[附件/习题图/ISLR-3.9-Auto全变量散点矩阵.png|Auto 九个变量的散点图矩阵]]
>
> **(b) Pearson 相关。** 排除 `name`，对八列原始数值编码调用 `cor()`。`mpg` 与重量、排量、马力的相关系数分别为 $-0.8322$、$-0.8051$、$-0.7784$。排量与缸数的相关为 $0.9508$，排量与重量为 $0.9330$，说明几个机械指标所含信息高度重合。产地 `origin` 的 1、2、3 对应美国、欧洲、日本。其相关系数依赖这套编码，不能解释为定量梯度。[[工具/ISLR/运行结果/2026-11-27/第3章/3.9/correlation-matrix.csv|完整八列相关矩阵]]
>
> **(c)(i)–(iii) 主效应模型。** 按题意将 `name` 去掉，保留其余七个预测变量。全模型的总体 $F_{7,384}=252.43$、$p=2.04\times10^{-139}$，样本内 $R^2=0.8215$，残差标准误约为 $3.328$ mpg。在通常线性模型假设下，有明显证据表明至少一个斜率不为零。各斜率的名义双侧检验如下。
>
> | 变量 | 系数估计 | $p$ 值 |
> | --- | ---: | ---: |
> | `cylinders` | $-0.4934$ | $0.128$ |
> | `displacement` | $0.01990$ | $0.00844$ |
> | `horsepower` | $-0.01695$ | $0.220$ |
> | `weight` | $-0.006474$ | $7.87\times10^{-21}$ |
> | `acceleration` | $0.08058$ | $0.415$ |
> | `year` | $0.7508$ | $3.06\times10^{-39}$ |
> | `origin` | $1.426$ | $4.67\times10^{-7}$ |
>
> 在未校正的 0.05 水平，显著项是排量、重量、车型年份与原编码产地。其他字段固定时，车型年份晚一年所对应的拟合 `mpg` 平均高约 $0.751$。排量与 `mpg` 的边际相关为负，但系数在控制其他字段后为正，反映两种比较条件不同。产地仍按教材数据中的数值编码拟合；这相当于限制两个相邻编码具有相同的拟合差，若研究各产地本身的组别差异，可改用因子模型。[[工具/ISLR/运行结果/2026-11-27/第3章/3.9/model-summary.txt|R 的完整摘要]]
>
> **(d) 残差与杠杆。** 残差平滑线仍有弯曲，高拟合值附近能见到较大的正残差。Q–Q 图右尾明显偏离参考线。以外部学生化残差绝对值大于 3 作筛查，第 243、321、324、325 行入选，其中第 321 行约为 $4.030$。第 14 行的杠杆值约 $0.1899$，远高于平均杠杆 $8/392\approx0.0204$，其学生化残差约 $-1.633$。它在排量很大的同时，重量低于同为 455 排量的多条观测。高杠杆与大残差反映不同性质。[[工具/ISLR/运行结果/2026-11-27/第3章/3.9/diagnostic-values.csv|逐行诊断值]]
>
> ![[附件/习题图/ISLR-3.9-Auto多元诊断.png|Auto 多元主效应模型的四幅诊断图]]
>
> **(e) 交互项。** 从同一个七变量主效应模型出发，用 `weight * year`、`horsepower:weight`、`displacement:year` 分别建立三个模型，保持各主效应。部分 $F$ 检验的分母自由度为 383。
>
> | 加入的交互项 | 部分 $F$ | 名义 $p$ 值 | 三次检验的 Holm 校正 $p$ 值 |
> | --- | ---: | ---: | ---: |
> | 重量 × 年份 | $64.03$ | $1.47\times10^{-14}$ | $2.95\times10^{-14}$ |
> | 马力 × 重量 | $111.88$ | $4.12\times10^{-23}$ | $1.24\times10^{-22}$ |
> | 排量 × 年份 | $48.83$ | $1.25\times10^{-11}$ | $1.25\times10^{-11}$ |
>
> 三项在本次候选比较中都很显著。以马力与重量为例，乘积项表示固定其他变量时，马力斜率随重量改变。这里是基于同一批样本的探索性比较，线性模型诊断提示仍需检查其形式与误差假设。[[工具/ISLR/运行结果/2026-11-27/第3章/3.9/interaction-comparison.csv|三个实际拟合与检验]]
>
> **(f) 变换。** 其他变量保持相同。分别用 $\log(\mathrm{horsepower})$ 或 $\sqrt{\mathrm{horsepower}}$ 替代原马力项，以及按层级原则在原马力项之外添加 $\mathrm{horsepower}^2$。比较在同一响应尺度和观测集上的样本内指标。
>
> | 马力项 | RSS | 调整 $R^2$ | AIC |
> | --- | ---: | ---: | ---: |
> | 一次项 | $4252.21$ | $0.8182$ | $2064.95$ |
> | 对数项 | $3883.39$ | $0.8340$ | $2029.38$ |
> | 平方根项 | $4124.11$ | $0.8237$ | $2052.96$ |
> | 一次项和平方项 | $3448.37$ | $0.8522$ | $1984.81$ |
>
> 这四种设定中，含平方项的拟合 RSS 与 AIC 最小。对基准模型与添加马力平方项的嵌套比较，部分 $F_{1,383}=89.28$，$p=3.47\times10^{-19}$。对数和平方根是非嵌套替换，表中用 AIC 和拟合指标比较。改善这些样本内指标对于新车预测的意义仍需样本外评价。[[工具/ISLR/运行结果/2026-11-27/第3章/3.9/transformation-comparison.csv|变换比较表]]、[[工具/ISLR/运行结果/2026-11-27/第3章/3.9/quadratic-nested-test.txt|二次项的嵌套检验]]

## 相关概念

- [[04 - 统计学习/概念/一元最小二乘回归|最小二乘回归]]
- [[04 - 统计学习/概念/模型选择|模型选择]]
- [[04 - 统计学习/概念/模型评价|模型评价]]
- [[02 - 数理统计/概念/假设检验|假设检验]]

## 备注

- (a)–(f) 逐项对照 [[附件/books/ISLR.pdf#page=135|印刷 124／PDF 物理 135]]。参考正文[[附件/books/ISLR.pdf#page=104|残差非线性诊断]]、[[附件/books/ISLR.pdf#page=109|离群与高杠杆]]、[[附件/books/ISLR.pdf#page=125|R 中的多元回归、交互与变换]]。
- 实际运行用 WSL Ubuntu 20.04.6、R 4.5.2、`ISLR2` 1.3-2。使用配套包的全部 392 条完整观测，行号按该包中清理后的数据排列，无随机抽样。[[04 - 统计学习/习题/习题 ML087 - Auto数据的缺失处理与探索|第 2.9 题数据核验]]、[[工具/ISLR/islr_ch3_auto_carseats.R|运行脚本]]、[[工具/ISLR/运行结果/2026-11-27/第3章/3.9/session-info.txt|运行环境]]、[ISLR2 的 Auto 数据帮助](https://search.r-project.org/CRAN/refmans/ISLR2/html/Auto.html)
