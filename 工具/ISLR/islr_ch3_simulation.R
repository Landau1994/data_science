# ISLR 3.11–3.14。参数为结果根目录，四道题各写入独立子目录。
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L) stop("用法：Rscript islr_ch3_simulation.R 结果根目录")

output <- args[[1L]]
exercises <- paste0("3.", 11:14)
paths <- setNames(file.path(output, exercises), exercises)
session_file <- file.path(output, "simulation-session-info.txt")
if (file.exists(session_file) ||
    any(vapply(paths, function(path) {
      dir.exists(path) && length(list.files(path, all.files = TRUE, no.. = TRUE)) > 0L
    }, logical(1)))) {
  stop("3.11–3.14 的结果子目录须为空，且环境记录不得已存在")
}
invisible(lapply(paths, dir.create, recursive = TRUE, showWarnings = FALSE))

RNGkind("Mersenne-Twister", "Inversion", "Rejection")
write_csv <- function(data, exercise, filename) {
  write.csv(data, file.path(paths[[exercise]], filename), row.names = FALSE)
}

open_plot <- function(exercise, filename, width, height) {
  png(file.path(paths[[exercise]], filename), width = width, height = height,
      res = 150, type = "cairo", bg = "white")
}

coefficient_table <- function(model, label) {
  values <- coef(summary(model))
  intervals <- confint(model, level = 0.95)
  data.frame(model = label, term = rownames(values), estimate = values[, 1],
             se = values[, 2], t = values[, 3], p = values[, 4],
             lower_95 = intervals[, 1], upper_95 = intervals[, 2], row.names = NULL)
}

# 3.11：比对 lm 的双向检验、原式和中心化计算。
set.seed(1)
x <- rnorm(100)
y <- 2 * x + rnorm(100)
xy <- data.frame(row = seq_along(x), x = x, y = y)
write_csv(xy, "3.11", "simulated-data.csv")

origin_yx <- lm(y ~ x + 0, data = xy)
origin_xy <- lm(x ~ y + 0, data = xy)
intercept_yx <- lm(y ~ x, data = xy)
intercept_xy <- lm(x ~ y, data = xy)
fits <- list(y_on_x_origin = origin_yx, x_on_y_origin = origin_xy,
             y_on_x_intercept = intercept_yx, x_on_y_intercept = intercept_xy)
slopes <- do.call(rbind, lapply(names(fits), function(label) {
  model <- fits[[label]]
  row <- coefficient_table(model, label)
  row <- row[row$term != "(Intercept)", ]
  row$df <- df.residual(model)
  row
}))
origin_t <- sqrt(length(x) - 1) * sum(x * y) /
  sqrt(sum(x^2) * sum(y^2) - sum(x * y)^2)
centered_t <- cor(x, y) * sqrt((length(x) - 2) / (1 - cor(x, y)^2))
slopes$formula_t <- rep(c(origin_t, centered_t), each = 2L)
stopifnot(isTRUE(all.equal(slopes$t, slopes$formula_t, tolerance = 1e-12)))
write_csv(slopes, "3.11", "slope-tests.csv")

# 3.12：两种相等的机制各给一个非退化例子。
unequal_norms <- data.frame(x = x, y = y)
equal_norms <- data.frame(x = x, y = y * sqrt(sum(x^2) / sum(y^2)))
orthogonal <- data.frame(x = rep(c(-1, 1), each = 50),
                         y = rep(c(-2, 2), times = 50))
cases <- list(unequal_norms = unequal_norms, equal_norms = equal_norms,
              orthogonal = orthogonal)
case_inputs <- do.call(rbind, lapply(names(cases), function(label) {
  data.frame(case = label, row = seq_len(nrow(cases[[label]])), cases[[label]])
}))
case_results <- do.call(rbind, lapply(names(cases), function(label) {
  sample <- cases[[label]]
  a <- sum(sample$x^2)
  b <- sum(sample$y^2)
  d <- sum(sample$x * sample$y)
  y_on_x <- unname(coef(lm(y ~ x + 0, data = sample)))
  x_on_y <- unname(coef(lm(x ~ y + 0, data = sample)))
  stopifnot(isTRUE(all.equal(c(y_on_x, x_on_y), c(d / a, d / b), tolerance = 1e-12)))
  data.frame(case = label, n = nrow(sample), sum_x2 = a, sum_y2 = b, sum_xy = d,
             y_on_x = y_on_x, x_on_y = x_on_y, difference = y_on_x - x_on_y)
}))
write_csv(case_inputs, "3.12", "examples.csv")
write_csv(case_results, "3.12", "slope-comparison.csv")

