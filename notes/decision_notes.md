# Decision Notes

A record of the main decisions made during the group project, why we made them and the results that supported them.

---

# 1. General Project Decisions

## 1.1 – Research Questions

**Date:** 09/12/2026  
**Contributors:** All group members

We agreed to investigate:

1. Which player characteristics are associated with the probability of sustaining an injury during the season?
2. How are match location and opponent strength associated with the number of goals scored by Ashford United?
3. How are match location and opponent strength associated with the number of goals conceded by Ashford United?

These cover player availability, attacking performance and defensive performance. All three can be investigated using the supplied data and statistical methods covered in the module.

---

## 1.2 – Task Allocation

**Date:** 09/12/2026  
**Contributors:** All group members

- Q1: Ned
- Q2: Samira and Abel
- Q3: Mahi and Rohit

We divided the analyses between members but agreed to work together on the interpretation and final report.

---

## 1.3 – Shared Workspace

**Date:** 09/12/2026  
**Contributors:** All group members

We decided to use GitHub to share our work and RStudio for the analysis. The repository is organised into the following folders:

- Data
- Code
- Outputs
- Notes
- Reports

Each member keeps their own R script. Outputs are grouped by type rather than by person so they are easier to find. GitHub also allows us to keep track of changes and individual contributions.

---

# 2. Question 1 – Player Injuries

**Research question:** Which player characteristics are associated with the probability of sustaining an injury during the season?

**Contributor:** Ned  
**Dataset:** `league_players.csv`

## 2.1 –

**Date:**  
**Contributor:** Ned

---

# 3. Question 2 – Goals Scored

**Research question:** How are match location and opponent strength associated with the number of goals scored by Ashford United?

**Contributors:** Samira and Abel  
**Dataset:** `ashford_matches.csv`

---

## 3.1 – Initial Model Choice

**Date:** 09/12/2026  
**Contributors:** Samira and Abel

We chose Poisson regression as our starting model because goals scored is a non-negative count variable.

- **Response variable:** `goals_scored`
- **Explanatory variables:** `home_away` and `opponent_rank`

We agreed to consider other count models if the Poisson assumptions were not supported by the diagnostics.

---

## 3.2 – Data Preparation

**Date:** 09/12/2026  
**Contributor:** Samira

- Checked variable types, missing values, goal counts and opponent rankings.
- Converted `home_away` to a factor with Away as the reference category, allowing the home effect to be interpreted relative to away matches.
- Treated `opponent_rank` as numerical rather than categorical to avoid fitting too many parameters with only 46 matches.

Using Home as the reference category would also have been possible, but Away was more convenient for interpreting home advantage. The suitability of treating rank as numerical was to be checked later.

**Supporting file:**

- `Q2_Samira_goals_scored.R`

---

## 3.3 – Exploratory Statistics

**Date:** 09/12/2026  
**Contributor:** Samira

Examined the distribution of goals, differences between home and away matches and the association between goals and opponent rank.

Spearman correlation was used because rank is ordinal and we were interested in a monotonic association.

**Results:**

- Number of matches: 46
- Mean goals scored: 1.304
- Variance: 1.994
- Mean home goals: 1.739
- Mean away goals: 0.870
- Spearman correlation: 0.289

Home scoring was roughly twice away scoring. The positive correlation suggested that Ashford tended to score more against lower-ranked opponents.

The variance exceeded the mean, so dispersion needed to be checked after fitting the model. One match in which Ashford scored eight goals also stood out.

Both explanatory variables and the eight-goal observation were retained for the initial models.

**Supporting files:**

- `Q2_overall_summary.csv`
- `Q2_home_away_summary.csv`
- `Q2_goal_frequency.csv`
- `Q2_opponent_rank_summary.csv`

---

## 3.4 – Exploratory Graphs

**Date:** 09/12/2026  
**Contributor:** Samira

Produced four exploratory graphs:

