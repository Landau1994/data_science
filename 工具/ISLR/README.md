# ISLR 习题的运行说明

本目录记录 ISLR 第 2、3、6 章共 15 道应用题的独立脚本及实际结果。

## 来源与题目

- [[00 - 首页/教材归档/DS013 - Introduction to Statistical Learning R#习题归档|ISLR 台账]]收录分章对账与题号索引。
- [[00 - 首页/教材归档/DS014 - The Elements of Statistical Learning#习题归档|ESL 台账]]：弹性网络补充题 3.30，来源与 ISLR 分开。
- [[04 - 统计学习/习题/习题 ML010 - 多项式变量选择与Lasso模拟|ML010／6.8]]、[[04 - 统计学习/习题/习题 ML011 - College数据的正则化与降维回归|ML011／6.9]]、[[04 - 统计学习/习题/习题 ML012 - Boston数据的回归方法比较|ML012／6.11]] 的正文包含实际结果与解释。

## 第 2 章应用题

2026-11-27 在 WSL Ubuntu 20.04.6、R 4.5.2 中实际运行三题。2.8 使用基础 R。2.9、2.10 使用 CRAN 的 `ISLR2` 1.3-2（R 显示为 1.3.2）。`College.csv` 与 `Auto.csv` 来自 R 版第二版资源页，`Boston` 从该数据包加载并保存实际分析快照。[第二版数据入口](https://www.statlearning.com/resources-second-edition)、[CRAN ISLR2](https://cran.r-project.org/package=ISLR2)

| 题目 | 输入与处理 | 结果入口 |
| --- | --- | --- |
| 2.8 College | 777 所高校，校名移至行名，保留 18 个变量。`Top10perc > 50` 分为 78 所和 699 所 | [[04 - 统计学习/习题/习题 ML086 - College数据导入与探索\|题解与图]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.8/College.csv\|官网 CSV 快照]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.8/summary.txt\|原始 R 摘要]] |
| 2.9 Auto | 397 行中去除 5 行马力缺失，剩 392 行；删除其中第 10–85 行后剩 316 行 | [[04 - 统计学习/习题/习题 ML087 - Auto数据的缺失处理与探索\|题解与图]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.9/Auto.csv\|官网 CSV 快照]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.9/full-summary.csv\|全样本统计]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.9/trimmed-summary.csv\|子集统计]] |
| 2.10 Boston | 教材包内的 506 行、13 列。35 条记录与查尔斯河相邻，生师比中位数 19.05 | [[04 - 统计学习/习题/习题 ML088 - Boston住房数据的探索\|题解与图]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.10/analysis-data.csv\|分析快照]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.10/counts.csv\|计数与中位数]] |

输入文件的 SHA-256 如下。

- `College.csv`：`2e0fc3694a11d0af4d17281f4f83e403684b70874ccaf8d02474c5d1966edf38`。
- `Auto.csv`：`f18f888d4c86d6aedd70430c526478fd8ec0ea9d831c08e79c816344c31ac30d`。
- 本次安装的官方 `ISLR2_1.3-2.tar.gz`：`d66f93907dea9417e21bd5252c8d862497762ecb44cd877dfc34665d162d5f52`。[CRAN 固定版本包](https://cran.r-project.org/src/contrib/ISLR2_1.3-2.tar.gz)

在 WSL 中进入库根目录并确保 R 可载入同版 `ISLR2`。两个脚本各写入指定的空目录。

```sh
Rscript --vanilla '工具/ISLR/islr_exercise_2_8.R' \
  '工具/ISLR/运行结果/2026-11-27/第2章/2.8/College.csv' 'tmp/islr-2.8-reproduction'
Rscript --vanilla '工具/ISLR/islr_ch2_auto_boston.R' \
  '工具/ISLR/运行结果/2026-11-27/第2章/2.9/Auto.csv' 'tmp/islr-2.9-2.10-reproduction'
```

两份 R 脚本执行描述性探索，未使用随机抽样。用归档的输入复跑最终版脚本，对比 30 份生成文件，含 7 幅图，各文件的 SHA-256 均与归档结果一致。College 行名通过控制台表头与前六行核验，交互式 `View()` 窗口未实测。[[工具/ISLR/运行结果/2026-11-27/第2章/2.8/session-info.txt|College 环境]]、[[工具/ISLR/运行结果/2026-11-27/第2章/auto-boston-session.txt|Auto、Boston 环境及数据核验]]

第 2.3 题的五曲线图用确定性示意函数绘制。[[工具/ISLR/plot_exercise_2_3.py|绘图脚本]]、[[附件/习题图/ISLR-2.3-偏差方差五曲线.png|五条曲线]]

## 第 3 章应用题

2026-11-27 在 WSL Ubuntu 20.04.6、R 4.5.2 中运行。`Auto`、`Carseats` 与 `Boston` 均使用官方包 `ISLR2` 1.3-2（R 显示 1.3.2）。`Auto` 和 `Boston` 对应第 2 章已登记的同版输入快照，`Carseats` 的 400 行另随 3.10 保存。3.11–3.14 使用基础 R；按题设固定 `set.seed(1)`，随机数算法见环境文件。[[工具/ISLR/运行结果/2026-11-27/第3章/simulation-session-info.txt|模拟运行环境]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.9/analysis-data.csv|Auto 快照]]、[[工具/ISLR/运行结果/2026-11-27/第2章/2.10/analysis-data.csv|Boston 快照]]