# 3.13：每档重置同一随机种子，使预测变量和标准化误差配对。
noise_sd <- c(original = 0.5, less = 0.25, more = 1)
simulations <- lapply(names(noise_sd), function(label) {
  set.seed(1)
  x <- rnorm(100)
  eps <- rnorm(100, sd = noise_sd[[label]])
  data.frame(case = label, row = seq_along(x), x = x, eps = eps,
             y = -1 + 0.5 * x + eps)
})
names(simulations) <- names(noise_sd)
sim_fits <- lapply(simulations, function(sample) lm(y ~ x, data = sample))
coefficients <- do.call(rbind, lapply(names(sim_fits), function(label) {
  model <- sim_fits[[label]]
  table <- coefficient_table(model, label)
  table$noise_sd <- noise_sd[[label]]
  table$residual_se <- summary(model)$sigma
  table$r_squared <- summary(model)$r.squared
  table
}))
write_csv(do.call(rbind, simulations), "3.13", "simulated-data.csv")
write_csv(coefficients, "3.13", "coefficients-and-intervals.csv")
quadratic <- lm(y ~ x + I(x^2), data = simulations$original)
comparison <- anova(sim_fits$original, quadratic)
write_csv(coefficient_table(quadratic, "quadratic"), "3.13", "quadratic-coefficients.csv")
write_csv(data.frame(rss_linear = comparison[["RSS"]][1L], rss_quadratic = comparison[["RSS"]][2L],
                     f = comparison[["F"]][2L], df1 = comparison[["Df"]][2L],
                     df2 = comparison[["Res.Df"]][2L], p = comparison[["Pr(>F)"]][2L]),
          "3.13", "quadratic-comparison.csv")

open_plot("3.13", "noise-comparison.png", 1800, 750)
par(mfrow = c(1, 3), mar = c(4.4, 4.3, 2.9, 1), mgp = c(2.6, 0.7, 0))
response_limits <- range(vapply(simulations, function(sample) range(sample$y), numeric(2)))
for (label in c("less", "original", "more")) {
  sample <- simulations[[label]]
  plot(sample$x, sample$y, xlab = "x", ylab = "y", ylim = response_limits,
       main = bquote(sigma[epsilon] == .(noise_sd[[label]])),
       pch = 16, cex = 0.75, col = "#2D5F9A99", bty = "l")
  abline(sim_fits[[label]], col = "#205076", lwd = 2.4)
  abline(a = -1, b = 0.5, col = "#AF552C", lwd = 2.4, lty = 2)
  legend("topleft", legend = c("OLS", "Population"), col = c("#205076", "#AF552C"),
         lwd = 2.4, lty = c(1, 2), bty = "n", cex = 0.83)
}
invisible(dev.off())

# 3.14：在同一份样本上比较添加异常测量前后的三种模型。
set.seed(1)
x1 <- runif(100)
x2 <- 0.5 * x1 + rnorm(100) / 10
y <- 2 + 2 * x1 + 0.3 * x2 + rnorm(100)
before <- data.frame(row = seq_len(100), x1 = x1, x2 = x2, y = y)
after <- rbind(before, data.frame(row = 101, x1 = 0.1, x2 = 0.8, y = 6))
write_csv(transform(after, added = row == 101), "3.14", "simulated-data.csv")

