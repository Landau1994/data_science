args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L || !requireNamespace("ISLR2", quietly = TRUE)) {
  stop("用法：安装 ISLR2 后运行 Rscript islr_ch3_auto_carseats.R 输出根目录")
}

output_root <- args[[1L]]
output_paths <- file.path(output_root, c("3.8", "3.9", "3.10"))
for (path in output_paths) {
  if (dir.exists(path) && length(list.files(path, all.files = TRUE, no.. = TRUE))) {
    stop("题目输出目录须为空：", path)
  }
}
for (path in output_paths) dir.create(path, recursive = TRUE, showWarnings = FALSE)

auto <- ISLR2::Auto
carseats <- ISLR2::Carseats
stopifnot(identical(dim(auto), c(392L, 9L)), !anyNA(auto),
          identical(dim(carseats), c(400L, 11L)), !anyNA(carseats))

save_csv <- function(table, output, name) {
  write.csv(table, file.path(output, paste0(name, ".csv")), row.names = FALSE)
}

save_coefficients <- function(fit, output, name) {
  coefficients <- coef(summary(fit))
  save_csv(data.frame(term = rownames(coefficients),
                      estimate = coefficients[, 1],
                      std_error = coefficients[, 2],
                      t = coefficients[, 3],
                      p = coefficients[, 4], row.names = NULL), output, name)
}

model_metrics <- function(fit) {
  result <- summary(fit)
  statistic <- result$fstatistic
  data.frame(n = nobs(fit), df_residual = df.residual(fit), rss = deviance(fit),
             rse = result$sigma, r_squared = result$r.squared,
             adjusted_r_squared = result$adj.r.squared, aic = AIC(fit),
             f = unname(statistic["value"]), df_numerator = unname(statistic["numdf"]),
             f_p = pf(statistic["value"], statistic["numdf"], statistic["dendf"],
                      lower.tail = FALSE), row.names = NULL)
}

open_figure <- function(output, name, width, height) {
  png(file.path(output, paste0(name, ".png")), width = width, height = height,
      res = 155, type = "cairo", bg = "white")
}

save_diagnostics <- function(fit, output) {
  rows <- seq_len(nobs(fit))
  leverage <- hatvalues(fit)
  cutoff <- 2 * fit$rank / nobs(fit)
  studentized <- rstudent(fit)
  save_csv(data.frame(row = rows, fitted = fitted(fit), residual = resid(fit),
                      studentized = studentized, leverage = leverage,
                      cooks_distance = cooks.distance(fit),
                      abs_studentized_over_3 = abs(studentized) > 3,
                      leverage_over_twice_mean = leverage > cutoff, row.names = NULL),
           output, "diagnostic-values")
  open_figure(output, "diagnostic-plots", 1450, 1150)
  par(mfrow = c(2, 2), mar = c(4.4, 4.4, 2.6, 1.25), oma = c(0.8, 0, 0, 0))
  plot(fit, which = c(1, 2, 3, 5), id.n = 2, labels.id = rows,
       col = grDevices::adjustcolor("#1D5B83", alpha.f = 0.62), pch = 19, cex = 0.58)
  invisible(dev.off())
}

save_summary <- function(fit, output, name) {
  writeLines(capture.output(print(summary(fit))), file.path(output, paste0(name, ".txt")))
}

output <- output_paths[[1L]]
auto_simple <- lm(mpg ~ horsepower, data = auto)
save_summary(auto_simple, output, "model-summary")
save_coefficients(auto_simple, output, "coefficients")
save_csv(model_metrics(auto_simple), output, "model-metrics")
point <- data.frame(horsepower = 98)
intervals <- rbind(predict(auto_simple, point, interval = "confidence", level = .95),
                   predict(auto_simple, point, interval = "prediction", level = .95))
save_csv(data.frame(interval = c("mean_response", "new_observation"), horsepower = 98,
                    intervals, row.names = NULL), output, "prediction-at-98")
open_figure(output, "auto-simple-fit", 1240, 850)
par(mar = c(4.7, 4.7, 2.7, 1.2))
plot(mpg ~ horsepower, data = auto, pch = 19, cex = 0.72,
     xlab = "Horsepower", ylab = "Fuel economy (mpg)",
     col = grDevices::adjustcolor("#1D5B83", alpha.f = 0.57),
     main = "Auto: simple linear regression")
