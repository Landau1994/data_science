# ISLR 2.9 和 2.10 的实际运行入口。用法为 Auto.csv（或 Auto.data）和空输出目录。
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 2L) stop("需要教材 Auto 数据文件和空输出目录")
auto_path <- args[[1]]
out <- args[[2]]
if (!requireNamespace("ISLR2", quietly = TRUE)) stop("需要教材配套包 ISLR2")
if (dir.exists(out) && length(list.files(out, all.files = TRUE, no.. = TRUE))) {
  stop("输出目录须为空")
}
dir.create(file.path(out, "2.9"), recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(out, "2.10"), recursive = TRUE, showWarnings = FALSE)

save_csv <- function(value, folder, name) {
  write.csv(value, file.path(out, folder, paste0(name, ".csv")), row.names = FALSE)
}

open_png <- function(folder, name, width, height) {
  png(file.path(out, folder, paste0(name, ".png")), width = width, height = height,
      res = 150, type = "cairo", bg = "white")
}

summarize_numeric <- function(data) {
  data.frame(variable = names(data),
             min = vapply(data, min, numeric(1)),
             max = vapply(data, max, numeric(1)),
             mean = vapply(data, mean, numeric(1)),
             sd = vapply(data, sd, numeric(1)), row.names = NULL)
}

scatter <- function(x, y, xlabel, ylabel, smooth = FALSE) {
  plot(x, y, xlab = xlabel, ylab = ylabel, pch = 16, cex = 0.76,
       col = grDevices::adjustcolor("#235688", alpha.f = 0.43), bty = "l")
  if (smooth) lines(lowess(x, y), col = "#ab4b30", lwd = 2)
}

auto_raw <- if (grepl("\\.csv$", auto_path, ignore.case = TRUE)) {
  read.csv(auto_path, na.strings = "?", stringsAsFactors = FALSE)
} else {
  read.table(auto_path, header = TRUE, na.strings = "?", stringsAsFactors = FALSE)
}
stopifnot(
  identical(dim(auto_raw), c(397L, 9L)),
  identical(names(auto_raw), c("mpg", "cylinders", "displacement", "horsepower",
                              "weight", "acceleration", "year", "origin", "name"))
)
auto <- na.omit(auto_raw)
missing_rows <- which(!complete.cases(auto_raw))
stopifnot(nrow(auto) == 392L, length(missing_rows) == 5L, !anyNA(auto))
stopifnot(all(vapply(auto[names(auto) != "name"], is.numeric, logical(1))))
stopifnot(all(auto$origin %in% 1:3))
auto_rows <- seq_len(nrow(auto_raw))[-missing_rows]
keep <- setdiff(seq_len(nrow(auto)), 10:85)
auto_trim <- auto[keep, , drop = FALSE]
stopifnot(nrow(auto_trim) == 316L)
auto_pkg <- ISLR2::Auto
pkg_agreement <- all(vapply(names(auto), function(name) {
  if (name == "name") return(identical(as.character(auto[[name]]), as.character(auto_pkg[[name]])))
  isTRUE(all.equal(as.numeric(auto[[name]]), as.numeric(auto_pkg[[name]])))
}, logical(1)))
stopifnot(pkg_agreement)

origin_levels <- c("USA", "Europe", "Japan")
auto$origin <- factor(auto$origin, levels = 1:3, labels = origin_levels)
auto_trim$origin <- factor(auto_trim$origin, levels = 1:3, labels = origin_levels)
auto_columns <- c("cylinders", "displacement", "horsepower", "weight", "acceleration", "year")
auto_meta <- data.frame(analysis_row = seq_len(nrow(auto)), raw_row = auto_rows,
                        retained_after_trim = seq_len(nrow(auto)) %in% keep)
save_csv(cbind(auto_meta, auto), "2.9", "analysis-data")
save_csv(summarize_numeric(auto[c(auto_columns, "mpg")]), "2.9", "full-summary")
save_csv(summarize_numeric(auto_trim[c(auto_columns, "mpg")]), "2.9", "trimmed-summary")
save_csv(data.frame(variable = c("origin", "name"),
                    full_distinct = c(nlevels(auto$origin), length(unique(auto$name))),
                    trim_distinct = c(nlevels(droplevels(auto_trim$origin)), length(unique(auto_trim$name)))),
         "2.9", "category-levels")
save_csv(data.frame(origin = origin_levels,
                    full_n = as.integer(table(auto$origin)),
                    trim_n = as.integer(table(auto_trim$origin)),
                    full_mpg_median = as.numeric(tapply(auto$mpg, auto$origin, median))),
         "2.9", "origin-summary")
save_csv(data.frame(variable = auto_columns,
                    pearson_with_mpg = as.numeric(cor(auto[auto_columns], auto$mpg)),
                    spearman_with_mpg = as.numeric(cor(auto[auto_columns], auto$mpg, method = "spearman"))),
         "2.9", "mpg-associations")