fit_models <- function(data) {
  list(full = lm(y ~ x1 + x2, data = data),
       x1_only = lm(y ~ x1, data = data),
       x2_only = lm(y ~ x2, data = data))
}
before_fits <- fit_models(before)
after_fits <- fit_models(after)
model_summary <- function(models, stage) {
  do.call(rbind, lapply(names(models), function(label) {
    model <- models[[label]]
    table <- coefficient_table(model, label)
    table$stage <- stage
    table$r_squared <- summary(model)$r.squared
    table$residual_se <- summary(model)$sigma
    table
  }))
}
write_csv(rbind(model_summary(before_fits, "before"), model_summary(after_fits, "after")),
          "3.14", "fit-comparison.csv")
correlations <- c(before = cor(before$x1, before$x2), after = cor(after$x1, after$x2))
write_csv(data.frame(stage = names(correlations), correlation = unname(correlations),
                     vif = unname(1 / (1 - correlations^2))),
          "3.14", "collinearity.csv")

diagnostics <- lapply(after_fits, function(model) {
  data.frame(row = after$row, fitted = fitted(model), residual = residuals(model),
             deleted_studentized = rstudent(model), hat = hatvalues(model),
             cooks_distance = cooks.distance(model), hat_cutoff = 2 * model$rank / nobs(model),
             residual_cutoff = 3, row.names = NULL)
})
all_diagnostics <- do.call(rbind, lapply(names(diagnostics), function(label) {
  data.frame(model = label, diagnostics[[label]])
}))
write_csv(all_diagnostics, "3.14", "diagnostics.csv")
new_point <- all_diagnostics[all_diagnostics$row == 101, ]
new_point$prediction_before <- vapply(before_fits, function(model) {
  unname(predict(model, newdata = after[101, ]))
}, numeric(1))
new_point$high_leverage <- new_point$hat > new_point$hat_cutoff
new_point$residual_outlier <- abs(new_point$deleted_studentized) > new_point$residual_cutoff
write_csv(new_point, "3.14", "added-point.csv")

open_plot("3.14", "predictor-scatter.png", 1120, 790)
par(mar = c(4.4, 4.4, 2.2, 1.2), mgp = c(2.6, 0.7, 0))
plot(before$x1, before$x2, xlab = "x1", ylab = "x2",
     ylim = range(after$x2), pch = 16, col = "#2D5F9A99", bty = "l")
abline(lm(x2 ~ x1, data = before), col = "#225781", lwd = 2.1)
points(after$x1[101], after$x2[101], pch = 19, col = "#A9482E", cex = 1.35)
text(after$x1[101], after$x2[101], labels = "101", pos = 4, col = "#8F402D")
legend("bottomright", legend = c("Rows 1–100", "Added row 101"), pch = 16,
       col = c("#2D5F9A", "#A9482E"), bty = "n")
invisible(dev.off())

open_plot("3.14", "added-point-diagnostics.png", 1840, 760)
par(mfrow = c(1, 3), mar = c(4.6, 4.5, 2.8, 1), mgp = c(2.7, 0.75, 0))
residual_limits <- range(c(-3.2, 3.2, all_diagnostics$deleted_studentized))
panel_labels <- c(full = "y ~ x1 + x2", x1_only = "y ~ x1", x2_only = "y ~ x2")
for (label in names(diagnostics)) {
  panel <- diagnostics[[label]]
  i <- nrow(panel)
  plot(panel$hat, panel$deleted_studentized, xlab = "Leverage",
       ylab = "Externally studentized residual", main = panel_labels[[label]],
       xlim = c(0, max(panel$hat) * 1.15), ylim = residual_limits,
       pch = 16, cex = 0.74, col = "#2D5F9A88", bty = "l")
  abline(h = c(-3, 0, 3), v = panel$hat_cutoff[[1]], lty = 2, col = "#A7AEB7")
  points(panel$hat[i], panel$deleted_studentized[i], pch = 19, col = "#A9482E", cex = 1.35)
  text(panel$hat[i], panel$deleted_studentized[i], labels = "101", pos = 2, col = "#8F402D")
}
invisible(dev.off())

writeLines(c(sprintf("RNG: %s", paste(RNGkind(), collapse = " / ")),
             "Seed: 1 for 3.11, each noise setting of 3.13, and 3.14; 3.12 reuses or constructs inputs",
             "", capture.output(sessionInfo())), session_file)
