---
title: "习题 ML088：Boston住房数据的探索"
topic: statistical-learning
topic_label: 统计学习
difficulty: beginner
status: not-started
tags:
  - exercise
  - statistical-learning
source: "[[00 - 首页/教材归档/DS013 - Introduction to Statistical Learning R|ISLR（DS013）]]"
source_id: DS013
source_chapter: 2
source_exercise: "2.10"
source_refs: ["DS013 §2.4 Exercise 10(a)–(h)，印刷57/PDF物理68", "DS013 §2.3.5，散点图矩阵与数值摘要，印刷51–52/PDF物理62–63", "ISLR2 1.3.2 数据帮助 Boston"]
source_status: verified
solution_status: computationally-checked
created: 2026-11-27
---

# 习题 ML088：Boston住房数据的探索

## 题目

### 英文原题

> [!question] 英文原题
> **10.** This exercise involves the `Boston` housing data set.
>
> (a) To begin, load in the `Boston` data set. The `Boston` data set is part of the `ISLR2` *library*.
>
> ```text
> > library(ISLR2)
> ```
>
> Now the data set is contained in the object `Boston`.
>
> ```text
> > Boston
> ```
>
> Read about the data set:
>
> ```text
> > ?Boston
> ```
>
> How many rows are in this data set? How many columns? What do the rows and columns represent?
>
> (b) Make some pairwise scatterplots of the predictors (columns) in this data set. Describe your findings.
>
> (c) Are any of the predictors associated with per capita crime rate? If so, explain the relationship.
>
> (d) Do any of the census tracts of Boston appear to have particularly high crime rates? Tax rates? Pupil-teacher ratios? Comment on the range of each predictor.
>
> (e) How many of the census tracts in this data set bound the Charles river?
>
> (f) What is the median pupil-teacher ratio among the towns in this data set?
>
> (g) Which census tract of Boston has lowest median value of owner-occupied homes? What are the values of the other predictors for that census tract, and how do those values compare to the overall ranges for those predictors? Comment on your findings.
>
> (h) In this data set, how many of the census tracts average more than seven rooms per dwelling? More than eight rooms per dwelling? Comment on the census tracts that average more than eight rooms per dwelling.

### 中文转述

> [!question] 中文转述
> **10.** 本题使用波士顿住房（`Boston` housing）数据集。
>
> (a) 首先载入 `Boston` 数据集。该数据集包含在 `ISLR2` 库中。
>
> ```text
> > library(ISLR2)
> ```
>
> 数据现在位于对象 `Boston` 中。
>
> ```text
> > Boston
> ```
>
> 查看数据集的说明。
>
> ```text
> > ?Boston
> ```
>
> 数据集有多少行、多少列？行和列各代表什么？
>
> (b) 对数据集中的一些预测变量（数据列）绘制两两散点图（pairwise scatterplot），描述图中的发现。
>
> (c) 有哪些预测变量与人均犯罪率（per capita crime rate）有关吗？如有，请描述这种关系。
>
> (d) 波士顿有些人口普查区（census tract）的犯罪率显得特别高吗？税率呢？学生与教师之比呢？评论各预测变量的取值范围。
>
> (e) 数据集中有多少个人口普查区与查尔斯河接壤？
>
> (f) 数据集中各城镇学生与教师之比的中位数是多少？
>
> (g) 波士顿哪个人口普查区的业主自住住房中位价值（median value of owner-occupied homes）最低？这个普查区的其他预测变量分别取什么值？如何与这些变量在整个数据集中的取值范围比较？评论所得发现。
>
> (h) 数据集中有多少个人口普查区的平均每套住房房间数超过 7？超过 8 的有多少？评论平均超过 8 间的普查区。

## 提示

> [!hint]- 提示 1
> 先核对数据帮助里的观察单位、字段含义和单位。图中可以对偏斜的人均犯罪率取 `log1p`，同时用原尺度计算题目要求的范围。

> [!hint]- 提示 2
> 找最低房价时筛选所有等于最小值的行，避免只得到并列行中的第一个。区分房间数阈值的严格大于与大于等于。

## 解答