| 题目 | 实跑内容 | 结果入口 |
| --- | --- | --- |
| 3.8 | Auto 一元回归、两类 95% 区间与残差诊断 | [[工具/ISLR/运行结果/2026-11-27/第3章/3.8/prediction-at-98.csv\|98 马力处预测与区间]] |
| 3.9 | Auto 多元回归、相关矩阵、交互作用与变换比较 | [[工具/ISLR/运行结果/2026-11-27/第3章/3.9/interaction-comparison.csv\|交互模型]]、[[工具/ISLR/运行结果/2026-11-27/第3章/3.9/transformation-comparison.csv\|变换模型]] |
| 3.10 | Carseats 定性预测变量、精简模型、区间与诊断 | [[工具/ISLR/运行结果/2026-11-27/第3章/3.10/Carseats.csv\|输入快照]]、[[工具/ISLR/运行结果/2026-11-27/第3章/3.10/model-comparison.csv\|模型比较]] |
| 3.11 | 两方向回归的 $t$ 统计量与推导式核对 | [[工具/ISLR/运行结果/2026-11-27/第3章/3.11/slope-tests.csv\|回归检验]] |
| 3.12 | 无截距斜率相等和不相等的两个构造 | [[工具/ISLR/运行结果/2026-11-27/第3章/3.12/slope-comparison.csv\|斜率对照]] |
| 3.13 | 不同噪声水平下的估计、区间和二次项检验 | [[工具/ISLR/运行结果/2026-11-27/第3章/3.13/coefficients-and-intervals.csv\|三种噪声的结果]] |
| 3.14 | 共线性、一个误测点及添加前后的诊断 | [[工具/ISLR/运行结果/2026-11-27/第3章/3.14/fit-comparison.csv\|拟合对照]]、[[工具/ISLR/运行结果/2026-11-27/第3章/3.14/added-point.csv\|误测点诊断]] |
| 3.15 | Boston 边际与多元斜率、三次模型嵌套检验 | [[工具/ISLR/运行结果/2026-11-27/第3章/3.15/coefficient-comparison.csv\|斜率与检验]]、[[工具/ISLR/运行结果/2026-11-27/第3章/3.15/nonlinearity-tests.csv\|非线性检验]] |