- Frequency distribution of goals scored.
- Boxplot of goals scored by match location, including individual observations.
- Scatterplot of goals scored against opponent rank with a fitted Poisson curve.
- Separate fitted curves for home and away matches.

The distribution was right-skewed, with approximately 87% of matches having between zero and two goals. Median goals were 2 at home and 1 away, and home scores were more variable.

The fitted curves suggested a positive association with opponent rank and a possible interaction between rank and match location.

Observation 8 was an 8–0 home win against the opponent ranked 24th. There was no evidence of a data error, so the observation was retained for modelling.

We decided to compare additive and interaction models and check the influence of this match later.

**Supporting files:**

- `Q2_goals_scored_distribution.png`
- `Q2_goals_scored_home_away.png`
- `Q2_goals_scored_opponent_rank.png`
- `Q2_goals_rank_by_location.png`

---

## 3.5 – Candidate Models

**Date:** 09/12/2026  
**Contributor:** Samira

Fitted five Poisson regression models with a log link using all 46 matches.

| Model | Explanatory Variables | AIC |
|---|---|---:|
| M0 | Intercept only | 144.49 |
| M1 | Match location | 139.70 |
| M2 | Opponent rank | 138.23 |
| M3 | Match location + opponent rank | 133.43 |
| M4 | Match location, opponent rank and their interaction | 135.07 |

M0 was used as the baseline. M1 and M2 examined the variables separately, while M3 included both variables. M4 tested whether the association between rank and goals scored differed between home and away matches.

M3 had the lowest AIC.

Under the initial Poisson assumptions:

- Match location was statistically significant (p = 0.01137).
- Opponent rank was statistically significant (p = 0.00507).
- Expected home goals were twice expected away goals at the same opponent rank.
- Each one-position increase in opponent rank was associated with approximately 5.59% higher expected goals at the same match location.
- The interaction in M4 was not statistically significant (p = 0.547).
- M3 had a residual deviance-to-degrees-of-freedom ratio of approximately 1.158.

M3 was the preferred candidate at this stage. Quasi-Poisson regression, negative binomial regression and alternative rank specifications were considered possible alternatives if the diagnostics suggested a problem.

**Supporting files:**

- `Q2_Samira_goals_scored.R`
- `Q2_candidate_model_coefficients.csv`

---

## 3.6 – Model Comparison

**Date:** 09/12/2026  
**Contributor:** Samira

Used AIC, BIC and likelihood ratio tests to compare model fit and complexity.

M3 had the lowest AIC (133.4326) and BIC (138.9186) among the five original models.

**Likelihood ratio tests:**

- Adding opponent rank to M1: p = 0.00405.
- Adding match location to M2: p = 0.00914.
- Comparing M0 with M3: p = 0.000537.
- Adding the interaction to M3: p = 0.54793.

M4 was relatively close under AIC, with a difference of 1.639, but had a higher BIC and there was little statistical evidence supporting the interaction.

M3 was therefore selected as the preferred preliminary model, pending diagnostic and sensitivity checks.

**Supporting files:**

- `Q2_model_comparison.csv`
- `Q2_likelihood_ratio_tests.csv`
- `Q2_model_AIC_comparison.png`

---

## 3.7 – Preliminary Interpretation

**Date:** 09/12/2026  
**Contributor:** Samira

Exponentiated the regression coefficients to obtain expected goal ratios and calculated 95% Wald confidence intervals, rather than reporting log-scale coefficients or p-values alone.

**Match location:**

- Expected goal ratio: 2.000.
- 95% confidence interval: 1.169–3.421.
- p-value: 0.01137.

Expected goals were 100% higher at home, holding opponent rank constant.

**Opponent rank:**

- Expected goal ratio: 1.056.
- 95% confidence interval: 1.016–1.097.
- p-value: 0.00507.

Each one-position increase in opponent rank was associated with approximately 5.59% higher expected goals, holding match location constant.

