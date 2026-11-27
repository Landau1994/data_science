---
title: "习题 ML087：Auto数据的缺失处理与探索"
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
source_exercise: "2.9"
source_refs: ["DS013 §2.4 Exercise 9(a)–(f)，印刷56–57/PDF物理67–68", "DS013 §2.3.4–2.3.5，Auto 数据导入、缺失处理与图形摘要，印刷48–52/PDF物理59–63", "ISLR2 1.3.2 数据帮助 Auto"]
source_status: verified
solution_status: computationally-checked
created: 2026-11-27
---

# 习题 ML087：Auto数据的缺失处理与探索

## 题目

### 英文原题

> [!question] 英文原题
> **9.** This exercise involves the `Auto` data set studied in the lab. Make sure that the missing values have been removed from the data.
>
> (a) Which of the predictors are quantitative, and which are qualitative?
>
> (b) What is the *range* of each quantitative predictor? You can answer this using the `range()` function.
>
> (c) What is the mean and standard deviation of each quantitative predictor?
>
> (d) Now remove the 10th through 85th observations. What is the range, mean, and standard deviation of each predictor in the subset of the data that remains?
>
> (e) Using the full data set, investigate the predictors graphically, using scatterplots or other tools of your choice. Create some plots highlighting the relationships among the predictors. Comment on your findings.
>
> (f) Suppose that we wish to predict gas mileage (`mpg`) on the basis of the other variables. Do your plots suggest that any of the other variables might be useful in predicting `mpg`? Justify your answer.

### 中文转述

> [!question] 中文转述
> **9.** 本题使用实验中学习过的 `Auto` 数据集。请确保已从数据中移除缺失值。
>
> (a) 哪些预测变量（predictor）是定量变量（quantitative variable），哪些是定性变量（qualitative variable）？
>
> (b) 每个定量预测变量的取值范围（range）是什么？可用 `range()` 函数作答。
>
> (c) 每个定量预测变量的均值和标准差（standard deviation）是多少？
>
> (d) 现在删除第 10 至第 85 个观测。剩余数据中各预测变量的取值范围、均值和标准差是多少？
>
> (e) 使用完整数据集，以散点图（scatterplot）或自选的其他图形工具研究预测变量，画几张图突出变量之间的关系，并评论图中的发现。
>
> (f) 假设希望用其他变量预测燃油经济性（gas mileage，`mpg`）。根据图形，有哪些其他变量可能对预测 `mpg` 有用？说明理由。

## 提示

> [!hint]- 提示 1
> 按实验的方法把问号读作缺失，再删除含缺失的行。区分变量的储存类型与实际含义，例如数字编码的产地仍是类别。

> [!hint]- 提示 2
> 第 10 到第 85 行是完整案例数据的行位置，两端都要删。先画解释变量彼此之间的图，再单独考察哪些关系与 `mpg` 的预测有关。

## 解答

