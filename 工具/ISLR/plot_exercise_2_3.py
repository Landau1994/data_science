"""生成 ISLR 2.3 的偏差方差示意图，所有曲线均由人工选定的函数给出。"""

from pathlib import Path

import matplotlib
import numpy as np

matplotlib.use("Agg")
from matplotlib import pyplot as plt


def main():
    root = Path(__file__).resolve().parents[2]
    output = root / "附件" / "习题图" / "ISLR-2.3-偏差方差五曲线.png"
    plt.rcParams.update({
        "font.sans-serif": ["Microsoft YaHei", "SimHei", "Noto Sans CJK SC", "DejaVu Sans"],
        "font.size": 11,
    })

    flexibility = np.linspace(0, 1, 401)
    squared_bias = 2.5 * np.exp(-3.5 * flexibility) + 0.08
    variance = 0.10 + 1.16 * flexibility**2
    irreducible = np.full_like(flexibility, 0.45)
    test_error = squared_bias + variance + irreducible
    train_error = 0.04 + 2.87 * np.exp(-5.3 * flexibility)

    fig, ax = plt.subplots(figsize=(8.8, 5.2), layout="constrained")
    curves = [
        (test_error, "期望测试均方误差", "#222f40", "-", 2.5),
        (train_error, "训练均方误差", "#166d63", "-.", 2.1),
        (squared_bias, "偏差平方", "#245e96", "--", 2.1),
        (variance, "拟合值方差", "#9e471d", "-", 2.1),
        (irreducible, "贝叶斯误差（不可约）", "#635588", ":", 2.1),
    ]
    for values, label, color, line_style, width in curves:
        ax.plot(flexibility, values, label=label, color=color,
                linestyle=line_style, linewidth=width)

    ax.set(
        xlabel="方法的灵活度",
        ylabel="大小（示意单位）",
        xlim=(0, 1),
        ylim=(0, 3.35),
        xticks=(0, 1),
        xticklabels=("较低", "较高"),
    )
    ax.set_axisbelow(True)
    ax.grid(axis="y", color="#e1e8ee", linewidth=0.8)
    ax.spines[["top", "right"]].set_visible(False)
    ax.legend(loc="upper center", bbox_to_anchor=(0.5, 1.20),
              frameon=False, ncol=3)
    fig.savefig(output, dpi=180, facecolor="white")
    plt.close(fig)


if __name__ == "__main__":
    main()
