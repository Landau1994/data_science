---
title: "习题 ML086：College数据导入与探索"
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
source_exercise: "2.8"
source_refs: ["DS013 §2.4 Exercise 8(a)–(c)(i)–(vi)，印刷54–56／PDF物理65–67", "ISLR R 版第二版官网 Data Sets，College.csv"]
source_status: verified
solution_status: computationally-checked
created: 2026-11-27
---

# 习题 ML086：College数据导入与探索

## 题目

### 英文原题

> [!question] 英文原题
> **8.** This exercise relates to the `College` data set, which can be found in the file `College.csv` on the book website. It contains a number of variables for 777 different universities and colleges in the US. The variables are
>
> - `Private` : Public/private indicator
> - `Apps` : Number of applications received
> - `Accept` : Number of applicants accepted
> - `Enroll` : Number of new students enrolled
> - `Top10perc` : New students from top 10 % of high school class
> - `Top25perc` : New students from top 25 % of high school class
> - `F.Undergrad` : Number of full-time undergraduates
> - `P.Undergrad` : Number of part-time undergraduates
> - `Outstate` : Out-of-state tuition
> - `Room.Board` : Room and board costs
> - `Books` : Estimated book costs
> - `Personal` : Estimated personal spending
> - `PhD` : Percent of faculty with Ph.D.’s
> - `Terminal` : Percent of faculty with terminal degree
> - `S.F.Ratio` : Student/faculty ratio
> - `perc.alumni` : Percent of alumni who donate
> - `Expend` : Instructional expenditure per student
> - `Grad.Rate` : Graduation rate
>
> Before reading the data into R, it can be viewed in Excel or a text editor.
>
> (a) Use the `read.csv()` function to read the data into R. Call the loaded data `college`. Make sure that you have the directory set to the correct location for the data.
>
> (b) Look at the data using the `View()` function. You should notice that the first column is just the name of each university. We don’t really want R to treat this as data. However, it may be handy to have these names for later. Try the following commands:
>
> ```r
> rownames(college) <- college[, 1]
> View(college)
> ```
>
> You should see that there is now a `row.names` column with the name of each university recorded. This means that R has given each row a name corresponding to the appropriate university. R will not try to perform calculations on the row names. However, we still need to eliminate the first column in the data where the names are stored. Try
>
> ```r
> college <- college[, -1]
> View(college)
> ```
>
> Now you should see that the first data column is `Private`. Note that another column labeled `row.names` now appears before the `Private` column. However, this is not a data column but rather the name that R is giving to each row.
>
> (c)
>
> **i.** Use the `summary()` function to produce a numerical summary of the variables in the data set.
>
> **ii.** Use the `pairs()` function to produce a scatterplot matrix of the first ten columns or variables of the data. Recall that you can reference the first ten columns of a matrix `A` using `A[,1:10]`.
>
> **iii.** Use the `plot()` function to produce side-by-side boxplots of `Outstate` versus `Private`.
>
> **iv.** Create a new qualitative variable, called `Elite`, by *binning* the `Top10perc` variable. We are going to divide universities into two groups based on whether or not the proportion of students coming from the top 10 % of their high school classes exceeds 50 %.
>
> ```r
> Elite <- rep("No", nrow(college))
> Elite[college$Top10perc > 50] <- "Yes"
> Elite <- as.factor(Elite)
> college <- data.frame(college, Elite)
> ```
>
> Use the `summary()` function to see how many elite universities there are. Now use the `plot()` function to produce side-by-side boxplots of `Outstate` versus `Elite`.
>
> **v.** Use the `hist()` function to produce some histograms with differing numbers of bins for a few of the quantitative variables. You may find the command `par(mfrow = c(2, 2))` useful: it will divide the print window into four regions so that four plots can be made simultaneously. Modifying the arguments to this function will divide the screen in other ways.
>
> **vi.** Continue exploring the data, and provide a brief summary of what you discover.

### 中文转述

