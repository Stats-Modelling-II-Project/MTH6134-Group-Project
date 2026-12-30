# [QUESTION 2: Final Analysis] How are match location and opponent strength associated with the number of goals scored by Ashford United?
# [CONTRIBUTORS] Samira


# [1] LOAD DATA AND PREPARE VARIABLES 
q2_data <- read.csv("data/ashford_matches.csv")

q2_data$home_away <- factor(
  q2_data$home_away,
  levels = c("Away", "Home")
)

# Check data
str(q2_data)
colSums(is.na(q2_data))


# [2] COMPARE LINEAR AND QUADTRATIC RANK SPECIFICATIONS 
# Additive Poisson model
m_linear <- glm(
  goals_scored ~ home_away + opponent_rank,
  family = poisson(link = "log"),
  data = q2_data
)

# Quadratic Poisson model
m_quadratic <- glm(
  goals_scored ~ home_away + opponent_rank +
    I(opponent_rank^2),
  family = poisson(link = "log"),
  data = q2_data
)

# Compare models using AIC and BIC
AIC(m_linear, m_quadratic)
BIC(m_linear, m_quadratic)

# Likelihood ratio test
anova(m_linear, m_quadratic, test = "Chisq")


# [3] SENSITIVITY OF THE RANK SPECIFICATION
# Identify the eight-goal observation
influential_row <- which(
  q2_data$goals_scored == 8
)

print(q2_data[influential_row, ])

# Exclude the observation for sensitivity analysis only
q2_reduced <- q2_data[-influential_row, ]

# Confirm sample sizes
nrow(q2_data)
nrow(q2_reduced)

# Linear model without influential observation
m_linear_reduced <- glm(
  goals_scored ~ home_away + opponent_rank,
  family = poisson(link = "log"),
  data = q2_reduced
)

# Quadratic model without influential observation
m_quadratic_reduced <- glm(
  goals_scored ~ home_away + opponent_rank +
    I(opponent_rank^2),
  family = poisson(link = "log"),
  data = q2_reduced
)

# Compare reduced-data models
AIC(m_linear_reduced, m_quadratic_reduced)
BIC(m_linear_reduced, m_quadratic_reduced)

# Likelihood ratio test
anova(
  m_linear_reduced,
  m_quadratic_reduced,
  test = "Chisq"
)


# [4] SUMMARISE MODEL SPECIFICATION SENSITIVITY 
linearity_sensitivity <- data.frame(
  Dataset = c(
    "All matches",
    "All matches",
    "Excluding eight-goal match",
    "Excluding eight-goal match"
  ),
  Model = c(
    "Linear",
    "Quadratic",
    "Linear",
    "Quadratic"
  ),
  Observations = c(
    nobs(m_linear),
    nobs(m_quadratic),
    nobs(m_linear_reduced),
    nobs(m_quadratic_reduced)
  ),
  AIC = c(
    AIC(m_linear),
    AIC(m_quadratic),
    AIC(m_linear_reduced),
    AIC(m_quadratic_reduced)
  ),
  BIC = c(
    BIC(m_linear),
    BIC(m_quadratic),
    BIC(m_linear_reduced),
    BIC(m_quadratic_reduced)
  ),
  Residual_Deviance = c(
    deviance(m_linear),
    deviance(m_quadratic),
    deviance(m_linear_reduced),
    deviance(m_quadratic_reduced)
  )
)

print(linearity_sensitivity)


# [5] SAVE SENSITIVITY ANALYSIS RESULTS 
dir.create(
  "outputs/model comparisons",
  recursive = TRUE,
  showWarnings = FALSE
)

write.csv(
  linearity_sensitivity,
  "outputs/model comparisons/Q2_linearity_sensitivity.csv",
  row.names = FALSE
)

# Save likelihood ratio test results
lrt_full <- anova(
  m_linear, m_quadratic,
  test = "Chisq"
)

lrt_reduced <- anova(
  m_linear_reduced, m_quadratic_reduced,
  test = "Chisq"
)

linearity_lrt <- data.frame(
  Dataset = c(
    "All matches",
    "Excluding eight-goal match"
  ),
  Observations = c(46, 45),
  DF = c(1, 1),
  Deviance_Difference = c(
    lrt_full$Deviance[2],
    lrt_reduced$Deviance[2]
  ),
  P_Value = c(
    lrt_full[2, "Pr(>Chi)"],
    lrt_reduced[2, "Pr(>Chi)"]
  )
)

print(linearity_lrt)

write.csv(
  linearity_lrt,
  "outputs/model comparisons/Q2_linearity_LRT.csv",
  row.names = FALSE
)


# [6] FINAL COEFFICIENT INTERPRETATION
# Extract final model coefficients
coef_summary <- summary(m_linear)$coefficients