Both confidence intervals excluded one under the initial Poisson assumptions.

**Model predictions:**

- Expected home goals increased from 0.86 against rank 1 to 3.00 against rank 24.
- Expected away goals increased from 0.43 to 1.50.

Prepared coefficient and prediction tables and plots. The prediction plot seemed particularly useful for the report because it showed fitted means, uncertainty and observed scores, including the eight-goal match.

The results remained preliminary until Abel completed the diagnostics.

**Supporting files:**

- `Q2_preliminary_coefficient_interpretation.csv`
- `Q2_preliminary_model_predictions.csv`
- `Q2_preliminary_selected_predictions.csv`
- `Q2_preliminary_coefficient_plot.png`
- `Q2_preliminary_prediction_plot.png`

---

## 3.8 – Handover to Abel

**Date:** 09/12/2026  
**Contributor:** Samira

Completed the initial data checks, exploratory analysis, candidate models, model comparisons and preliminary interpretation.

Passed M3 and the supporting outputs to Abel to investigate:

- Dispersion and residual behaviour.
- Influence of the eight-goal observation.
- Suitability of treating opponent rank as numerical and linear on the log scale.
- Possible dependence between matches.

We did not want to confirm M3, remove the unusual observation or change the model family before checking the evidence.

**Supporting files:**

- `Q2_Samira_goals_scored.R`
- `Q2_model_comparison.csv`
- `Q2_likelihood_ratio_tests.csv`
- `Q2_preliminary_coefficient_interpretation.csv`
- `Q2_preliminary_prediction_plot.png`
- `Q2_handover.md`

---

## 3.9 – Model Checks and Sensitivity Analysis

**Date:** 20/12/2026  
**Contributor:** Abel (with AI assistance)

Checked M3 following the handover.

### Dispersion

- Pearson dispersion ratio: 0.990.
- Approximate p-value: 0.489.
- Residual deviance ratio: 1.158.
- Approximate p-value: 0.221.

There was no clear evidence of overdispersion, so the negative binomial model was not fitted under the Pearson dispersion check.

### Opponent Rank Specification

Adding a quadratic opponent rank term reduced deviance by 3.449 on one degree of freedom (p = 0.063).

This suggested that the relationship at extreme opponent rankings should be interpreted with caution.

### Influence

Observation 8 had:

- Cook's distance: 0.639.
- Leverage: 0.162.

It was the only observation above the Cook's distance screening threshold of 4/46.

### Sensitivity to Observation 8

| Variable | All Matches: Ratio (95% CI) | Excluding Observation 8: Ratio (95% CI) |
|---|---|---|
| Home vs away | 2.000 (1.169–3.421) | 1.706 (0.975–2.984) |
| Opponent rank | 1.056 (1.016–1.097) | 1.034 (0.993–1.077) |

Both associations remained positive, but after removing the match, both confidence intervals included one. The strength of the statistical evidence was therefore sensitive to this observation.

### Dependence

Opponent names were unavailable, so opponent rank was used as a proxy to form 23 home and away residual pairs.

- Residual correlation: 0.337.
- 95% confidence interval: −0.087 to 0.658.

This was an exploratory assessment and did not establish independence between matches. The optional random-intercept model was not fitted because the `glmmTMB` package was unavailable.

### Recommendation

Abel recommended keeping M3 provisionally, retaining all matches and reporting:

- Sensitivity to observation 8.
- Possible non-linearity in opponent rank.
- Potential dependence between fixtures.

Final model selection was left for joint review.

**Supporting files:**

- `code/Q2_abel_goals_scored.R`
- Q2 files in `outputs/diagnostic plots/`
- `outputs/model comparisons/Q2_opponent_rank_linearity_check.csv`
- `outputs/final figures and tables/Q2_M3_eight_goal_sensitivity_coefficients.csv`

---

