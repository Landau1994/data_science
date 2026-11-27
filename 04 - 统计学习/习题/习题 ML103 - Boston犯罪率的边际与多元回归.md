---
title: "习题 ML103：Boston犯罪率的边际与多元回归"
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
source_exercise: "3.15"
source_refs: ["DS013 §3.7 Exercise 15(a)–(d)，印刷128／PDF物理139", "DS013 §3.2.2 全体与部分系数的检验，印刷75–77／PDF物理86–88", "DS013 §3.6.3 lm() 多元模型，印刷114／PDF物理125；§3.6.5 多项式与嵌套检验，印刷117–119／PDF物理128–130", "ISLR2 1.3.2 Boston"]
source_status: verified
solution_status: computationally-checked
created: 2026-11-27
---

# 习题 ML103：Boston犯罪率的边际与多元回归

## 题目

### 英文原题

> [!question] 英文原题
> **15.** This problem involves the `Boston` data set, which we saw in the lab for this chapter. We will now try to predict per capita crime rate using the other variables in this data set. In other words, per capita crime rate is the response, and the other variables are the predictors.
>
> (a) For each predictor, fit a simple linear regression model to predict the response. Describe your results. In which of the models is there a statistically significant association between the predictor and the response? Create some plots to back up your assertions.
>
> (b) Fit a multiple regression model to predict the response using all of the predictors. Describe your results. For which predictors can we reject the null hypothesis $H_0:\beta_j=0$?
>
> (c) How do your results from (a) compare to your results from (b)? Create a plot displaying the univariate regression coefficients from (a) on the $x$-axis, and the multiple regression coefficients from (b) on the $y$-axis. That is, each predictor is displayed as a single point in the plot. Its coefficient in a simple linear regression model is shown on the $x$-axis, and its coefficient estimate in the multiple linear regression model is shown on the $y$-axis.
>
> (d) Is there evidence of non-linear association between any of the predictors and the response? To answer this question, for each predictor $X$, fit a model of the form
>
> $$
> Y=\beta_0+\beta_1X+\beta_2X^2+\beta_3X^3+\epsilon.
> $$

### 中文转述

> [!question] 中文转述
> **15.** 使用本章实验里介绍的 `Boston` 数据集。用该数据集的其他变量预测人均犯罪率（per capita crime rate）。人均犯罪率是响应变量，其余变量是预测变量。
>
> (a) 对每个预测变量分别拟合一个一元线性回归（simple linear regression）模型来预测响应。描述所得结果。哪些模型显示预测变量与响应之间有统计显著的关联？绘图支持你的判断。
>
> (b) 使用全部预测变量拟合一个多元回归（multiple regression）模型来预测响应。描述结果。对于哪些预测变量，可以拒绝原假设（null hypothesis）$H_0:\beta_j=0$？
>
> (c) 比较 (a) 和 (b) 的结果。画一张图，将 (a) 的单变量回归系数放在横轴，将 (b) 的多元回归系数放在纵轴。每个预测变量对应一个点。横坐标是它在一元线性回归模型中的系数，纵坐标是它在多元线性回归模型中的系数估计。
>
> (d) 有证据表明某个预测变量与响应之间存在非线性关联（non-linear association）吗？为回答这个问题，对每个预测变量 $X$ 拟合下列形式的模型：
>
> $$
> Y=\beta_0+\beta_1X+\beta_2X^2+\beta_3X^3+\epsilon.
> $$

## 提示

> [!hint]- 提示 1
> 先对每个变量分别拟合含截距的回归，再在相同样本上拟合含全部预测变量的模型。散点图比较各模型的原尺度斜率。

> [!hint]- 提示 2
> 用嵌套模型 $F$ 检验共同检验二次和三次项。先检查额外的列是否增加设计矩阵的秩，尤其是二元变量 `chas`。

## 解答