# Create final coefficient interpretation table
final_coefficients <- data.frame(
  Variable = rownames(coef_summary),
  Estimate = coef_summary[, 1],
  Standard_Error = coef_summary[, 2],
  Goal_Ratio = exp(coef_summary[, 1]),
  Lower_95_CI = exp(coef_summary[, 1] -
                      1.96 * coef_summary[, 2]),
  Upper_95_CI = exp(coef_summary[, 1] +
                      1.96 * coef_summary[, 2]),
  P_Value = coef_summary[, 4],
  Percentage_Change = 
    (exp(coef_summary[, 1]) - 1) * 100,
  row.names = NULL
)

# Remove intercept from interpretation table
final_coefficients <- final_coefficients[
  final_coefficients$Variable != "(Intercept)", ]

# Display final results
print(final_coefficients)

# Save final coefficient interpretation table
write.csv(
  final_coefficients,
  "outputs/final figures and tables/Q2_final_coefficient_interpretation.csv",
  row.names = FALSE
)


# [7] FINAL MODEL PREDICTIONS
# Create prediction dataset
final_predictions <- expand.grid(
  opponent_rank = 1:24,
  home_away = factor(
    c("Away", "Home"),
    levels = c("Away", "Home")
  )
)

# Generate predictions on the log scale
pred <- predict(
  m_linear,
  newdata = final_predictions,
  type = "link",
  se.fit = TRUE
)

# Transform predictions to the response scale
final_predictions$Predicted_Goals <- exp(pred$fit)

# Calculate 95% confidence intervals
final_predictions$Lower_95_CI <- exp(
  pred$fit - 1.96 * pred$se.fit
)

final_predictions$Upper_95_CI <- exp(
  pred$fit + 1.96 * pred$se.fit
)

# Display predictions
print(final_predictions)

# Extract selected opponent rankings
final_selected_predictions <- subset(
  final_predictions,
  opponent_rank %in% c(1, 6, 12, 18, 24)
)

# Order by opponent rank and match location
final_selected_predictions <- final_selected_predictions[
  order(
    final_selected_predictions$opponent_rank,
    final_selected_predictions$home_away
  ), 
]

# Display selected predictions
print(final_selected_predictions)

# Save complete prediction table
write.csv(
  final_predictions,
  "outputs/final figures and tables/Q2_final_model_predictions.csv",
  row.names = FALSE
)

# Save selected prediction table
write.csv(
  final_selected_predictions,
  "outputs/final figures and tables/Q2_final_selected_predictions.csv",
  row.names = FALSE
)


# [8] FINAL PREDICTION FIGURE
library(ggplot2)

final_prediction_plot <- ggplot() +
  
  # 95% confidence intervals
  geom_ribbon(
    data = final_predictions,
    aes(
      x = opponent_rank,
      ymin = Lower_95_CI,
      ymax = Upper_95_CI,
      fill = home_away
    ),
    alpha = 0.15
  ) +
  
  # Observed match outcomes
  geom_point(
    data = q2_data,
    aes(
      x = opponent_rank,
      y = goals_scored,
      colour = home_away
    ),
    alpha = 0.6,
    size = 2
  ) +
  
  # Predicted mean goals
  geom_line(
    data = final_predictions,
    aes(
      x = opponent_rank,
      y = Predicted_Goals,
      colour = home_away,
      linetype = home_away
    ),
    linewidth = 1
  ) +
  
  scale_colour_manual(
    values = c("Away" = "#0072B2", "Home" = "#D55E00")
  ) +
  
  scale_fill_manual(
    values = c("Away" = "#0072B2", "Home" = "#D55E00")
  ) +
  
  scale_x_continuous(
    breaks = c(1, 6, 12, 18, 24)
  ) +
  
  scale_y_continuous(
    breaks = 0:8
  ) +
  
  labs(
    x = "Opponent rank (1 = strongest, 24 = weakest)",
    y = "Goals scored",
    colour = "Match location",
    fill = "Match location",
    linetype = "Match location"
  ) +
  
  theme_minimal(base_size = 12) +
  
  theme(
    legend.position = "bottom",
    panel.grid.minor = element_blank(),
    axis.title = element_text(face = "bold")
  )

print(final_prediction_plot)

# Save final prediction figure as PNG
ggsave(
  filename = "outputs/final figures and tables/Q2_final_prediction_plot.png",
  plot = final_prediction_plot,
  width = 7,
  height = 4.5,
  dpi = 300,
  bg = "white"
)

# Save final prediction figure as PDF
ggsave(
  filename = "outputs/final figures and tables/Q2_final_prediction_plot.pdf",
  plot = final_prediction_plot,
  width = 7,
  height = 4.5,
  bg = "white"
)


