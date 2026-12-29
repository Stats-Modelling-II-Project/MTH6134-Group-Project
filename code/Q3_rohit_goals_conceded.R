
# ASHFORD UNITED - STATISTICAL ANALYSIS

# Load dataset
data_path <- file.choose()
ashford <- read.csv(data_path)

# Create a folder for all results
output_folder <- file.path(
  dirname(data_path), "Ashford_Analysis"
)

dir.create(output_folder, showWarnings = FALSE)

# Function to run and save the complete analysis
run_analysis <- function() {

  # Save numerical results
  sink(file.path(output_folder, "Ashford_Results.txt"),
       split = TRUE)

  on.exit(sink(), add = TRUE)

  # Prepare data
  ashford$home_away <- factor(
    ashford$home_away,
    levels = c("Home", "Away")
  )

  # 1. EXPLORATORY DATA ANALYSIS

  cat("\n1. EXPLORATORY DATA ANALYSIS\n\n")

  cat("Dataset dimensions:\n")
  print(dim(ashford))

  cat("\nFirst six observations:\n")
  print(head(ashford))

  cat("\nSummary statistics:\n")
  print(summary(ashford))

  cat("\nMissing observations:\n")
  print(colSums(is.na(ashford)))

  cat("\nNumber of home and away matches:\n")
  print(table(ashford$home_away))

  cat("\nDistribution of goals conceded:\n")
  print(table(ashford$goals_conceded))

  descriptive <- aggregate(
    goals_conceded ~ home_away,
    data = ashford,
    FUN = function(x) {
      c(
        n = length(x),
        total = sum(x),
        mean = mean(x),
        sd = sd(x)
      )
    }
  )

  cat("\nDescriptive statistics by location:\n")
  print(descriptive)

  # 2. POISSON REGRESSION MODELS

  cat("\n2. POISSON REGRESSION MODELS\n\n")

  M0 <- glm(
    goals_conceded ~ 1,
    family = poisson(link = "log"),
    data = ashford
  )

  M1 <- glm(
    goals_conceded ~ home_away,
    family = poisson(link = "log"),
    data = ashford
  )

  M2 <- glm(
    goals_conceded ~ opponent_rank,
    family = poisson(link = "log"),
    data = ashford
  )

  M3 <- glm(
    goals_conceded ~ home_away + opponent_rank,
    family = poisson(link = "log"),
    data = ashford
  )

  M4 <- glm(
    goals_conceded ~ home_away * opponent_rank,
    family = poisson(link = "log"),
    data = ashford
  )

  # 3. MODEL SELECTION

  cat("\n3. MODEL SELECTION\n\n")

  aic_results <- AIC(M0, M1, M2, M3, M4)

  aic_results$Delta_AIC <-
    aic_results$AIC - min(aic_results$AIC)

  cat("AIC comparison:\n")
  print(round(aic_results, 3))

  write.csv(
    aic_results,
    file.path(output_folder, "AIC_Comparison.csv")
  )

  # Likelihood ratio tests

  cat("\nM0 versus M1:\n")
  print(anova(M0, M1, test = "Chisq"))

  cat("\nM0 versus M2:\n")
  print(anova(M0, M2, test = "Chisq"))

  cat("\nM1 versus M3:\n")
  print(anova(M1, M3, test = "Chisq"))

  cat("\nM2 versus M3:\n")
  print(anova(M2, M3, test = "Chisq"))

  cat("\nM3 versus M4:\n")
  print(anova(M3, M4, test = "Chisq"))

  # 4. FINAL MODEL

  cat("\n4. FINAL MODEL RESULTS\n\n")

  print(summary(M3))

  # Rate ratios and confidence intervals

  results <- cbind(
    coef(summary(M3)),
    Rate_Ratio = exp(coef(M3)),
    Lower_CI = exp(confint.default(M3)[, 1]),
    Upper_CI = exp(confint.default(M3)[, 2])
  )

  cat("\nParameter estimates and confidence intervals:\n")
  print(round(results, 4))

  write.csv(
    results,
    file.path(output_folder, "Model_Estimates.csv")
  )

  cat("\nPercentage change for away matches:\n")
  print(
    100 * (exp(coef(M3)["home_awayAway"]) - 1)
  )

  cat("\nPercentage change per increase in rank:\n")
  print(
    100 * (exp(coef(M3)["opponent_rank"]) - 1)
  )

  cat("\nPercentage change for an opponent ranked ten places higher:\n")
  print(
    100 * (exp(-10 * coef(M3)["opponent_rank"]) - 1)
  )

  # 5. MODEL DIAGNOSTICS

  cat("\n5. MODEL DIAGNOSTICS\n\n")

  cat("Residual deviance:\n")
  print(deviance(M3))

  cat("\nResidual degrees of freedom:\n")
  print(df.residual(M3))

  cat("\nApproximate goodness-of-fit p-value:\n")
  print(
    pchisq(
      deviance(M3),
      df = df.residual(M3),
      lower.tail = FALSE
    )
  )

  pearson_res <- residuals(M3, type = "pearson")
  deviance_res <- residuals(M3, type = "deviance")

  pearson_chisq <- sum(pearson_res^2)

  dispersion <- pearson_chisq / df.residual(M3)

  cat("\nPearson chi-squared statistic:\n")
  print(pearson_chisq)

  cat("\nPearson dispersion statistic:\n")
  print(dispersion)

  cat("\nRange of deviance residuals:\n")
  print(range(deviance_res))

  cat("\nMaximum Cook's distance:\n")
  print(max(cooks.distance(M3)))

  # 6. SENSITIVITY ANALYSIS

  cat("\n6. QUASI-POISSON SENSITIVITY ANALYSIS\n\n")

  M3_quasi <- glm(
    goals_conceded ~ home_away + opponent_rank,
    family = quasipoisson(link = "log"),
    data = ashford
  )

  print(summary(M3_quasi))

  cat("\nComparison of standard errors:\n")

  print(
    cbind(
      Poisson_SE = coef(summary(M3))[, 2],
      Quasi_Poisson_SE = coef(summary(M3_quasi))[, 2]
    )
  )

  # 7. FITTED MODEL PREDICTIONS

  new_data <- expand.grid(
    opponent_rank = seq(
      min(ashford$opponent_rank),
      max(ashford$opponent_rank),
      length.out = 100
    ),
    home_away = factor(
      c("Home", "Away"),
      levels = c("Home", "Away")
    )
  )

  predictions <- predict(
    M3,
    newdata = new_data,
    type = "link",
    se.fit = TRUE
  )

  new_data$expected <- exp(predictions$fit)

  new_data$lower <- exp(
    predictions$fit - 1.96 * predictions$se.fit
  )

  new_data$upper <- exp(
    predictions$fit + 1.96 * predictions$se.fit
  )

  home <- subset(new_data, home_away == "Home")
  away <- subset(new_data, home_away == "Away")

  write.csv(
    new_data,
    file.path(output_folder, "Predicted_Goals.csv"),
    row.names = FALSE
  )

  # 8. SAVE ALL GRAPHS AS ONE PDF

  pdf(
    file.path(output_folder, "Ashford_Graphs.pdf"),
    width = 7,
    height = 5
  )

  # Graph 1: Mean goals conceded

  barplot(
    tapply(
      ashford$goals_conceded,
      ashford$home_away,
      mean
    ),
    col = "grey",
    xlab = "Match location",
    ylab = "Mean goals conceded",
    ylim = c(0, 1.5),
    main = "Mean Goals Conceded by Location"
  )

  # Graph 2: Observed goals conceded

  plot(
    ashford$opponent_rank,
    ashford$goals_conceded,
    pch = ifelse(
      ashford$home_away == "Home", 16, 17
    ),
    xlab = "Opponent rank",
    ylab = "Goals conceded",
    main = "Observed Goals Conceded"
  )

  legend(
    "topright",
    legend = c("Home", "Away"),
    pch = c(16, 17),
    bty = "n"
  )

  # Graph 3: Fitted model used in the report

  plot(
    home$opponent_rank,
    home$expected,
    type = "l",
    lwd = 2,
    ylim = c(0, max(new_data$expected)),
    xlab = "Opponent rank",
    ylab = "Expected goals conceded"
  )

  lines(
    away$opponent_rank,
    away$expected,
    lwd = 2,
    lty = 2
  )

  legend(
    "topright",
    legend = c("Home", "Away"),
    lty = c(1, 2),
    lwd = 2,
    bty = "n"
  )

  # Graph 4: Predictions with confidence intervals

  plot(
    home$opponent_rank,
    home$expected,
    type = "n",
    ylim = c(
      0,
      max(new_data$upper, ashford$goals_conceded)
    ),
    xlab = "Opponent rank",
    ylab = "Goals conceded"
  )

  polygon(
    c(home$opponent_rank, rev(home$opponent_rank)),
    c(home$lower, rev(home$upper)),
    col = adjustcolor("grey70", alpha.f = 0.5),
    border = NA
  )

  polygon(
    c(away$opponent_rank, rev(away$opponent_rank)),
    c(away$lower, rev(away$upper)),
    col = adjustcolor("grey40", alpha.f = 0.3),
    border = NA
  )

  points(
    ashford$opponent_rank,
    ashford$goals_conceded,
    pch = ifelse(
      ashford$home_away == "Home", 16, 17
    )
  )

  lines(
    home$opponent_rank,
    home$expected,
    lwd = 2
  )

  lines(
    away$opponent_rank,
    away$expected,
    lwd = 2,
    lty = 2
  )

  legend(
    "topright",
    legend = c("Home", "Away"),
    lty = c(1, 2),
    pch = c(16, 17),
    bty = "n"
  )

  # Graph 5: Pearson residuals

  plot(
    fitted(M3),
    pearson_res,
    pch = 16,
    xlab = "Fitted values",
    ylab = "Pearson residuals",
    main = "Pearson Residuals"
  )

  abline(h = 0, lty = 2)

  # Graph 6: Deviance residuals

  plot(
    fitted(M3),
    deviance_res,
    pch = 16,
    xlab = "Fitted values",
    ylab = "Deviance residuals",
    main = "Deviance Residuals"
  )

  abline(h = 0, lty = 2)

  # Graph 7: Cook's distance

  plot(
    cooks.distance(M3),
    type = "h",
    xlab = "Observation",
    ylab = "Cook's distance",
    main = "Cook's Distance"
  )

  abline(
    h = 4 / nrow(ashford),
    lty = 2
  )

  # Graph 8: Standard diagnostic plots

  par(mfrow = c(2, 2))
  plot(M3)
  par(mfrow = c(1, 1))

  dev.off()

  # 9. SAVE FITTED MODELS

  save(
    M0, M1, M2, M3, M4, M3_quasi,
    file = file.path(
      output_folder, "Ashford_Models.RData"
    )
  )

  cat("\nAnalysis completed successfully.\n")
}

# Run the complete analysis
run_analysis()

# Copy the saved R script into the results folder
if (requireNamespace("rstudioapi", quietly = TRUE)) {
  if (rstudioapi::isAvailable()) {
    script_path <- rstudioapi::getSourceEditorContext()$path

    if (nzchar(script_path) && file.exists(script_path)) {
      file.copy(
        script_path,
        file.path(output_folder, "Ashford_Analysis.R"),
        overwrite = TRUE
      )
    }
  }
}

# Display the location of the saved files
cat("\nAll results saved in:\n")
cat(output_folder, "\n")

# Open the results folder on Windows
if (.Platform$OS.type == "windows") {
  shell.exec(normalizePath(output_folder))
}

