# MTH6134 group project - Analysis 2: Goals scored (Samira and Abel)
# How are match location and opponent strength associated with the number of goals scored by Ashford United?
# Run from the repository root. Required package: ggplot2.


# [1] DATA PREPERATION AND DESCRIPTIVE STATISTICS
if (!requireNamespace("ggplot2", quietly = TRUE)) {
  stop("Install ggplot2 using install.packages('ggplot2').")
}
library(ggplot2)
data_file <- "data/ashford_matches.csv"
if (!file.exists(data_file)) stop("Run from the repository root.")
out <- "outputs/q2 appendix"
dir.create(out, recursive = TRUE, showWarnings = FALSE)

save_table <- function(x, name) {
  print(x)
  write.csv(x, file.path(out, name), row.names = FALSE)
}

q2_data <- read.csv(data_file)
required <- c("goals_scored", "home_away", "opponent_rank")
stopifnot(all(required %in% names(q2_data)))
print(colSums(is.na(q2_data)))
stopifnot(!anyNA(q2_data[required]),
          all(q2_data$goals_scored >= 0),
          all(q2_data$goals_scored %% 1 == 0),
          all(q2_data$opponent_rank %in% 1:24),
          all(q2_data$home_away %in% c("Away", "Home")))
q2_data$home_away <- factor(q2_data$home_away,
                            levels = c("Away", "Home"))
print(dim(q2_data))
print(table(q2_data$home_away))
print(with(q2_data, table(opponent_rank, home_away)))

describe <- function(x) {
  c(Matches = length(x), Total_Goals = sum(x),
    Mean = mean(x), SD = sd(x), Variance = var(x),
    Zero_Goal_Matches = sum(x == 0))
}
print(describe(q2_data$goals_scored))
by_location <- do.call(rbind, lapply(
  split(q2_data$goals_scored, q2_data$home_away), describe))
save_table(data.frame(Location = rownames(by_location),
                      by_location, row.names = NULL),
           "Q2_location_summary.csv")

q2_data$rank_group <- cut(q2_data$opponent_rank,
  breaks = c(0, 8, 16, 24), labels = c("1-8", "9-16", "17-24"))
save_table(aggregate(goals_scored ~ rank_group, q2_data, mean),
           "Q2_rank_group_summary.csv")
save_table(aggregate(goals_scored ~ rank_group + home_away,
                     q2_data, mean), "Q2_rank_location_summary.csv")


# [2] INITIAL POISSON MODEL SELECTION (report Table 1)
m0 <- glm(goals_scored ~ 1, poisson("log"), q2_data)
m1 <- glm(goals_scored ~ home_away, poisson("log"), q2_data)
m2 <- glm(goals_scored ~ opponent_rank, poisson("log"), q2_data)
m3 <- glm(goals_scored ~ home_away + opponent_rank,
          poisson("log"), q2_data)
m4 <- glm(goals_scored ~ home_away * opponent_rank,
          poisson("log"), q2_data)

models <- list(M0 = m0, M1 = m1, M2 = m2, M3 = m3, M4 = m4)
stopifnot(all(vapply(models, function(m) m$converged, logical(1))))
comparison <- data.frame(Model = names(models),
  AIC = sapply(models, AIC), BIC = sapply(models, BIC))
comparison$Delta_AIC <- comparison$AIC - min(comparison$AIC)
save_table(comparison, "Q2_model_comparison.csv")

lrt <- function(smaller, larger, label) {
  a <- anova(smaller, larger, test = "Chisq")
  data.frame(Comparison = label, DF = a$Df[2],
             Deviance_Difference = a$Deviance[2],
             P_Value = a[2, "Pr(>Chi)"])
}
save_table(rbind(lrt(m0, m1, "M0 vs M1"),
                 lrt(m0, m2, "M0 vs M2"),
                 lrt(m1, m3, "M1 vs M3"),
                 lrt(m2, m3, "M2 vs M3"),
                 lrt(m3, m4, "M3 vs M4"),
                 lrt(m0, m3, "M0 vs M3")),
           "Q2_likelihood_ratio_tests.csv")

                     
# [3] RANK LINEARITY AND SENSITIVITY TO THE EIGHT-GOAL MATCH
m_quadratic <- update(m3, . ~ . + I(opponent_rank^2))
influential_row <- which(q2_data$goals_scored == 8)
stopifnot(length(influential_row) == 1)
print(q2_data[influential_row, ])
q2_reduced <- q2_data[-influential_row, ]
m3_reduced <- update(m3, data = q2_reduced)
m_quad_reduced <- update(m_quadratic, data = q2_reduced)
print(AIC(m3, m_quadratic))
print(BIC(m3, m_quadratic))
print(AIC(m3_reduced, m_quad_reduced))
print(BIC(m3_reduced, m_quad_reduced))
save_table(rbind(lrt(m3, m_quadratic, "All matches"),
                 lrt(m3_reduced, m_quad_reduced, "Without eight goals")),
           "Q2_linearity_LRT.csv")

                     
# [4] SELECTED MODEL: M3 WITH ALL MATCHES (report Table 2)
# Exponentiated coefficients and Wald 95% confidence intervals.
coefficient_table <- function(model) {
  s <- summary(model)$coefficients
  data.frame(Variable = rownames(s), Estimate = s[, 1],
    Standard_Error = s[, 2], P_Value = s[, 4],
    Goal_Ratio = exp(s[, 1]),
    Lower_95_CI = exp(s[, 1] - 1.96 * s[, 2]),
    Upper_95_CI = exp(s[, 1] + 1.96 * s[, 2]),
    Percentage_Change = 100 * (exp(s[, 1]) - 1),
    row.names = NULL)
}
full_coef <- coefficient_table(m3)
print(full_coef)
save_table(subset(full_coef, Variable != "(Intercept)"),
           "Q2_final_coefficient_interpretation.csv")