> [!success]- 解答
> 用 `read.csv(..., na.strings = "?")` 读取教材官网的 `Auto.csv`，再用 `na.omit()` 删除任意字段缺失的观测。原始 397 行中，第 33、127、331、337、355 行的 `horsepower` 缺失，余 392 行。清理结果与 `ISLR2::Auto` 按行逐列核对一致。[[工具/ISLR/运行结果/2026-11-27/第2章/2.9/Auto.csv|官网输入快照]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.9/analysis-data.csv|分析数据与原始行位置]]
>
> **(a)** `mpg` 是定量响应。定量预测变量为 `cylinders`（缸数）、`displacement`（发动机排量）、`horsepower`（马力）、`weight`（重量）、`acceleration`（从静止加速到每小时 60 英里的用时）和 `year`（车型年份，后两位）。其中缸数是离散计数，做分组或允许缸数效应为非线性时也可转为因子。定性预测变量是数字编码的产地 `origin`（1 美国、2 欧洲、3 日本）和车型名 `name`。车型名类别较多，作为预测特征使用时还需处理未见过的车型。
>
> **(b)–(d)** 用 `range()` 所对应的最小值、最大值定义范围，标准差用样本公式（分母为 $n-1$）。(d) 在 392 行的完整案例表里删除位置 10 到 85，包括两端，共删 76 行，保留 316 行。
>
> | 预测变量 | 完整范围 | 完整均值 | 完整标准差 | 删行后范围 | 删行后均值 | 删行后标准差 |
> | --- | --- | ---: | ---: | --- | ---: | ---: |
> | `cylinders` | 3–8 | 5.472 | 1.706 | 3–8 | 5.373 | 1.654 |
> | `displacement` | 68–455 | 194.412 | 104.644 | 68–455 | 187.241 | 99.678 |
> | `horsepower` | 46–230 | 104.469 | 38.491 | 46–230 | 100.722 | 35.709 |
> | `weight` | 1613–5140 | 2977.584 | 849.403 | 1649–4997 | 2935.972 | 811.300 |
> | `acceleration` | 8–24.8 | 15.541 | 2.759 | 8.5–24.8 | 15.727 | 2.694 |
> | `year` | 70–82 | 75.980 | 3.684 | 70–82 | 77.146 | 3.106 |
>
> 对定性预测变量按类别总结。美国、欧洲、日本在完整表中依次为 245、68、79 行，删行后依次为 194、54、68 行。车型名的不同取值数分别为 301 和 249。作为响应的 `mpg` 也列于结果表中，便于复核。[[工具/ISLR/运行结果/2026-11-27/第2章/2.9/full-summary.csv|全数据数值摘要]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.9/trimmed-summary.csv|删行后数值摘要]]
>
> **(e)** 排量与马力明显正关联，较重的车往往马力也较大。按车型年份观察，后期样本总体偏轻，各年份内的重量仍有较大差异。按产地画箱线图，美国车型的重量中位数高于欧洲、日本车型，有部分重叠。图中的有色曲线为局部平滑，显示这些样本中的趋势。
>
> ![[附件/习题图/ISLR-2.9-Auto预测变量.png|Auto 预测变量散点图和分组箱线图]]
>
> **(f)** 重量与 `mpg` 的负关联明显，马力也呈负关联，车型年份则呈正关联。样本 Pearson 相关系数依次约为 $-0.832$、$-0.778$ 和 $0.581$。排量的相关约为 $-0.805$，也值得作为候选。美国、欧洲、日本车型的 `mpg` 中位数依次约为 $18.5$、$26.0$、$31.6$，产地可以作为分类预测变量。由于马力、重量、排量彼此相关，还需用验证数据判断把它们一起纳入时是否改善预测。
>
> ![[附件/习题图/ISLR-2.9-Auto燃油经济性.png|与 Auto 燃油经济性有关的预测变量]]

## 相关概念

- [[04 - 统计学习/概念/统计学习|统计学习]]
- [[04 - 统计学习/概念/预测、推断与决策|预测、推断与决策]]
- [[04 - 统计学习/概念/监督学习|监督学习]]
- [[09 - 数据计算与可复现性/概念/可复现分析|可复现分析]]

## 备注

- (a)–(e) 对照 [[附件/books/ISLR.pdf#page=67|印刷 56／PDF 物理 67]]，(f) 对照 [[附件/books/ISLR.pdf#page=68|印刷 57／PDF 物理 68]]。数据读取、删除缺失及分类绘图的相关原页见 [[附件/books/ISLR.pdf#page=59|§2.3.4–2.3.5，印刷 48–52／PDF 物理 59–63]]。
- 配套包的 `Auto` 数据帮助将缸数范围写为 4–8，官网数据、包内数据与教材印刷 51 页的实测摘要均为 3–8。这里按实测统计。[教材第二版资料页](https://www.statlearning.com/resources-second-edition)、[ISLR2 数据包](https://cran.r-project.org/package=ISLR2)
- 用 WSL Ubuntu 20.04.6 的 R 4.5.2 完成全部统计和作图，另用 Python 从官网 CSV 核对缺失行、删行摘要与相关系数。本题使用全量数据做探索，记录中的关联限于该样本。[[工具/ISLR/islr_ch2_auto_boston.R|执行脚本]]、[[工具/ISLR/运行结果/2026-11-27/第2章/auto-boston-session.txt|版本与输入摘要]]
