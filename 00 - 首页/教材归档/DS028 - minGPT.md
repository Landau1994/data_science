---
title: "minGPT：GPT 模型实现与训练"
aliases: ["minGPT"]
tags: [source]
topic: deep-learning
topic_label: 深度学习
status: not-started
source_id: DS028
source_kind: code-repository
source_status: partially-verified
archive_status: source-audit-pending
archived_chapters: []
archived_exercise_count: 0
author: Andrej Karpathy
year: null
edition: "GitHub 教学源码，2023-01-08 提交 37baab71"
source_commit: "37baab71b9abea1b76ab957409a1cc2fbfba8a26"
location: "karpathy/minGPT"
url: "https://github.com/karpathy/minGPT"
checked: 2026-11-22
created: 2026-11-22
---

# minGPT：GPT 模型实现与训练

## 文献信息

Andrej Karpathy 的 [minGPT](https://github.com/karpathy/minGPT) 是使用 PyTorch 实现生成式预训练 Transformer（Generative Pre-trained Transformer，GPT）训练与推理的教学源码。2026-11-22 核对时，默认分支指向 `37baab71b9abea1b76ab957409a1cc2fbfba8a26`（2023-01-08）；本页源码链接固定到该版本，网页无印刷页或 PDF 物理页。[项目说明与维护声明](https://github.com/karpathy/minGPT/blob/37baab71b9abea1b76ab957409a1cc2fbfba8a26/README.md)

## 内容范围

主要用于把 [[06 - 深度学习/概念/Transformer|Transformer]] 的结构、下一词元预测与实际训练循环对应起来，主归 [[06 - 深度学习/深度学习导航|深度学习]]。在 [[10 - AI工程/AI工程导航#模型实现与训练基础|AI 工程的模型实现与训练基础]] 中作为选读，帮助理解模型如何得到和怎样评价；阅读智能体接口与工具编排时无需先完成 GPT 训练。

三个核心文件分别负责模型、字节对编码（byte pair encoding，BPE）和训练循环；排序、加法、字符语言模型与预训练 GPT-2 生成展示不同使用方式。这里登记源码导读，不把演示任务当作已经独立归档的编号习题。

## 已核对位置

访问与静态核对日期：2026-11-22。下表定位到源码中的实际类、函数或笔记本内容；个人学习状态不由核对动作推进。

| 顺序 | 阅读内容 | 固定版本定位 |
| --- | --- | --- |
| 1 | 教学目标、三文件结构、维护状态与使用方式 | [README.md](https://github.com/karpathy/minGPT/blob/37baab71b9abea1b76ab957409a1cc2fbfba8a26/README.md)，开头至 Usage |
| 2 | 因果多头注意力与前归一化残差块 | [model.py](https://github.com/karpathy/minGPT/blob/37baab71b9abea1b76ab957409a1cc2fbfba8a26/mingpt/model.py#L29)，`CausalSelfAttention`、`Block` |
| 3 | 词元与位置嵌入、训练损失、采样和 GPT-2 权重导入 | [model.py](https://github.com/karpathy/minGPT/blob/37baab71b9abea1b76ab957409a1cc2fbfba8a26/mingpt/model.py#L115)，`GPT.__init__`、`forward`、`generate`、`from_pretrained` |
| 4 | 读取批次、反向传播、梯度裁剪与优化器更新 | [trainer.py](https://github.com/karpathy/minGPT/blob/37baab71b9abea1b76ab957409a1cc2fbfba8a26/mingpt/trainer.py#L61)，`Trainer.run` |
| 5 | 最小排序任务与逐序列正确率评价 | [demo.ipynb](https://github.com/karpathy/minGPT/blob/37baab71b9abea1b76ab957409a1cc2fbfba8a26/demo.ipynb)，`SortDataset`、`gpt-nano` 配置、训练及评价单元 |
| 6 | 文本与整数序列之间的转换 | [bpe.py](https://github.com/karpathy/minGPT/blob/37baab71b9abea1b76ab957409a1cc2fbfba8a26/mingpt/bpe.py)，`Encoder.encode/decode`、`BPETokenizer` |
| 7 | 从排序延伸到加法与字符语言模型 | [adder.py](https://github.com/karpathy/minGPT/blob/37baab71b9abea1b76ab957409a1cc2fbfba8a26/projects/adder/adder.py)、[chargpt.py](https://github.com/karpathy/minGPT/blob/37baab71b9abea1b76ab957409a1cc2fbfba8a26/projects/chargpt/chargpt.py) 及各自的 [加法项目说明](https://github.com/karpathy/minGPT/blob/37baab71b9abea1b76ab957409a1cc2fbfba8a26/projects/adder/readme.md)、[字符模型项目说明](https://github.com/karpathy/minGPT/blob/37baab71b9abea1b76ab957409a1cc2fbfba8a26/projects/chargpt/readme.md) |
| 8 | 加载预训练模型进行生成 | [generate.ipynb](https://github.com/karpathy/minGPT/blob/37baab71b9abea1b76ab957409a1cc2fbfba8a26/generate.ipynb)，GPT-2 权重导入与生成单元 |

## 关键术语

- [[06 - 深度学习/概念/自注意力|自注意力（self-attention）]] 与 [[06 - 深度学习/概念/Transformer|Transformer]]：对照 `CausalSelfAttention` 的可见性掩码与 `Block` 的计算次序。
- [[06 - 深度学习/概念/前向传播|前向传播（forward propagation）]]、[[06 - 深度学习/概念/反向传播|反向传播（backpropagation）]] 与 [[06 - 深度学习/概念/自动微分|自动微分（automatic differentiation）]]：沿模型输出、损失、梯度和参数更新追踪一次训练。
- [[04 - 统计学习/概念/交叉熵|交叉熵（cross-entropy）]] 与 [[04 - 统计学习/概念/模型评价|模型评价（model evaluation）]]：区分训练目标、生成样本和独立测试结果。
- [[09 - 数据计算与可复现性/概念/可复现分析|可复现分析（reproducible analysis）]]：实际运行时另记源码、依赖、设备、数据划分、参数与结果。

## 来源问题与边界

- **维护状态。** README 的 2023 年 1 月声明将 minGPT 定位为半归档（semi-archived），并推荐后继 nanoGPT。另行核对的 [nanoGPT 当前 README](https://github.com/karpathy/nanoGPT/blob/master/README.md) 已于 2025 年 11 月提示该项目陈旧并推荐 [nanochat](https://github.com/karpathy/nanochat)。因此保留 minGPT 用于教学对照，新的全流程训练工程选读应关注 nanochat；这一后续信息不是 minGPT 固定版本的原话。核对日期：2026-11-22。
- **结构约定。** `Block.forward` 采用前归一化（pre-norm），位置嵌入为可学习参数；本库 Transformer 概念页以教材中的后归一化层为具体定义。阅读时逐项对照，不把两种次序混作同一公式。
- **首个实践。** `demo.ipynb` 的排序例子使用 `gpt-nano`，适合作为最小流程起点；`generate.ipynb` 默认配置为 `gpt2-xl` 和 CUDA，不能概括为无需权重下载或默认在 CPU 上直接运行。设备和依赖兼容性须以实际运行核验。
- **评价边界。** 字符模型项目说明中的 text8、enwik8 仍标为 TODO；`chargpt.py` 没有实现独立测试集评价。生成一段可读文本或读取“评价训练与测试”的注释，均不能代替真实测试结果。
- **核对范围。** 本轮静态阅读上述说明、模型和训练实现及示例，未安装依赖、训练模型、下载权重或复核作者报告的性能。来源状态为 `partially-verified`，不表示源码已通过本机运行验证。

## 学习与阅读

个人学习状态为「尚未开始」。建议先读 [[06 - 深度学习/概念/Transformer|Transformer]]，再按本页第 1–5 项把排序任务的输入、目标、掩码、损失与评价串起来，之后按兴趣读分词、加法或字符语言模型。上述顺序是本库编写的学习建议。

## 习题归档

当前独立归档习题数为 0。示例项目尚未拆成习题笔记，也未记录为已完成实验；本轮未完成项目习题题号审计，保留 `source-audit-pending`。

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
