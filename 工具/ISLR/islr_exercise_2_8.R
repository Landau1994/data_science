args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 2L) {
  stop("用法：Rscript islr_exercise_2_8.R College.csv 空输出目录")
}

input <- args[1L]
output <- args[2L]
if (dir.exists(output) && length(list.files(output, all.files = TRUE, no.. = TRUE))) {
  stop("输出目录须为空")
}
dir.create(output, recursive = TRUE, showWarnings = FALSE)

college <- read.csv(input, stringsAsFactors = FALSE)
stopifnot(identical(dim(college), c(777L, 19L)), !anyNA(college), !anyDuplicated(college[, 1]))
names_before <- names(college)
if (interactive()) View(college)
rownames(college) <- college[, 1]
if (interactive()) View(college)
college <- college[, -1]
stopifnot(ncol(college) == 18L, identical(names(college)[1], "Private"))
college$Private <- factor(college$Private, levels = c("No", "Yes"))
if (interactive()) View(college)

writeLines(c(
  sprintf("Input columns: %s", paste(names_before, collapse = ", ")),
  "Head after moving school names to row names:",
  capture.output(print(head(college[, 1:5]))),
  "",
  "Summary before adding Elite:",
  capture.output(print(summary(college)))
), file.path(output, "summary.txt"))

png(file.path(output, "college-pairs.png"), width = 1760, height = 1760, res = 150)
palette_private <- c("#14756B88", "#173F7888")
pairs(college[, 1:10], labels = c("Private*", names(college)[2:10]),
      col = palette_private[college$Private], pch = 16, cex = 0.46,
      cex.labels = 0.92, gap = 0.22,
      main = "College: first 10 variables (*1 = public, 2 = private)")
dev.off()

Elite <- rep("No", nrow(college))
Elite[college$Top10perc > 50] <- "Yes"
Elite <- as.factor(Elite)
college <- data.frame(college, Elite)
writeLines(c("Elite counts", capture.output(print(summary(college$Elite)))),
           file.path(output, "elite-counts.txt"))

png(file.path(output, "college-tuition.png"), width = 1440, height = 750, res = 145)
par(mfrow = c(1, 2), mar = c(4.6, 4.9, 3.2, 1))
tuition_limits <- range(college$Outstate)
plot(Outstate ~ Private, data = college, col = c("#A5D2CB", "#A5BDE0"),
     xlab = "Private", ylab = "Out-of-state tuition", main = "Public vs. private",
     ylim = tuition_limits, outline = TRUE)
plot(Outstate ~ Elite, data = college, col = c("#D8DDE6", "#F1BA8D"),
     xlab = "Elite", ylab = "Out-of-state tuition", main = "Top10perc > 50%",
     ylim = tuition_limits, outline = TRUE)
dev.off()

hist_columns <- c("Apps", "Outstate", "Expend", "Grad.Rate")
hist_bins <- c(12L, 16L, 20L, 14L)
bin_counts <- vector("list", length(hist_columns))
png(file.path(output, "college-histograms.png"), width = 1440, height = 1080, res = 145)
par(mfrow = c(2, 2), mar = c(4.4, 4.6, 3.1, 1))
for (index in seq_along(hist_columns)) {
  variable <- hist_columns[index]
  values <- college[[variable]]
  breaks <- seq(min(values), max(values), length.out = hist_bins[index] + 1L)
  histogram <- hist(values, breaks = breaks, col = "#A5BDE0", border = "white",
                    xlab = variable, ylab = "Count",
                    main = sprintf("%s (%d bins)", variable, hist_bins[index]))
  bin_counts[[index]] <- data.frame(variable = variable,
                                   lower = head(histogram$breaks, -1L),
                                   upper = tail(histogram$breaks, -1L),
                                   count = histogram$counts)
  if (variable == "Grad.Rate") abline(v = 100, lty = 2, col = "#9F4242")
}
dev.off()
write.csv(do.call(rbind, bin_counts), file.path(output, "histogram-bins.csv"), row.names = FALSE)

group_tuition <- function(variable) {
  groups <- split(college$Outstate, college[[variable]], drop = TRUE)
  data.frame(variable = variable, level = names(groups), count = lengths(groups),
             median = vapply(groups, median, numeric(1)), row.names = NULL)
}
write.csv(rbind(group_tuition("Private"), group_tuition("Elite")),
          file.path(output, "tuition-by-group.csv"), row.names = FALSE)
write.csv(data.frame(measure = c("cor(Apps,Accept)", "cor(Expend,Outstate)",
                                 "cor(F.Undergrad,Enroll)", "count(Grad.Rate>100)"),
                     value = c(cor(college$Apps, college$Accept),
                               cor(college$Expend, college$Outstate),
                               cor(college$F.Undergrad, college$Enroll),
                               sum(college$Grad.Rate > 100))),
          file.path(output, "exploration.csv"), row.names = FALSE)
write.csv(college[college$Grad.Rate > 100, c("Private", "Grad.Rate"), drop = FALSE],
          file.path(output, "graduation-rate-over-100.csv"))
writeLines(capture.output(sessionInfo()), file.path(output, "session-info.txt"))
