---
title: "统计学习导论：R 应用（An Introduction to Statistical Learning: with Applications in R）"
tags:
  - source
  - exercise-archive
  - reading-ledger
status: not-started
source_id: DS013
source_kind: book
archive_status: in-progress
archived_chapters: [2, 6]
partially_archived_chapters: []
archived_exercise_count: 21
source_status: partially-verified
author: ["Gareth James","Daniela Witten","Trevor Hastie","Robert Tibshirani"]
year: null
edition: "R 版第二版；扉页图像注明 2023-06-21 更正印刷；原出版年待核定"
location: "附件/books/ISLR.pdf"
url: "https://www.statlearning.com/"
pdf_pages: 615
checked: 2026-11-27
updated: 2026-11-27
created: 2026-10-24
---

# 统计学习导论：R 应用（An Introduction to Statistical Learning: with Applications in R）

## 文献信息

- 来源编号：DS013。
- 作者：Gareth James、Daniela Witten、Trevor Hastie、Robert Tibshirani。
- 版本：R 版第二版；扉页图像注明 2023-06-21 更正印刷；原出版年待核定。
- 本地文件：[[附件/books/ISLR.pdf|打开 PDF]]；物理页数 615。
- 官方参考入口沿用书目说明。下列核对以本地文件为依据。[作者／课程书页](https://www.statlearning.com/)

## 内容范围

前言强调统计学习的应用与方法理解，配套实验使用 R。目录涵盖回归、分类、重采样、模型选择、非线性方法、树、支持向量机、深度学习、生存分析、无监督学习与多重检验。可补充 UDL 之外的统计学习模型比较与数据分析。

## 已核对位置

PDF 物理页从文件第一面起按 1 计数；下表区分印刷页码与物理页。没有显示页码的页面明确注明，未据此假定整书固定偏移。

| 内容 | 印刷页 | PDF 物理页 |
| --- | --- | --- |
| 扉页：作者、R 版第二版与图像中的更正印刷日期 | 未印页码 | 1 |
| 前言：读者定位与 R 实验说明 | vii–viii（首面未显页码） | 3–4 |
| 目录 | ix–xv（首面未显页码） | 5–11 |
| 第 1 章起始页 | 1（本页未显页码） | 12 |
| 第 1 章末尾与第 2 章开头的分界 | 13–15（第 2 章首面未显页码） | 24–26 |
| §2.1.1–2.1.5：预测、推断、估计方法、监督与无监督学习及响应类型 | 17–29 | 28–40 |
| §2.2.1–2.2.3：误差、偏差与方差、贝叶斯分类器及 K 近邻 | 29–41 | 40–52 |
| §2.3.4–2.3.5：导入数据、缺失处理、散点图矩阵和数值摘要 | 48–52 | 59–63 |
| §2.4 全部编号题目页面：概念题 1–7，应用题 8–10 | 52–57 | 63–68 |
| §6.1.1–6.1.3：算法 6.1–6.3、候选子集及训练与测试误差的比较 | 227–233 | 238–244 |
| §6.2.1 岭回归定义、截距与尺度；§6.2.2 Lasso 定义及约束形式 | 237–239、241–243 | 248–250、252–254 |
| 式 (6.12)–(6.15)：单位设计下岭解与软阈值 | 247–248 | 258–259 |
| §6.4 高维定义、最小二乘风险及解释与评价边界（未列页未作核对声明） | 262–264、266–267 | 273–275、277–278 |
| §6.5.2：`glmnet` 的 `alpha=0/1` 端点约定 | 275 | 286 |
| §6.6 全部编号题目页面：概念题 1–7，应用题 8–11 | 283–288 | 294–299 |

### 概念正文核对入口

以下笔记逐项记录实际读过的定义或应用位置；书目核对、局部正文核对、独立推导与个人学习状态分别维护。

- [[02 - 数理统计/概念/重采样#来源与证明状态|重采样的核对位置与证明边界]]
- [[04 - 统计学习/概念/模型选择#来源与证明状态|模型选择的核对位置与证明边界]]
- [[04 - 统计学习/概念/统计学习#来源与证明状态|统计学习的核对位置与证明边界]]

## 关键术语

- [[04 - 统计学习/概念/统计学习|统计学习]]（statistical learning）。
- [[02 - 数理统计/概念/重采样|重采样]]（resampling）。
- [[04 - 统计学习/概念/模型选择|模型选择]]（model selection）。
- [[04 - 统计学习/概念/岭回归|岭回归]]（ridge regression）。
- [[04 - 统计学习/概念/Lasso回归|Lasso回归]]（least absolute shrinkage and selection operator）。
- [[04 - 统计学习/概念/高维回归|高维回归]]（high-dimensional regression）。
- [[04 - 统计学习/概念/弹性网络|弹性网络]]（elastic net）：本书仅核对软件参数端点；正式定义与补充题依据 ESL，不能归作本书原题。
- R 实验（R lab）：资料使用用语，保留原词，不建立学科概念占位。

## 学习与归档

第 1 章“导论”（Introduction）无章末编号习题。第 2 章 §2.4 是本书第一组编号习题。全书归档为 `in-progress`，个人学习为 `not-started`。

### 第 2 章归档对账

第 2 章“统计学习”（Statistical Learning）已完成习题归档。原页有序题号为 2.1–2.10，预期 10、实际 10，缺失、重复、多余、无法解析均为 0。英文题面和中文转述保留了全部字母分题、2.7 的训练表及 2.8(c) 的六个子项。

| 原书题号 | 库内笔记 | 印刷页 | PDF 物理页 |
| --- | --- | --- | --- |
| 2.1 | [[04 - 统计学习/习题/习题 ML079 - 模型灵活度与泛化表现\|ML079]] | 52 | 63 |
| 2.2 | [[04 - 统计学习/习题/习题 ML080 - 区分回归分类与推断预测\|ML080]] | 52–53 | 63–64 |
| 2.3 | [[04 - 统计学习/习题/习题 ML081 - 偏差方差分解的五条曲线\|ML081]] | 53 | 64 |
| 2.4 | [[04 - 统计学习/习题/习题 ML082 - 分类回归与聚类的应用\|ML082]] | 53 | 64 |
| 2.5 | [[04 - 统计学习/习题/习题 ML083 - 模型灵活性的利弊与选择\|ML083]] | 53–54 | 64–65 |
| 2.6 | [[04 - 统计学习/习题/习题 ML084 - 参数与非参数学习方法\|ML084]] | 54 | 65 |
| 2.7 | [[04 - 统计学习/习题/习题 ML085 - K近邻分类的距离与投票\|ML085]] | 54 | 65 |
| 2.8 | [[04 - 统计学习/习题/习题 ML086 - College数据导入与探索\|ML086]] | 54–56 | 65–67 |
| 2.9 | [[04 - 统计学习/习题/习题 ML087 - Auto数据的缺失处理与探索\|ML087]] | 56–57 | 67–68 |
| 2.10 | [[04 - 统计学习/习题/习题 ML088 - Boston住房数据的探索\|ML088]] | 57 | 68 |

2.3 生成了五条误差曲线示意图。2.8–2.10 在 WSL Ubuntu 20.04.6 的 R 4.5.2 中实际运行。`College.csv` 和 `Auto.csv` 取自 R 版第二版官网。`Auto.csv` 去除 5 行缺失后与 `ISLR2::Auto` 核对一致。`Boston` 取自同一官方包 `ISLR2 1.3-2`。[[工具/ISLR/README#第 2 章应用题|脚本、输入、版本及结果入口]]、[第二版教材配套资料](https://www.statlearning.com/resources-second-edition)、[CRAN ISLR2](https://cran.r-project.org/package=ISLR2)

### 第 6 章归档对账

第 6 章“线性模型选择与正则化”（Linear Model Selection and Regularization）已完成习题归档。原页有序题号为 6.1–6.11，共 11 题。逐题对账预期 11、实际 11，缺失、重复、多余、无法解析均为 0。

| 原书题号 | 库内编号 | 归档日期 |
| --- | --- | --- |
| 6.1 | [[04 - 统计学习/习题/习题 ML077 - 最优子集与逐步选择的嵌套性\|ML077]] | 2026-11-27 |
| 6.2–6.9 | ML004–ML011 | 2026-10-25 |
| 6.10 | [[04 - 统计学习/习题/习题 ML078 - 最优子集的训练与测试误差\|ML078]] | 2026-11-27 |
| 6.11 | ML012 | 2026-10-25 |

概念题 6.1–6.7 附独立解答。6.1 用同一组整数训练数据展示三种选择路径，并构造测试误差排序反转的例子。6.6 实际生成了一维目标函数图。

应用题 6.8、6.9、6.11 在 WSL Ubuntu 20.04.6 的 R 4.3.1 中运行，`College`、`Boston` 来自教材配套的 `ISLR2 1.3.2`。6.10 在 Windows 的 Python 3.10.6 中穷举了 20 个候选特征的 1,048,576 个子集，保存数据、划分、各规模的最优子集及误差曲线。各题的实际运行、评价设计与结论边界见 [[工具/ISLR/README|运行说明与结果入口]]。

### 习题归档

```dataview
TABLE WITHOUT ID
  source_chapter AS "章节",
  source_exercise AS "原书题号",
  file.link AS "习题",
  choice(difficulty = "beginner", "入门", choice(difficulty = "intermediate", "中级", "进阶")) AS "难度",
  choice(status = "completed", "已完成", choice(status = "in-progress", "正在学习", "尚未开始")) AS "学习状态"
FROM #exercise
WHERE this.source_id AND source_id = this.source_id
SORT number(source_chapter) ASC, number(split(source_exercise, "[.]")[1]) ASC
```

## 来源问题与边界

本地是 R 版 ISLR，不能按 Python 版 ISLP 登记；作者列表也不加入 Python 版作者 Jonathan Taylor。本地前置页缺常规版权页，2023-06-21 是扉页图像明确标出的更正印刷日期，不据此推断首次出版年份，因此 year 保持 null。该日期没有进入 pypdf 文本层，已查看原始页面。未逐章运行 R 实验，也未核对全部题目。

本条采用来源笔记模板的字段与结构。`source_status: partially-verified` 表示上述局部核对，应用题的计算支持记录中的数据、版本和评价设计。

全文文本层未检出“elastic”或“elastic net”，并查看第 6 章全部原题页面，未发现单独的弹性网络编号题。[[04 - 统计学习/习题/习题 ML013 - 弹性网络的增广数据表示|增广数据练习 ML013]] 计入 [[00 - 首页/教材归档/DS014 - The Elements of Statistical Learning|ESL 第 3 章第 30 题]]。ISLR 第 6 章原题中的典型误差趋势、Lasso 不唯一等概括的适用条件，见各题解答与备注。

## 相关入口

[[04 - 统计学习/统计学习导航|统计学习导航]]；[[00 - 首页/教材归档/DS014 - The Elements of Statistical Learning|统计学习原理]]。

[[附件/books/README|书籍目录与阅读路线]]。