save_csv(data.frame(raw_row = missing_rows, variable = "horsepower"), "2.9", "removed-missing")

open_png("2.9", "predictor-plots", 1450, 1080)
par(mfrow = c(2, 2), mar = c(4.5, 4.5, 1.1, 1.1), mgp = c(2.45, 0.8, 0))
scatter(auto$displacement, auto$horsepower, "displacement", "horsepower", TRUE)
scatter(auto$weight, auto$horsepower, "weight", "horsepower", TRUE)
scatter(auto$year, auto$weight, "year", "weight", TRUE)
boxplot(weight ~ origin, data = auto, ylab = "", col = "#d9e8f6", las = 1)
mtext("weight", side = 2, line = 3.45)
invisible(dev.off())

open_png("2.9", "mpg-plots", 1450, 1080)
par(mfrow = c(2, 2), mar = c(4.5, 4.5, 1.1, 1.1), mgp = c(2.45, 0.8, 0))
scatter(auto$weight, auto$mpg, "weight", "mpg", TRUE)
scatter(auto$horsepower, auto$mpg, "horsepower", "mpg", TRUE)
scatter(auto$year, auto$mpg, "year", "mpg", TRUE)
boxplot(mpg ~ origin, data = auto, ylab = "mpg", col = "#d9e8f6", las = 1)
invisible(dev.off())

data("Boston", package = "ISLR2", envir = environment())
stopifnot(identical(dim(Boston), c(506L, 13L)), !anyNA(Boston))
save_csv(cbind(row = seq_len(nrow(Boston)), Boston), "2.10", "analysis-data")
help_path <- file.path(out, "2.10", "data-help.txt")
tools::Rd2txt(tools::Rd_db("ISLR2")[["Boston.Rd"]], out = help_path)
help_lines <- gsub("_\b", "", readLines(help_path, encoding = "UTF-8"), fixed = TRUE)
writeLines(trimws(help_lines, which = "right"), help_path, useBytes = TRUE)
all_columns <- names(Boston)
boston_stats <- summarize_numeric(Boston)
boston_stats$median <- vapply(Boston, median, numeric(1))
boston_stats$p95 <- vapply(Boston, quantile, numeric(1), probs = .95)
boston_stats$n_at_max <- vapply(Boston, function(x) sum(x == max(x)), integer(1))
save_csv(boston_stats, "2.10", "column-summary")

predictors <- setdiff(all_columns, "crim")
save_csv(data.frame(variable = predictors,
                    pearson_with_crim = as.numeric(cor(Boston[predictors], Boston$crim)),
                    spearman_with_crim = as.numeric(cor(Boston[predictors], Boston$crim, method = "spearman"))),
         "2.10", "crime-associations")

groups <- data.frame(
  metric = c("border_river", "median_ptratio", "rooms_over_7", "rooms_over_8"),
  value = c(sum(Boston$chas == 1), median(Boston$ptratio), sum(Boston$rm > 7), sum(Boston$rm > 8))
)
save_csv(groups, "2.10", "counts")
with_ids <- function(mask) cbind(row = which(mask), Boston[mask, , drop = FALSE])
save_csv(with_ids(Boston$medv == min(Boston$medv)), "2.10", "min-home-value")
save_csv(with_ids(Boston$rm > 8), "2.10", "rooms-over-8")
metrics <- c("crim", "tax", "ptratio")
high <- do.call(rbind, lapply(metrics, function(column) {
  x <- Boston[[column]]
  data.frame(variable = column, row = which(x == max(x)), value = max(x))
}))
save_csv(high, "2.10", "maxima")

open_png("2.10", "pairwise-plots", 1450, 1450)
pairs(Boston[c("nox", "dis", "rm", "lstat", "medv")], pch = 16, cex = 0.58,
      col = grDevices::adjustcolor("#235688", alpha.f = 0.43), gap = 0.47)
invisible(dev.off())

open_png("2.10", "crime-plots", 1450, 1080)
par(mfrow = c(2, 2), mar = c(4.5, 4.5, 1.1, 1.1), mgp = c(2.45, 0.8, 0))
log_crime <- log1p(Boston$crim)
scatter(Boston$rad, log_crime, "rad", "log(1 + crim)")
scatter(Boston$tax, log_crime, "tax", "log(1 + crim)")
scatter(Boston$lstat, log_crime, "lstat", "log(1 + crim)", TRUE)
scatter(Boston$medv, log_crime, "medv", "log(1 + crim)", TRUE)
invisible(dev.off())

writeLines(c(sprintf("R: %s", R.version.string), sprintf("ISLR2: %s", packageVersion("ISLR2")),
             sprintf("Auto input MD5: %s", unname(tools::md5sum(auto_path))),
             sprintf("Complete cases equal ISLR2::Auto: %s", pkg_agreement),
             "No sampling, train/test split, or random seed", "", capture.output(sessionInfo())),
           file.path(out, "auto-boston-session.txt"))