> [!success]- 解答
> **(a)** 用 R 载入 `ISLR2` 1.3.2 的 `Boston`，数据为 506 行、13 列，无缺失值。题面以人口普查区为观察单位，包帮助概括为波士顿郊区的住房数据，其中一些变量定义在城镇层级。下文的编号均为数据表从 1 开始的行位置。[[工具/ISLR/运行结果/2026-11-27/第2章/2.10/data-help.txt|包内数据帮助]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.10/analysis-data.csv|逐行输入快照]]
>
> 13 列为 `crim`（人均犯罪率）、`zn`（划为超过 25,000 平方英尺地块的住宅用地比例）、`indus`（非零售商业用地比例）、`chas`（与查尔斯河接壤的指示变量）、`nox`（氮氧化物浓度，千万分比）、`rm`（每套住房的平均房间数）、`age`（1940 年以前建成的业主自住住房比例）、`dis`（到五个波士顿就业中心距离的加权均值）、`rad`（放射状公路可达性指数）、`tax`（以每 10,000 美元房产全值计的税率）、`ptratio`（学生与教师人数之比）、`lstat`（来源以社会地位标签定义的人口百分比）、`medv`（业主自住住房的中位价值，单位为千美元）。
>
> **(b)** 散点图矩阵中，`dis` 越大，`nox` 总体越低，样本相关约为 $-0.769$，关系带有弯曲。平均房间数 `rm` 与 `medv` 正关联，样本相关约为 $0.695$。当 `lstat` 较大时，`medv` 多落在较低位置，两者样本相关约为 $-0.738$。同一 `rm` 的房价仍有较大差异，`medv=50` 处还有 16 个观测。
>
> ![[附件/习题图/ISLR-2.10-Boston散点图矩阵.png|Boston 五列的两两散点图]]
>
> **(c)** 用全表计算各列与 `crim` 的边际关联，并对右偏的犯罪率以 $\log(1+\mathrm{crim})$ 作图。原尺度的 Pearson 相关中，`rad`、`tax`、`lstat` 分别为 $0.626$、$0.583$、$0.456$，`medv`、`dis` 分别为 $-0.388$、$-0.380$。图上，高值常聚在 `rad=24` 与 `tax=666` 的组别，最高税率处也有低犯罪率观测。用 Spearman 秩相关衡量单调关联时，`nox` 约为 $0.821$，`dis` 为 $-0.745$。相关系数描述该样本，不足以识别变量的因果效应。[[工具/ISLR/运行结果/2026-11-27/第2章/2.10/crime-associations.csv|完整相关系数]]
>
> ![[附件/习题图/ISLR-2.10-Boston犯罪率关联.png|Boston 人均犯罪率与四个变量的关联]]
>
> **(d)** 第 381 行 `crim=88.9762`，远高于该列中位数 $0.25651$ 和第 95 百分位数 $15.78915$。最高 `tax=711` 出现 5 次，中位数为 $330$，第 95 百分位数为 $666$。最高 `ptratio=22.0` 出现 2 次，较中位数 $19.05$ 高，但与第 95 百分位数 $21.0$ 相差较小。所有列的范围见 (g) 的对照表，`chas` 的 0 和 1 是类别编码。[[工具/ISLR/运行结果/2026-11-27/第2章/2.10/column-summary.csv|逐列摘要]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.10/maxima.csv|三项最高值的全部对应行]]
>
> **(e)** `chas=1` 的观测为 35 行。
>
> **(f)** 按数据表逐行计算的 `ptratio` 中位数为 $19.05$。若同一城镇对应多行，这一结果仍按行计权。
>
> **(g)** `medv` 的最小值为 $5$，即 5,000 美元，在第 399 和 406 两行并列。所有字段的对比如下。
>
> | 字段 | 全表范围 | 第 399 行 | 第 406 行 |
> | --- | --- | ---: | ---: |
> | `crim` | 0.00632–88.9762 | 38.3518 | 67.9208 |
> | `zn` | 0–100 | 0 | 0 |
> | `indus` | 0.46–27.74 | 18.1 | 18.1 |
> | `chas` | 0、1 | 0 | 0 |
> | `nox` | 0.385–0.871 | 0.693 | 0.693 |
> | `rm` | 3.561–8.780 | 5.453 | 5.683 |
> | `age` | 2.9–100 | 100 | 100 |
> | `dis` | 1.1296–12.1265 | 1.4896 | 1.4254 |
> | `rad` | 1–24 | 24 | 24 |
> | `tax` | 187–711 | 666 | 666 |
> | `ptratio` | 12.6–22.0 | 20.2 | 20.2 |
> | `lstat` | 1.73–37.97 | 30.59 | 22.98 |
> | `medv` | 5–50 | 5 | 5 |
>
> 两行的犯罪率均超过全表第 95 百分位数，`age` 和 `rad` 均达到各自最大值，`dis` 靠近最小值，平均房间数低于全表中位数 $6.2085$。[[工具/ISLR/运行结果/2026-11-27/第2章/2.10/min-home-value.csv|两条并列记录]]
>
> **(h)** `rm>7` 的有 64 行，其中 `rm>8` 的有 13 行。后一组的 `medv` 中位数为 $48.3$（千美元），全表为 $21.2$，且这 13 行中有 5 行达到样本最高房价 $50$。这一组仍有差异。例如第 365 行平均 $8.780$ 间，房价为 $21.9$，税率为 $666$。[[工具/ISLR/运行结果/2026-11-27/第2章/2.10/rooms-over-8.csv|超过 8 间的全部观测]]

## 相关概念

- [[04 - 统计学习/概念/统计学习|统计学习]]
- [[04 - 统计学习/概念/预测、推断与决策|预测、推断与决策]]
- [[09 - 数据计算与可复现性/概念/可复现分析|可复现分析]]

## 备注

- (a)–(h) 对照 [[附件/books/ISLR.pdf#page=68|印刷 57／PDF 物理 68]]。图形与数值摘要参见 [[附件/books/ISLR.pdf#page=62|§2.3.5，印刷 51–52／PDF 物理 62–63]]。
- 这是历史地区层级数据，字段 `lstat` 沿用该来源的社会经济分类，只用于复现原题。地区相关系数不足以评价个人，本文也未将历史数值外推至当代住房或犯罪。数据版本为教材指定的 `ISLR2`。[ISLR2 数据包](https://cran.r-project.org/package=ISLR2)
- 全部分析在 WSL Ubuntu 20.04.6 的 R 4.5.2 中实际运行。这一题是描述性探索，使用全部记录，未随机抽样或划分训练集。[[工具/ISLR/islr_ch2_auto_boston.R|执行脚本]]、[[工具/ISLR/运行结果/2026-11-27/第2章/auto-boston-session.txt|运行环境]]
