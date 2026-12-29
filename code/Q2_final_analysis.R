# ============================================================
# Question 2 - Final Analysis
# Goals scored by Ashford United
# Contributors: Samira and Abel
# ============================================================

# 1. Load data and prepare variables

q2_data <- read.csv("data/ashford_matches.csv")

q2_data$home_away <- factor(
  q2_data$home_away,
  levels = c("Away", "Home")
)

# Check data
str(q2_data)
colSums(is.na(q2_data))

# 2. Compare linear and quadratic rank specifications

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

# 3. Sensitivity of the rank specification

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

# 4. Summarise model specification sensitivity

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

# 5. Save sensitivity analysis results

dir.create(
  "outputs/model_comparisons",
  recursive = TRUE,
  showWarnings = FALSE
)

write.csv(
  linearity_sensitivity,
  "outputs/model_comparisons/Q2_linearity_sensitivity.csv",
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
  "outputs/model_comparisons/Q2_linearity_LRT.csv",
  row.names = FALSE
)