## 3.10 – Final Model Selection

**Date:** 29/12/2026  
**Contributors:** Samira and Abel  
**Additional analysis:** Samira

Following Abel's diagnostics, Samira investigated whether the evidence supporting a quadratic opponent rank term depended on observation 8.

Both models were fitted with and without the eight-goal match.

### All 46 Matches

| Model | AIC | BIC | Residual Deviance |
|---|---:|---:|---:|
| Linear | 133.4326 | 138.9186 | 49.7845 |
| Quadratic | 131.9838 | 139.2984 | 46.3357 |

The likelihood ratio test gave:

- Deviance difference: 3.4488.
- Degrees of freedom: 1.
- p-value: 0.0633.

AIC slightly favoured the quadratic model, while BIC slightly favoured the linear model. The evidence supporting the quadratic term did not reach the 5% significance level.

### Excluding Observation 8 (45 Matches)

| Model | AIC | BIC | Residual Deviance |
|---|---:|---:|---:|
| Linear | 122.0967 | 127.5167 | 42.3867 |
| Quadratic | 123.5497 | 130.7764 | 41.8397 |

The likelihood ratio test gave:

- Deviance difference: 0.5470.
- Degrees of freedom: 1.
- p-value: 0.4596.

Both AIC and BIC favoured the linear model after excluding observation 8.

This suggested that the apparent non-linearity was sensitive to the eight-goal match rather than providing strong evidence for a more complex model.

AIC and BIC were only compared between models fitted to the same observations.

### Agreed Final Model

Following joint review, Samira and Abel agreed to:

- Select M3, the additive Poisson regression model with a log link.
- Retain match location and numerical opponent rank.
- Keep Away as the reference category.
- Retain a linear opponent rank term on the log scale.
- Exclude the interaction and quadratic rank terms.
- Retain all 46 matches in the main analysis.
- Use the reduced dataset for sensitivity analysis only.

M3 was simpler than the alternatives, the interaction did not significantly improve fit, and the diagnostics provided no clear evidence of overdispersion.

There was no evidence that observation 8 was erroneous, so removing it from the main analysis was not justified.

We agreed to report the uncertainty around both associations, the influence of the eight-goal match, limitations of numerical opponent rank and potential dependence between fixtures. Findings will be described as associations rather than causal effects.

**Supporting files:**

- `Q2_final_analysis.R`
- `Q2_linearity_sensitivity.csv`
- `Q2_linearity_LRT.csv`
- `Q2_model_comparison.csv`
- `Q2_likelihood_ratio_tests.csv`
- `Q2_opponent_rank_linearity_check.csv`
- `Q2_M3_eight_goal_sensitivity_coefficients.csv`
- Q2 residual and influence diagnostic plots.
- Q2 preliminary coefficient and prediction plots.

**Status:** Final model agreed by Samira and Abel.

---

## 3.11 – Final Outputs

**Date:** 29/12/2026  
**Contributor:** Samira

Consolidated the preliminary results and diagnostic outputs so that the final tables, figures and model all used the agreed M3 specification.

### Final Coefficients

- Home goal ratio: 2.000 (95% CI: 1.169–3.421, p = 0.01137).
- Opponent rank ratio: 1.056 (95% CI: 1.016–1.097, p = 0.00507).

### Final Predictions

Generated 48 predicted means with pointwise 95% confidence intervals, covering all 24 opponent rankings at both match locations.

Selected predictions were extracted for opponent ranks 1, 6, 12, 18 and 24.

### Final Prediction Figure

Created a figure showing:

- Observed match outcomes.
- Separate fitted curves for home and away matches.
- Pointwise 95% confidence intervals for the estimated means.
- The influential eight-goal observation.

The figure was saved in PNG and PDF formats.

### Sensitivity Analysis

Reproduced Abel's earlier coefficient sensitivity analysis.

Excluding observation 8 reduced:

