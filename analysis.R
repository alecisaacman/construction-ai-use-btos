d <- read.csv("btos_cells.csv",
              colClasses = c(sector = "character", size = "character", period = "character"))
sectors <- c("23", "31", "42", "44", "48", "51", "52", "53",
             "54", "56", "61", "62", "71", "72", "81")
bins <- c("1-4", "5-9", "10-19", "20-49", "50-99", "100-249", "250+")
codes <- LETTERS[1:7]
d <- subset(d, sector %in% sectors & is.finite(pct))
before <- subset(d, !period %in% c("202622", "202623", "202624"))

estimate <- function(sample) {
  sample$size_wave <- interaction(sample$size, sample$period, drop = TRUE)
  terms <- paste0("construction_", codes)
  for (i in seq_along(codes)) {
    sample[[terms[i]]] <- as.integer(sample$sector == "23" & sample$size == codes[i])
  }
  model <- lm(reformulate(c("size_wave", terms), response = "pct", intercept = FALSE),
              data = sample)
  matched <- vapply(split(sample$sector, sample$size_wave),
                    function(x) any(x == "23") && any(x != "23"), logical(1))
  list(gap = unname(coef(model)[terms]), rows = nobs(model), matched = sum(matched))
}

full <- estimate(d)
pre <- estimate(before)
stopifnot(full$rows == 2642L, pre$rows == 2342L, full$matched == 179L, pre$matched == 158L)
results <- data.frame(employees = bins, full_gap_pp = round(full$gap, 2),
                      pre_change_gap_pp = round(pre$gap, 2))
print(results, row.names = FALSE)
write.csv(results, "results.csv", row.names = FALSE)

png("construction-ai-use-gap.png", width = 1500, height = 850, res = 170)
x <- seq_along(bins)
plot(x - 0.08, full$gap, xaxt = "n", pch = 19, col = "#005F73",
     xlim = c(0.6, 7.4), ylim = c(-12, 1), xlab = "Employees",
     ylab = "Construction gap (percentage points)", main = "Reported AI use in construction")
axis(1, at = x, labels = bins)
abline(h = 0, lty = 2, col = "#555555")
points(x + 0.08, pre$gap, pch = 17, col = "#AE4C20")
legend("topleft", legend = c("Full", "Before October 19, 2026"), pch = c(19, 17),
       col = c("#005F73", "#AE4C20"), bty = "n")
invisible(dev.off())