abline(auto_simple, col = "#A54226", lwd = 2.5)
points(point$horsepower, intervals[1L, "fit"], pch = 21, bg = "white",
       col = "#A54226", cex = 1.42, lwd = 1.7)
legend("topright", c("Least-squares line", "Fitted at 98 hp"),
       lty = c(1, NA), pch = c(NA, 1), col = "#A54226", bty = "n")
invisible(dev.off())
save_diagnostics(auto_simple, output)

output <- output_paths[[2L]]
auto_numeric <- auto[, names(auto) != "name", drop = FALSE]
auto_pairs <- auto
auto_pairs$name <- factor(auto_pairs$name)
open_figure(output, "all-variable-pairs", 1860, 1880)
pairs(auto_pairs, labels = c(names(auto_numeric), "name*"),
      col = grDevices::adjustcolor("#1D5B83", alpha.f = 0.45), pch = 19,
      cex = 0.48, cex.labels = 1.02, gap = 0.28,
      main = "Auto: all nine variables (*name shows unordered factor levels)")
invisible(dev.off())
correlations <- cor(auto_numeric)
save_csv(data.frame(variable = rownames(correlations), correlations, row.names = NULL),
         output, "correlation-matrix")

auto_full <- lm(mpg ~ ., data = auto_numeric)
save_summary(auto_full, output, "model-summary")
save_coefficients(auto_full, output, "coefficients")
save_csv(model_metrics(auto_full), output, "model-metrics")
save_diagnostics(auto_full, output)

interaction_fits <- list(
  "weight:year" = update(auto_full, . ~ . + weight * year),
  "horsepower:weight" = update(auto_full, . ~ . + horsepower:weight),
  "displacement:year" = update(auto_full, . ~ . + displacement:year)
)
interaction_results <- do.call(rbind, lapply(names(interaction_fits), function(term) {
  fit <- interaction_fits[[term]]
  test <- anova(auto_full, fit)
  data.frame(interaction = term, estimate = unname(coef(fit)[term]),
             partial_f = test[["F"]][2L], p = test[["Pr(>F)"]][2L], model_metrics(fit))
}))
interaction_results$p_holm <- p.adjust(interaction_results$p, method = "holm")
save_csv(interaction_results, output, "interaction-comparison")

transform_fits <- list(
  linear = auto_full,
  log_horsepower = update(auto_full, . ~ . - horsepower + log(horsepower)),
  sqrt_horsepower = update(auto_full, . ~ . - horsepower + sqrt(horsepower)),
  quadratic_horsepower = update(auto_full, . ~ . + I(horsepower^2))
)
transforms <- do.call(rbind, lapply(names(transform_fits), function(name) {
  data.frame(model = name, model_metrics(transform_fits[[name]]))
}))
save_csv(transforms, output, "transformation-comparison")
quadratic_comparison <- anova(auto_full, transform_fits[["quadratic_horsepower"]])
writeLines(capture.output(print(quadratic_comparison)), file.path(output, "quadratic-nested-test.txt"))
save_coefficients(transform_fits[["quadratic_horsepower"]], output, "quadratic-coefficients")

output <- output_paths[[3L]]
carseats$Urban <- relevel(carseats$Urban, ref = "No")
carseats$US <- relevel(carseats$US, ref = "No")
save_csv(carseats, output, "Carseats")
carseats_full <- lm(Sales ~ Price + Urban + US, data = carseats)
carseats_reduced <- lm(Sales ~ Price + US, data = carseats)
save_summary(carseats_full, output, "full-summary")
save_summary(carseats_reduced, output, "reduced-summary")
save_coefficients(carseats_full, output, "full-coefficients")
save_coefficients(carseats_reduced, output, "reduced-coefficients")
save_csv(rbind(data.frame(model = "full", model_metrics(carseats_full)),
               data.frame(model = "reduced", model_metrics(carseats_reduced))),
         output, "model-comparison")
intervals <- confint(carseats_reduced, level = .95)
save_csv(data.frame(term = rownames(intervals), lower = intervals[, 1],
                    upper = intervals[, 2], row.names = NULL), output, "reduced-intervals")
writeLines(capture.output(print(anova(carseats_reduced, carseats_full))),
           file.path(output, "nested-test.txt"))
save_diagnostics(carseats_reduced, output)

for (path in output_paths) {
  writeLines(c(paste("ISLR2:", packageVersion("ISLR2")), capture.output(sessionInfo())),
             file.path(path, "session-info.txt"))
}