- Home goal ratio from 2.000 to 1.706.
- Opponent rank ratio from 1.056 to 1.034.

Both confidence intervals included one after excluding the observation.

### Final Model Assessment

- Number of matches: 46.
- AIC: 133.433.
- BIC: 138.919.
- Pearson dispersion ratio: 0.990.
- Residual deviance ratio: 1.158.
- Pearson goodness-of-fit p-value: 0.489.
- Deviance goodness-of-fit p-value: 0.221.
- Maximum Cook's distance: 0.639.
- Most influential observation: 8.

The results were consistent with the previous model validation.

The coefficient and sensitivity tables form the basis of the final interpretation. The prediction figure was prioritised for the report rather than including all exploratory and diagnostic outputs within the page limit.

All original scripts and outputs were retained.

**Supporting files:**

- `Q2_final_analysis.R`
- `Q2_final_coefficient_interpretation.csv`
- `Q2_final_model_predictions.csv`
- `Q2_final_selected_predictions.csv`
- `Q2_final_prediction_plot.png`
- `Q2_final_prediction_plot.pdf`
- `Q2_final_sensitivity_analysis.csv`
- `Q2_final_model_assessment.csv`

**Status at this stage:** Final outputs complete. Clean-session reproducibility check and report preparation pending.

---

## 3.12 – Final Code and Reproducibility

**Date:** 29/12/2026  
**Contributor:** Samira

Consolidated the final analysis in `Q2_final_analysis.R` so that it could be run without relying on objects from previous RStudio sessions.

The script includes:

- Package loading and data preparation.
- Automatic output folder creation.
- Dataset validation checks.
- Relative file paths.
- Model convergence and sample size checks.
- Checks on output files and table dimensions.
- Numerical checks for key results.
- R session and package information.

Restarted R and ran the complete script. Initially, it failed because the working directory was outside the repository. This was resolved by running the script from the project root without adding a computer-specific path to the saved code.

### Reproducibility Checks

- All nine expected output files were generated.
- All four fitted models converged.
- 46 matches were retained in the main analysis.
- 45 matches were included in the reduced analysis.
- The coefficient table contained two explanatory variables.
- The complete prediction table contained 48 predictions.
- The selected prediction table contained 10 predictions.
- The coefficient sensitivity table contained four results.
- The model assessment table contained 16 statistics.
- AIC, BIC, goal ratios and Pearson dispersion matched the previous results.
- Observation 8 was again identified as the most influential match.
- The final prediction figure was successfully regenerated.

All programmed reproducibility checks passed.

The consolidated script was retained for the final analysis, while the original scripts were kept as a record of separate contributions and the development of the analysis.

**Supporting files:**

- `Q2_final_analysis.R`
- `Q2_session_info.txt`
- Final Q2 analytical outputs.
- R console reproducibility checks.

**Status:** Final analysis, outputs and reproducibility checks complete.

---

## 3.13 – Report Appendix

**Date:** 29/12/2026  
**Agreed by:** Samira and Abel  
**Verified by:** Samira

We agreed to combine the individual analysis scripts and final analysis into one reproducible Q2 appendix script, while keeping all original scripts in GitHub.

This avoids repeating code in the report and allows the assessor to reproduce the reported numerical results, model comparisons, confidence intervals and figures from the original dataset.

Samira ran the complete appendix script successfully on 29/12/2026. The reported numerical results were reproduced, both figures were generated and session information was recorded.

**Status:** Q2 appendix code completed and verified.

---

# 4. Question 3 – Goals Conceded

**Research question:** How are match location and opponent strength associated with the number of goals conceded by Ashford United?

**Contributors:** Mahi and Rohit  
**Dataset:** `ashford_matches.csv`

## 4.1 –

**Date:**  
**Contributors:** Mahi and Rohit

---

Group members should update their relevant sections as the project progresses and record their individual contributions separately in the `who_did_what.md` file.