# [9] FINAL SENSITIVITY ANALYSIS TABLE
# Function to extract model results
extract_sensitivity <- function(model, dataset_label) {
  
  coefs <- summary(model)$coefficients
  
  results <- data.frame(
    Dataset = dataset_label,
    Observations = nobs(model),
    Variable = rownames(coefs),
    Estimate = coefs[, 1],
    Standard_Error = coefs[, 2],
    Goal_Ratio = exp(coefs[, 1]),
    Lower_95_CI = exp(coefs[, 1] - 1.96 * coefs[, 2]),
    Upper_95_CI = exp(coefs[, 1] + 1.96 * coefs[, 2]),
    P_Value = coefs[, 4],
    row.names = NULL
  )
  
  results <- results[
    results$Variable != "(Intercept)", ]
  
  return(results)
}

# Extract results from both models
final_sensitivity <- rbind(
  extract_sensitivity(
    m_linear,
    "All 46 matches"
  ),
  extract_sensitivity(
    m_linear_reduced,
    "Excluding observation 8"
  )
)

# Display results
print(final_sensitivity)

# Save final sensitivity analysis table
write.csv(
  final_sensitivity,
  "outputs/final figures and tables/Q2_final_sensitivity_analysis.csv",
  row.names = FALSE
)


# [10] FINAL MODEL ASSESSMENT SUMMARY
# Calculate Pearson chi-squared statistic
pearson_chisq <- sum(
  residuals(m_linear, type = "pearson")^2
)

# Extract residual degrees of freedom
residual_df <- df.residual(m_linear)

# Calculate dispersion ratios
pearson_dispersion <- pearson_chisq / residual_df

deviance_dispersion <- deviance(m_linear) / residual_df

# Calculate approximate goodness-of-fit p-values
pearson_p <- pchisq(
  pearson_chisq,
  df = residual_df,
  lower.tail = FALSE
)

deviance_p <- pchisq(
  deviance(m_linear),
  df = residual_df,
  lower.tail = FALSE
)

# Calculate influence diagnostics
cook_values <- cooks.distance(m_linear)
leverage_values <- hatvalues(m_linear)

# Create final model assessment table
final_model_assessment <- data.frame(
  Statistic = c(
    "Number of observations",
    "Number of estimated coefficients",
    "AIC",
    "BIC",
    "Residual deviance",
    "Residual degrees of freedom",
    "Pearson chi-squared",
    "Pearson dispersion ratio",
    "Pearson goodness-of-fit p-value",
    "Deviance dispersion ratio",
    "Deviance goodness-of-fit p-value",
    "Maximum Cook's distance",
    "Most influential observation",
    "Maximum leverage",
    "Cook's distance screening threshold",
    "Observations exceeding Cook's threshold"
  ),
  Value = c(
    nobs(m_linear),
    length(coef(m_linear)),
    AIC(m_linear),
    BIC(m_linear),
    deviance(m_linear),
    residual_df,
    pearson_chisq,
    pearson_dispersion,
    pearson_p,
    deviance_dispersion,
    deviance_p,
    max(cook_values),
    which.max(cook_values),
    max(leverage_values),
    4 / nobs(m_linear),
    sum(cook_values > 4 / nobs(m_linear))
  )
)

# Display final model assessment
print(final_model_assessment)

# Save final model assessment summary
write.csv(
  final_model_assessment,
  "outputs/final figures and tables/Q2_final_model_assessment.csv",
  row.names = FALSE
)

capture.output()


# [11] FINAL RESIDUAL DIAGNOSTIC FIGURE
pdf(
  "outputs/final figures and tables/Q2_final_diagnostic_plot.pdf",
  width = 7,
  height = 2.8
)

par(
  mfrow = c(1, 2),
  mar = c(4, 4, 1, 1),
  cex = 0.85
)

# Standardised deviance residuals
std_res <- rstandard(
  m_linear,
  type = "deviance"
)

# Residuals against fitted values
plot(
  fitted(m_linear),
  std_res,
  xlab = "Fitted values",
  ylab = "Std. deviance residuals",
  pch = 19,
  cex = 0.7
)

abline(h = 0, lty = 2)

# Normal Q-Q plot
qqnorm(
  std_res,
  main = "",
  pch = 19,
  cex = 0.7
)

qqline(std_res, col = "red")

dev.off()


# [12] DESCRIPTIVE STATISTICS BY OPPONENT STRENGTH
q2_data$rank_group <- cut(
  q2_data$opponent_rank,
  breaks = c(0, 8, 16, 24),
  labels = c("1-8", "9-16", "17-24")
)

rank_group_stats <- aggregate(
  goals_scored ~ rank_group + home_away,
  data = q2_data,
  FUN = mean
)

rank_group_overall <- aggregate(
  goals_scored ~ rank_group,
  data = q2_data,
  FUN = mean
)

print(rank_group_stats)
print(rank_group_overall)
