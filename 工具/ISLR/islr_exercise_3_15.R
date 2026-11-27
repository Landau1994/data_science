# ISLR 3.15：Boston 数据的单变量、多变量和三次回归。
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L) stop("需要一个空输出目录")
out <- args[[1]]
if (dir.exists(out) && length(list.files(out, all.files = TRUE, no.. = TRUE))) {
  stop("输出目录须为空")
}

data("Boston", package = "ISLR2", envir = environment())
stopifnot(identical(dim(Boston), c(506L, 13L)), !anyNA(Boston))
dir.create(out, recursive = TRUE, showWarnings = FALSE)
predictors <- setdiff(names(Boston), "crim")
multiple <- lm(crim ~ ., data = Boston)
multiple_stats <- coef(summary(multiple))[predictors, , drop = FALSE]

fit_models <- function(variable) {
  data <- data.frame(y = Boston$crim, x = Boston[[variable]])
  linear <- lm(y ~ x, data = data)
  cubic <- lm(y ~ x + I(x^2) + I(x^3), data = data)
  list(linear = linear, cubic = cubic, data = data)
}
models <- setNames(lapply(predictors, fit_models), predictors)
simple_stats <- t(vapply(models, function(fits) coef(summary(fits$linear))["x", ],
                         numeric(4L)))
coef_table <- data.frame(
  predictor = predictors,
  simple_estimate = simple_stats[, 1], simple_se = simple_stats[, 2],
  simple_p = simple_stats[, 4], simple_holm = p.adjust(simple_stats[, 4], method = "holm"),
  simple_r2 = vapply(models, function(fits) summary(fits$linear)$r.squared, numeric(1L)),
  multiple_estimate = multiple_stats[, 1], multiple_se = multiple_stats[, 2],
  multiple_p = multiple_stats[, 4],
  multiple_holm = p.adjust(multiple_stats[, 4], method = "holm"),
  row.names = NULL
)
write.csv(coef_table, file.path(out, "coefficient-comparison.csv"), row.names = FALSE)

test_nonlinearity <- function(fits) {
  extra_df <- df.residual(fits$linear) - df.residual(fits$cubic)
  test <- if (extra_df > 0L) anova(fits$linear, fits$cubic) else NULL
  c(cubic_rank = fits$cubic$rank, extra_df = extra_df,
    linear_rss = deviance(fits$linear), cubic_rss = deviance(fits$cubic),
    F = if (is.null(test)) NA_real_ else test$F[2],
    p = if (is.null(test)) NA_real_ else test[["Pr(>F)"]][2])
}
curvature <- data.frame(predictor = predictors,
                        t(vapply(models, test_nonlinearity, numeric(6L))),
                        row.names = NULL)
estimable <- !is.na(curvature$p)
curvature$holm <- NA_real_
curvature$holm[estimable] <- p.adjust(curvature$p[estimable], method = "holm")
write.csv(curvature, file.path(out, "nonlinearity-tests.csv"), row.names = FALSE)
writeLines(c(capture.output(summary(multiple)),
             paste("ISLR2 version:", packageVersion("ISLR2")),
             capture.output(sessionInfo())), file.path(out, "model-and-session.txt"))

png(file.path(out, "marginal-regressions.png"), width = 1800, height = 1350,
    res = 155, type = "cairo")
par(mfrow = c(3L, 4L), mar = c(3, 3.55, 1.6, 0.72), oma = c(0.3, 0.3, 2.5, 0),
    mgp = c(2.0, 0.62, 0))
for (variable in predictors) {
  fits <- models[[variable]]
  full_rank <- fits$cubic$rank > fits$linear$rank
  fit_x <- if (full_rank) {
    seq(min(fits$data$x), max(fits$data$x), length.out = 150L)
  } else {
    sort(unique(fits$data$x))
  }
  fitted_linear <- predict(fits$linear, data.frame(x = fit_x))
  fitted_cubic <- if (full_rank) predict(fits$cubic, data.frame(x = fit_x)) else NULL
  with(fits$data, plot(x, y, pch = 19, cex = 0.5,
                       col = adjustcolor("#314B62", alpha.f = 0.42),
                       ylim = range(y, fitted_linear, fitted_cubic),
                       xlab = variable, ylab = "crim", bty = "l"))
  if (full_rank) {
    lines(fit_x, fitted_linear, col = "#145E88", lwd = 1.7)
    lines(fit_x, fitted_cubic, col = "#A14821", lwd = 1.8, lty = 2)
  } else {
    points(fit_x, fitted_linear, pch = 18, cex = 1.4, col = "#145E88")
  }
}
mtext("Marginal fits: linear (blue) and cubic (dashed orange)",
      side = 3, outer = TRUE, line = 0.6, cex = 1.02)
invisible(dev.off())

simple <- coef_table$simple_estimate
adjusted <- coef_table$multiple_estimate
detail <- predictors != "nox"
x_range <- range(c(0, simple[detail]))
y_range <- range(c(0, adjusted[detail]))
x_padding <- diff(x_range)
y_padding <- diff(y_range)
zoom_x <- x_range + c(-0.08, 0.6) * x_padding
zoom_y <- y_range + c(-0.12, 0.12) * y_padding

png(file.path(out, "slope-comparison.png"), width = 1480, height = 740,
    res = 145, type = "cairo")
par(mfrow = c(1L, 2L), mar = c(4.3, 4.65, 3.25, 0.9), mgp = c(2.4, 0.7, 0))
plot(simple, adjusted, type = "n", xlab = "Single-predictor slope",
     ylab = "Multiple-regression slope", main = "All 12 predictors", bty = "l")
abline(h = 0, v = 0, col = "#CFD5DB")
rect(zoom_x[1], zoom_y[1], x_range[2] + 0.1 * x_padding, zoom_y[2],
     border = "#A14821", lty = 2)
points(simple, adjusted, pch = 19, col = "#145E88")
text(simple[!detail], adjusted[!detail], "nox", pos = 2, cex = 0.9)

plot(simple[detail], adjusted[detail], type = "n", xlim = zoom_x, ylim = zoom_y,
     xlab = "Single-predictor slope", ylab = "Multiple-regression slope",
     main = "Detail: other 11 predictors", bty = "l")
abline(h = 0, v = 0, col = "#CFD5DB")
order_detail <- which(detail)[order(adjusted[detail])]
label_y <- seq(y_range[1] - 0.06 * y_padding, y_range[2] + 0.06 * y_padding,
               length.out = length(order_detail))
label_x <- x_range[2] + 0.31 * x_padding
segments(simple[order_detail], adjusted[order_detail], label_x, label_y,
         col = "#97A5B1")
points(simple[detail], adjusted[detail], pch = 19, col = "#145E88")
text(label_x, label_y, predictors[order_detail], pos = 4, cex = 0.84,
     col = "#34495C", offset = 0.25)
invisible(dev.off())