> [!success]- 解答
> 在 R 4.5.2 中读取教材包 `ISLR2::Boston`，506 行、13 列。取 `crim` 为响应，拟合包含截距的普通最小二乘（ordinary least squares）模型。以下逐项显著性先用未经校正的双侧 $p<0.05$ 判断，再报告同一组检验中的 Holm 校正。[[工具/ISLR/运行结果/2026-11-27/第2章/2.10/analysis-data.csv|同版 Boston 输入快照]]
>
> **(a) 单变量回归。** 12 个模型中，`chas` 的斜率 $p=0.2094$，其余 11 个变量的斜率 $p$ 均低于 0.05，Holm 校正后也是这 11 个。`rad`、`tax` 的样本 $R^2$ 分别为 0.3913、0.3396，在本题的一元模型中居前。散点图用蓝色显示样本区间内的一元拟合，二元变量 `chas` 只标出两组均值。个别很高的 `crim` 观测和散点的扩散值得结合斜率一起看。
>
> ![[附件/习题图/ISLR-3.15-Boston边际拟合.png|Boston 人均犯罪率对 12 个预测变量的原尺度散点与拟合]]
>
> **(b) 多元回归。** 拟合 `lm(crim ~ ., data = Boston)`。整体检验为 $F_{12,493}=33.52$，R 摘要报告 $p<2.2\times10^{-16}$。训练 $R^2=0.4493$，调整后 $R^2=0.4359$，残差标准误约 6.46。在其他变量都进入模型的条件下，按逐项 0.05 水平拒绝 `zn`、`dis`、`rad`、`medv` 的零斜率假设，Holm 校正后剩 `dis`、`rad`、`medv`。[[工具/ISLR/运行结果/2026-11-27/第3章/3.15/model-and-session.txt|多元模型完整摘要]]
>
> **(c) 两类斜率。** 每个变量的单位保持原样。下表把两类模型的估计和未经校正的 $p$ 值对齐。
>
> | 预测变量 | 单变量斜率 | 单变量 $p$ | 多元斜率 | 多元 $p$ |
> | --- | ---: | ---: | ---: | ---: |
> | `zn` | -0.0739 | $5.51\times10^{-6}$ | 0.0457 | 0.0153 |
> | `indus` | 0.5098 | $1.45\times10^{-21}$ | -0.0584 | 0.4857 |
> | `chas` | -1.8928 | 0.2094 | -0.8254 | 0.4858 |
> | `nox` | 31.2485 | $3.75\times10^{-23}$ | -9.9576 | 0.0604 |
> | `rm` | -2.6841 | $6.35\times10^{-7}$ | 0.6289 | 0.3007 |
> | `age` | 0.1078 | $2.85\times10^{-16}$ | -0.00085 | 0.9623 |
> | `dis` | -1.5509 | $8.52\times10^{-19}$ | -1.0122 | 0.000373 |
> | `rad` | 0.6179 | $2.69\times10^{-56}$ | 0.6125 | $8.59\times10^{-12}$ |
> | `tax` | 0.0297 | $2.36\times10^{-47}$ | -0.00378 | 0.4658 |
> | `ptratio` | 1.1520 | $2.94\times10^{-11}$ | -0.3041 | 0.1034 |
> | `lstat` | 0.5488 | $2.65\times10^{-27}$ | 0.1388 | 0.0674 |
> | `medv` | -0.3632 | $1.17\times10^{-19}$ | -0.2201 | 0.000261 |
>
> 例如 `rad` 的斜率方向和大小都较稳定。`zn`、`nox` 等变量换模型后出现符号变化。单变量斜率总结该变量与响应的边际关联（marginal association），多元斜率总结其余变量固定时的线性关联。预测变量彼此相关，放入同一模型后扣掉的共同变化不同。图的左幅包含全部 12 点，右幅放大 `nox` 之外的 11 点，横纵轴都保持原系数单位。[[工具/ISLR/运行结果/2026-11-27/第3章/3.15/coefficient-comparison.csv|未舍入估计、标准误、$p$ 值和校正]]
>
> ![[附件/习题图/ISLR-3.15-Boston回归系数对照.png|单变量斜率与多元斜率对照]]
>
> **(d) 非线性项。** 对每个变量拟合原尺度的三次模型，用一元线性模型作受限模型。设计矩阵满列秩时以 $F_{2,502}$ 检验 $H_0:\beta_2=\beta_3=0$，考察二次项和三次项的联合贡献。第一幅图的橙色虚线给出对应的三次拟合。
>
> 11 个可检验的变量在未校正 0.05 水平都检出非线性项。对这 11 项做 Holm 校正后，`rad` 和 `lstat` 的校正 $p$ 都约为 0.0522，另外 9 项仍低于 0.05。比如 `medv` 的 RSS 从 31,729.58 降至 21,663.19，$F=116.63$，$p=2.50\times10^{-42}$。`chas` 只有 0 和 1，因此 $X^2=X^3=X$。两种设计矩阵的列空间相同，没有新增自由度，无法作该非线性检验。[[工具/ISLR/运行结果/2026-11-27/第3章/3.15/nonlinearity-tests.csv|各变量完整检验和 RSS]]
>
> 这些是题设数据上的常规线性模型检验。图中一些变量的残差散布随水平变化较大，传统 $t$ 与 $F$ 的解释依赖误差模型。边际曲率也可能与遗漏的变量有关。这里未做留出预测，也未从历史地区数据识别因果效应。

## 相关概念

- [[04 - 统计学习/概念/一元最小二乘回归|一元最小二乘回归]]
- [[04 - 统计学习/概念/预测、推断与决策|预测与推断]]
- [[04 - 统计学习/概念/模型选择|模型选择]]
- [[04 - 统计学习/概念/模型评价|模型评价]]

## 备注

- 已查看 [[附件/books/ISLR.pdf#page=139|§3.7 原题，印刷 128／PDF 物理 139]] 和相邻第 4 章首页。全体及部分斜率检验见 [[附件/books/ISLR.pdf#page=86|§3.2.2，印刷 75–77／PDF 物理 86–88]]，多项式实验见 [[附件/books/ISLR.pdf#page=128|§3.6.5，印刷 117–119／PDF 物理 128–130]]。
- 实际运行使用 WSL Ubuntu 20.04.6、R 4.5.2 和教材配套包 `ISLR2 1.3-2`（R 显示 1.3.2）。回归和绘图均使用全部 506 行，未使用随机抽样。[[工具/ISLR/islr_exercise_3_15.R|R 脚本]]、[[工具/ISLR/运行结果/2026-11-27/第3章/3.15/model-and-session.txt|模型及环境]]