sensitivity <- rbind(
  data.frame(Dataset = "All matches", full_coef),
  data.frame(Dataset = "Without eight goals",
             coefficient_table(m3_reduced)))
save_table(subset(sensitivity, Variable != "(Intercept)"),
           "Q2_final_sensitivity_analysis.csv")

                     
# [5] EXPECTED GOALS AND POINTWISE 95% CONFIDENCE INTERVALS
final_predictions <- expand.grid(opponent_rank = 1:24,
  home_away = factor(c("Away", "Home"), levels = c("Away", "Home")))
pred <- predict(m3, newdata = final_predictions,
                type = "link", se.fit = TRUE)
final_predictions$Predicted_Goals <- exp(pred$fit)
final_predictions$Lower_95_CI <- exp(pred$fit - 1.96 * pred$se.fit)
final_predictions$Upper_95_CI <- exp(pred$fit + 1.96 * pred$se.fit)
save_table(final_predictions, "Q2_final_model_predictions.csv")
print(subset(final_predictions, opponent_rank == 12))

# [Figure 1] observations, fitted means and confidence intervals
final_prediction_plot <- ggplot() +
  geom_ribbon(data = final_predictions,
    aes(x = opponent_rank, ymin = Lower_95_CI,
        ymax = Upper_95_CI, fill = home_away), alpha = 0.15) +
  geom_point(data = q2_data,
    aes(x = opponent_rank, y = goals_scored, colour = home_away),
    alpha = 0.6, size = 2) +
  geom_line(data = final_predictions,
    aes(x = opponent_rank, y = Predicted_Goals,
        colour = home_away, linetype = home_away), linewidth = 1) +
  scale_colour_manual(values = c(Away = "#0072B2", Home = "#D55E00")) +
  scale_fill_manual(values = c(Away = "#0072B2", Home = "#D55E00")) +
  scale_x_continuous(breaks = c(1, 6, 12, 18, 24)) +
  scale_y_continuous(breaks = 0:8) +
  labs(x = "Opponent rank (1 = strongest, 24 = weakest)",
       y = "Goals scored", colour = "Match location",
       fill = "Match location", linetype = "Match location") +
  theme_minimal(base_size = 12) +
  theme(legend.position = "bottom", panel.grid.minor = element_blank(),
        axis.title = element_text(face = "bold"))
ggsave(file.path(out, "Q2_final_prediction_plot.pdf"),
       final_prediction_plot, width = 7, height = 4.5, bg = "white")

                     
# [6] GOODNESS OF FIT, DISPERSION AND INFLUENCE
pearson <- sum(residuals(m3, type = "pearson")^2)
df <- df.residual(m3)
stat <- c(pearson, deviance(m3))
save_table(data.frame(Check = c("Pearson", "Deviance"),
  Statistic = stat, DF = df, Ratio = stat / df,
  P_Value = pchisq(stat, df, lower.tail = FALSE)),
  "Q2_dispersion_goodness_of_fit.csv")
cook <- cooks.distance(m3)
leverage <- hatvalues(m3)
print(c(Cook_threshold = 4 / nobs(m3),
        Largest_Cook = max(cook), Most_influential_row = which.max(cook),
        Largest_leverage = max(leverage)))
save_table(data.frame(Observation = seq_len(nrow(q2_data)),
  q2_data[required], Cook_distance = cook, Leverage = leverage),
  "Q2_influence.csv")

# [Figure 2] standardised deviance residuals and normal Q-Q plot
pdf(file.path(out, "Q2_final_diagnostic_plot.pdf"), width = 7, height = 2.8)
par(mfrow = c(1, 2), mar = c(4, 4, 1, 1), cex = 0.85)
std_res <- rstandard(m3, type = "deviance")
plot(fitted(m3), std_res, xlab = "Fitted values",
     ylab = "Std. deviance residuals", pch = 19, cex = 0.7)
abline(h = 0, lty = 2)
qqnorm(std_res, main = "", pch = 19, cex = 0.7)
qqline(std_res, col = "red")
dev.off()

                     
# [7] EXPLANORATORY PAIRED-RESIDUAL CHECK (dependence limitation)
# Opponent rank is a substitute variable for opponent identity within this season.
paired <- data.frame(opponent_rank = q2_data$opponent_rank,
  home_away = q2_data$home_away, residual = residuals(m3, type = "pearson"))
home <- subset(paired, home_away == "Home", c(opponent_rank, residual))
away <- subset(paired, home_away == "Away", c(opponent_rank, residual))
stopifnot(!anyDuplicated(home$opponent_rank),
          !anyDuplicated(away$opponent_rank))
pairs <- merge(home, away, by = "opponent_rank", suffixes = c("_home", "_away"))
print(nrow(pairs))
print(cor.test(pairs$residual_home, pairs$residual_away))
# This exploratory check does not establish independence.
# A mixed model is proposed as future work, not used in the report.


# [8] RECORD R AND PACKAGE VERSIONS FOR REPRODUCIBILITY 
capture.output(sessionInfo(), file = file.path(out, "Q2_session_info.txt"))