> [!question] 中文转述
> **8.** 本题使用 `College` 数据集，可从教材网站的 `College.csv` 获取。它包含美国 777 所不同高校的下列变量。
>
> - `Private`：公立／私立指示变量
> - `Apps`：收到的申请数
> - `Accept`：获录取的申请人数
> - `Enroll`：注册入学的新生数
> - `Top10perc`：来自高中年级排名前 10% 的新生比例
> - `Top25perc`：来自高中年级排名前 25% 的新生比例
> - `F.Undergrad`：全日制本科生数
> - `P.Undergrad`：非全日制本科生数
> - `Outstate`：州外学生学费
> - `Room.Board`：食宿费用
> - `Books`：预计书本费用
> - `Personal`：预计个人开销
> - `PhD`：拥有博士学位的教师百分比
> - `Terminal`：拥有本领域最高学位的教师百分比
> - `S.F.Ratio`：学生与教师人数之比
> - `perc.alumni`：捐款的校友百分比
> - `Expend`：生均教学支出
> - `Grad.Rate`：毕业率
>
> 将数据读入 R 之前，可以在 Excel 或文本编辑器中查看。
>
> (a) 用 `read.csv()` 把数据读入 R，将读入的对象命名为 `college`。确保数据所在目录设置正确。
>
> (b) 用 `View()` 察看数据。第一列只是各所高校的名字。我们不希望 R 把名字当作参与计算的数据，但留存它们便于后续使用。试运行：
>
> ```r
> rownames(college) <- college[, 1]
> View(college)
> ```
>
> 你会看到标为 `row.names` 的一列，它记录各高校名称。这表示 R 已给每行设置对应高校的名字。R 不会计算行名，但仍须删除原先储存名称的第一列。试运行：
>
> ```r
> college <- college[, -1]
> View(college)
> ```
>
> 现在第一列数据应当是 `Private`。它前面另有标为 `row.names` 的一列，后者是 R 赋予每行的名称。
>
> (c)
>
> **i.** 用 `summary()` 生成各变量的数值摘要。
>
> **ii.** 用 `pairs()` 为数据的前十列变量绘制散点图矩阵（scatterplot matrix）。矩阵 `A` 的前十列可用 `A[,1:10]` 取得。
>
> **iii.** 用 `plot()` 按 `Private` 分组绘制 `Outstate` 的并列箱线图（side-by-side boxplots）。
>
> **iv.** 将 `Top10perc` 分箱（binning），建立新的定性变量 `Elite`。依据新生中高中年级排名前 10% 的比例是否超过 50%，把高校分成两组。
>
> ```r
> Elite <- rep("No", nrow(college))
> Elite[college$Top10perc > 50] <- "Yes"
> Elite <- as.factor(Elite)
> college <- data.frame(college, Elite)
> ```
>
> 用 `summary()` 查看有多少所高校归入 `Elite` 组，再用 `plot()` 按 `Elite` 分组绘制 `Outstate` 的并列箱线图。
>
> **v.** 用 `hist()` 为若干定量变量绘制直方图（histograms），使用不同组数。`par(mfrow = c(2, 2))` 可把绘图窗口分成四个区域，以便同时画四幅图。改变参数可以用其他方式划分窗口。
>
> **vi.** 继续探索数据，简述发现。

## 提示

> [!hint]- 提示 1
> 导入后先检查列名和数据维度。保留高校名作为行名后，再把学校类型转成因子（factor），便于摘要及分组绘图。

> [!hint]- 提示 2
> `Elite` 的阈值是严格大于 50。并排比较两张学费箱线图时，采用同一纵轴范围。检查异常毕业率并记录原值。

## 解答

