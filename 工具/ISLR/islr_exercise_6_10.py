"""重现 ISLR 第 6 章第 10 题的完整子集搜索与留出集比较。"""

import argparse
import csv
import hashlib
from itertools import combinations, islice
import json
from math import comb
from pathlib import Path
import platform

import matplotlib
import numpy as np

matplotlib.use("Agg")
from matplotlib import pyplot as plt


SEED = 20261127
N_ROWS = 1000
N_TRAIN = 100
NOISE_SD = 1.0
BATCH_SIZE = 8192
TRUE_BETA = np.zeros(20)
TRUE_BETA[[0, 3, 6, 12, 18]] = [2.5, -2, 1.5, -1, 0.75]


def best_supports(train_x, train_y):
    """每个子集大小遍历全部组合，按中心化回归的解释平方和排序。"""
    centered_x = train_x - train_x.mean(axis=0)
    centered_y = train_y - train_y.mean()
    n_features = centered_x.shape[1]
    if np.linalg.matrix_rank(centered_x) != n_features:
        raise ValueError("中心化后的训练设计须满列秩")
    gram = centered_x.T @ centered_x
    cross = centered_x.T @ centered_y
    tss = centered_y @ centered_y
    yield (), float(tss), 1
    for size in range(1, n_features + 1):
        supports = combinations(range(n_features), size)
        count = 0
        best_score = -np.inf
        while batch := tuple(islice(supports, BATCH_SIZE)):
            indices = np.array(batch, dtype=int)
            sub_gram = gram[indices[:, :, None], indices[:, None, :]]
            sub_cross = cross[indices]
            slopes = np.linalg.solve(sub_gram, sub_cross[..., None])[..., 0]
            score = np.einsum("bi,bi->b", sub_cross, slopes)
            best_in_batch = int(score.argmax())
            if score[best_in_batch] > best_score:
                best_score = score[best_in_batch]
                best_support = batch[best_in_batch]
            count += len(batch)
        assert count == comb(n_features, size)
        yield best_support, float(tss - best_score), count


def write_figure(path, rows):
    sizes = [row[0] for row in rows]
    min_index = int(np.argmin([row[4] for row in rows]))
    fig, axes = plt.subplots(3, 1, sharex=True, figsize=(8.2, 7.8), layout="constrained")
    panels = (
        (r"$\mathrm{MSE}_{\mathrm{train}}$", 3, "#254d80"),
        (r"$\mathrm{MSE}_{\mathrm{test}}$", 4, "#12736d"),
        (r"$\|\beta-\hat{\beta}^{r}\|_2$", 5, "#82552f"),
    )
    for axis, (label, column, color) in zip(axes, panels):
        values = [row[column] for row in rows]
        axis.plot(sizes, values, "o-", color=color, linewidth=1.7, markersize=3.5)
        axis.set_ylabel(label)
        axis.grid(axis="y", color="#dbe3eb")
        axis.spines[["top", "right"]].set_visible(False)
        if column == 4:
            axis.plot(sizes[min_index], values[min_index], "o", color="#bb4e41", markersize=5.8)
            axis.annotate(rf"$r={sizes[min_index]}$", (sizes[min_index], values[min_index]),
                          xytext=(0, 12), textcoords="offset points", ha="center", color="#a4392d")
    zoom = axes[1].inset_axes([0.44, 0.25, 0.53, 0.68])
    zoom_sizes = sizes[min_index:]
    zoom_values = [row[4] for row in rows[min_index:]]
    zoom.plot(zoom_sizes, zoom_values, "o-", color=panels[1][2], linewidth=1.3, markersize=2.9)
    zoom.plot(zoom_sizes[0], zoom_values[0], "o", color="#bb4e41", markersize=4.3)
    zoom.set(xticks=[5, 10, 15, 20], yticks=[1.0, 1.1, 1.2])
    zoom.grid(axis="y", color="#e1e8ef")
    zoom.tick_params(labelsize=8)
    axes[-1].set(xlabel=r"$r$", xticks=np.arange(0, len(rows), 2))
    fig.savefig(path, dpi=170)
    plt.close(fig)


def main(output):
    output.mkdir(parents=True, exist_ok=True)
    if any(output.iterdir()):
        raise SystemExit("输出目录须为空，以免覆盖既有运行")

    rng = np.random.Generator(np.random.PCG64(SEED))
    n_features = len(TRUE_BETA)
    x = rng.standard_normal((N_ROWS, n_features))
    noise = rng.normal(scale=NOISE_SD, size=N_ROWS)
    signal = x @ TRUE_BETA
    y = signal + noise
    train = np.zeros(N_ROWS, dtype=bool)
    train[rng.choice(N_ROWS, N_TRAIN, replace=False)] = True
    x_with_intercept = np.column_stack((np.ones(N_ROWS), x))
    columns = [f"x{j}" for j in range(1, n_features + 1)]

    rows = []
    for support, enumerated_rss, count in best_supports(x[train], y[train]):
        selected_columns = (0,) + tuple(j + 1 for j in support)
        design = x_with_intercept[:, selected_columns]
        coeff = np.linalg.lstsq(design[train], y[train], rcond=None)[0]
        residual = y - design @ coeff
        direct_rss = residual[train] @ residual[train]
        np.testing.assert_allclose(direct_rss, enumerated_rss, rtol=1e-11, atol=1e-10)
        full_slopes = np.zeros(n_features)
        full_slopes[list(support)] = coeff[1:]
        train_mse = direct_rss / N_TRAIN
        test_mse = np.mean(residual[~train] ** 2)
        slope_error = np.linalg.norm(TRUE_BETA - full_slopes)
        population_mse = NOISE_SD ** 2 + coeff[0] ** 2 + slope_error ** 2
        rows.append([len(support), count, " ".join(columns[j] for j in support),
                     train_mse, test_mse, slope_error, population_mse, coeff[0], *full_slopes])
    assert sum(row[1] for row in rows) == 2 ** n_features
    assert np.all(np.diff([row[3] for row in rows]) <= 1e-10)

    with (output / "data.csv").open("w", newline="", encoding="utf-8") as handle:
        writer = csv.writer(handle)
        writer.writerow(["row_id", "split", *columns, "epsilon", "signal", "y"])
        for i in range(N_ROWS):
            writer.writerow([i + 1, "train" if train[i] else "test", *x[i], noise[i], signal[i], y[i]])
    with (output / "models.csv").open("w", newline="", encoding="utf-8") as handle:
        writer = csv.writer(handle)
        writer.writerow(["size", "subset_count", "support", "train_mse", "test_mse", "slope_l2",
                         "population_mse", "intercept", *columns])
        writer.writerows(rows)
    write_figure(output / "error-curves.png", rows)
    metadata = {
        "seed": SEED,
        "bit_generator": type(rng.bit_generator).__name__,
        "n_rows": N_ROWS,
        "n_train": int(train.sum()),
        "n_test": int((~train).sum()),
        "n_features": n_features,
        "n_subsets": sum(row[1] for row in rows),
        "design": "independent standard normals for all feature entries",
        "true_intercept": 0.0,
        "true_coefficients": dict(zip(columns, TRUE_BETA.tolist())),
        "noise_sd": NOISE_SD,
        "python": platform.python_version(),
        "platform": platform.platform(),
        "numpy": np.__version__,
        "matplotlib": matplotlib.__version__,
        "script_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
    }
    (output / "run-info.json").write_text(json.dumps(metadata, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="空的输出目录")
    main(parser.parse_args().output)