在 WSL 中进入库根目录并确保 R 可载入同版 `ISLR2`，将复现输出放在项目已忽略的目录。实际生成的图可从相应题解查看。[[00 - 首页/教材归档/DS013 - Introduction to Statistical Learning R#第 3 章归档对账|题号与题解索引]]

```sh
Rscript --vanilla '工具/ISLR/islr_ch3_auto_carseats.R' '__pycache__/islr-3.8-3.10-reproduction'
Rscript --vanilla '工具/ISLR/islr_ch3_simulation.R' '__pycache__/islr-3.11-3.14-reproduction'
Rscript --vanilla '工具/ISLR/islr_exercise_3_15.R' '__pycache__/islr-3.15-reproduction'
```

复跑最终版脚本后，逐文件核对了 53 份生成文件，包含 10 幅图，各自的 SHA-256 一致。结果描述所用样本和模拟设定。应用题中的常规 $t$ 与 $F$ 检验依赖各自模型的误差假设，模型扩展和残差诊断的解释见各题解。

## 6.8、6.9、6.11 的 R 运行环境与版本

运行日期为 2026-10-25（Asia/Shanghai），环境为 WSL `Ubuntu-20.04`，Ubuntu 20.04.6 LTS、R 4.3.1（2023-06-16）、x86_64 Linux，OpenBLAS。包版本为 `leaps 3.2`、`glmnet 4.1.8`、`pls 2.8.4`、`ISLR2 1.3.2`。

本机 WSL 原有前三个包；本次缺少的 ISLR2 从 CRAN 的 `ISLR2_1.3-2.tar.gz` 安装到本轮临时库，仅在执行时通过 `R_LIBS` 附加，没有覆盖系统或个人 R 库。临时库已清理，重跑前需让 R 能够载入同版本 ISLR2。输入资料快照保存在每次运行的 RDS 中；每次运行另有 `session-info.txt` 和 `package-versions.csv`。

[[工具/ISLR/运行结果/2026-10-25/analysis-script.R|实际执行的代码快照]] 的 SHA-256 为 `3c83ac9238f038b693932012c084feedd9fb6b2661e121127c658c91520f7e02`，见 [[工具/ISLR/运行结果/2026-10-25/verification.json|代码及输出摘要核对]]。当前入口脚本的头部说明已更新为“已运行”；计算部分与快照一致，代码版本应以该快照为准。

### 运行方法

需要 R 可以载入相应包；脚本不自动安装依赖。第 6.8 题需要 `leaps`、`glmnet`，另两题需要 `ISLR2`、`glmnet`、`pls`。在 WSL 终端中，例如：

```sh
Rscript /mnt/e/project/math/data_science/工具/ISLR/islr_ch6_applied.R 6.8 /path/to/new-output-directory
```

将题号换成 `6.9` 或 `6.11` 可运行另两题；将示例输出位置替换成自己的项目存储目录。目录必须不存在或为空，脚本不会覆盖既有运行结果。若另有任务 R 库，用 `R_LIBS=/path/to/library Rscript ...` 附加；不要替换原个人库而丢失既有依赖。

随机生成器为 Mersenne-Twister、Inversion、Rejection，种子 20261025。6.8 使用固定五折；6.9 与 6.11 先随机留出约 30% 行作测试集，再在训练资料内固定五折。调参网格为 $10^5$ 至 $10^{-4}$ 的 100 个对数等距点；训练折内估计缩放与成分方向，测试集不参与选择。种子固定不保证跨平台逐位一致。

### 实际输出与结论边界

| 题目 | 输入与划分 | 原始输出入口 | 本次要点 |
| --- | --- | --- | --- |
| 6.8 | 100 个模拟观测；原始幂列 1–10；固定五折 | [[工具/ISLR/运行结果/2026-10-25/6.8/cubic-lasso-selected.csv|三次模型 Lasso 参数]]；[[工具/ISLR/运行结果/2026-10-25/6.8/seventh-lasso-selected.csv|七次模型 Lasso 参数]] | 子集准则与方法可能选择不同支持集，未保证恢复真实幂次 |
| 6.9 | `ISLR2::College`，777 行；训练 543、测试 234 | [[工具/ISLR/运行结果/2026-10-25/6.9/comparison.csv|五种方法的完整比较]] | 各测试 MSE 很接近；岭与 Lasso 的最优参数在网格下边界；全成分 PCR／PLS 与最小二乘的差异仅为舍入级别 |
| 6.11 | `ISLR2::Boston`，506 行、12 个候选特征；训练 354、测试 152 | [[工具/ISLR/运行结果/2026-10-25/6.11/comparison.csv|四种方法的完整比较]] | 按训练 CV 选岭回归，测试 MSE 约 48.433；四法差异很小，选中模型使用全部 12 个候选项 |

每题目录保留全部系数、参数、逐行测试预测（适用时）、输入 RDS、折号及输出 MD5 清单。已核对 6.8 的 51 个、6.9 的 28 个、6.11 的 24 个原始输出摘要；清单自身不参与其摘要计算。嵌入习题的图放在“附件/习题图”，未将大段教材文本或临时包库作为归档内容。

应用计算只支持这次数据与设计；没有重试种子，没有扩展触及边界的参数网格，没有进行差异显著性检验。三题的 `solution_status` 为 `computationally-checked`，所有个人学习 `status` 仍为 `not-started`。

一维解析图由 [[工具/ISLR/plot_exercise_6_6.py|6.6 绘图脚本]] 生成，属于另外一组确定性有限检查，不能用来代替真实数据题的评价。

## 6.10 的 Python 运行

使用 Windows、Python 3.10.6、NumPy 1.26.2 与 Matplotlib 3.8.2。以 PCG64 和种子 `20261127` 生成 1,000 行、20 列模拟数据，随机留出 900 行。对 100 行训练数据穷举 1,048,576 个子集，按规模保存训练残差平方和最小的模型。运行版本、生成系数及脚本摘要见 [[工具/ISLR/运行结果/2026-11-27/6.10/run-info.json|运行参数]]。

在库根目录执行下列命令。输出目录须为空。

```powershell
python '工具/ISLR/islr_exercise_6_10.py' 'tmp/islr-6.10-reproduction'
```

本次留出数据在 5 个变量时测试 MSE 最小，约 0.9932，恰好恢复生成模型的变量集合。比较使用同一份留出数据，最小值是本题的描述性结果。[[04 - 统计学习/习题/习题 ML078 - 最优子集的训练与测试误差|题解与误差图]]、[[工具/ISLR/运行结果/2026-11-27/6.10/data.csv|模拟数据及行划分]]、[[工具/ISLR/运行结果/2026-11-27/6.10/models.csv|逐规模误差与系数]]