> [!success]- 解答
> **(a)–(b) 导入与行名。** 用 `read.csv()` 读入官网原始 CSV，得到 777 行、19 列。第一列的原始表头为空，R 读入后命名为 `X`，其值是 777 个互不重复的校名。将此列赋给 `rownames(college)` 并删除原数据列后，数据变为 777 行、18 列，首列是 `Private`。将其转为 `No`／`Yes` 因子。批处理用表头、维度及 `head()` 的前六行核验这一步，交互式运行可打开 `View()`。[[工具/ISLR/运行结果/2026-11-27/第2章/2.8/College.csv|原始输入]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.8/summary.txt|表头与数据摘要]]
>
> **(c)(i) 数值摘要。** 公立高校 212 所，私立高校 565 所。申请数 `Apps` 的中位数是 1,558，范围为 81–48,094。州外学费 `Outstate` 的中位数是 9,990，范围为 2,340–21,700。`summary()` 对所有 18 个变量的输出均已保存。[[工具/ISLR/运行结果/2026-11-27/第2章/2.8/summary.txt|完整摘要]]
>
> **(c)(ii) 散点图矩阵。** 用 `pairs(college[, 1:10])` 的同一组选列生成矩阵。`Private` 的 1 和 2 分别标记公立与私立，图上中间的刻度只是数值绘图坐标。`Apps` 与 `Accept`、`F.Undergrad` 与 `Enroll` 的散点紧密沿正向带状分布。`Top10perc` 与 `Top25perc` 比较时，高中前 10% 所占比例受前 25% 比例的上界约束。
>
> ![[附件/习题图/ISLR-2.8-College前十变量散点图.png|College 前十列的散点图矩阵]]
>
> **(c)(iii)–(iv) 并列箱线图与分组。** 按 `Private` 作图，私立高校的州外学费中位数为 11,200，公立为 6,609。按严格规则 `Top10perc > 50` 得到 `Elite = Yes` 78 所、`No` 699 所。按 `Elite` 作图，两组中位数分别为 16,950 和 9,556。箱线图共享纵轴，且两组分布均有重叠。这里的 `Elite` 仅代表题设阈值。[[工具/ISLR/运行结果/2026-11-27/第2章/2.8/tuition-by-group.csv|分组人数与学费中位数]]
>
> ![[附件/习题图/ISLR-2.8-College分组学费箱线图.png|按公私属性和 Elite 分组的州外学费箱线图]]
>
> **(c)(v) 直方图。** 在四格画布上对 `Apps`、`Outstate`、`Expend` 和 `Grad.Rate` 依次使用 12、16、20 和 14 个等宽组。各组边界和频数已保存。申请数与生均支出呈明显右长尾，少数学校的取值远高于大部分学校。[[工具/ISLR/运行结果/2026-11-27/第2章/2.8/histogram-bins.csv|直方图分界与频数]]
>
> ![[附件/习题图/ISLR-2.8-College直方图.png|四个变量的直方图，虚线标记毕业率 100%]]
>
> **(c)(vi) 补充探索。** `Apps` 与 `Accept` 的 Pearson 相关系数为 0.9435。二者均是学校规模相关计数，录取人数还受申请人数约束。`Expend` 与 `Outstate` 的相关系数为 0.6728，属于这份样本的描述性关联。原数据中 Cazenovia College 的 `Grad.Rate` 记录为 118，超过通常百分比上限，`PhD` 也有一笔 103。保留源值并显式记录异常，数据没有提供成因。[[工具/ISLR/运行结果/2026-11-27/第2章/2.8/exploration.csv|补充探索结果]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.8/graduation-rate-over-100.csv|毕业率异常行]]

## 相关概念

- [[04 - 统计学习/概念/统计学习|统计学习]]
- [[04 - 统计学习/概念/监督学习|监督学习]]
- [[01 - 概率论/概念/期望|期望与样本均值]]

## 备注

- 已逐页核对 [[附件/books/ISLR.pdf#page=65|印刷 54–56／PDF 物理 65–67]] 的原题和三个 R 代码块。`College.csv` 取自作者提供的第二版资料页。[教材官网 Data Sets](https://www.statlearning.com/resources-second-edition)
- 实际运行使用 WSL Ubuntu 20.04.6 上的 R 4.5.2 和基础 R 包。所有 777 行均参与描述性分析，代码未用随机数。此次为非交互运行，行名核验以控制台输出为准。[[工具/ISLR/islr_exercise_2_8.R|运行脚本]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.8/session-info.txt|环境记录]]
