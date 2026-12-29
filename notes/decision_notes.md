
# Decision Notes

This document records the decisions made throughout the MTH6134 group project, including statistical justifications, alternatives considered, evaluation and supporting evidence. It will be updated throughout the project to maintain a transparent record of how each analysis developed.

---

# 1. General Project Decisions

## Decision 1.1 – Research Question Selection

**Date:** 09/12/2026  
**Contributors:** All group members

### Decision

Investigate the following three research questions:

1. Which player characteristics are associated with the probability of sustaining an injury during the season?
2. How are match location and opponent strength associated with the number of goals scored by Ashford United?
3. How are match location and opponent strength associated with the number of goals conceded by Ashford United?

### Justification

The questions investigate three distinct but complementary aspects of football performance:

- Player availability.
- Attacking performance.
- Defensive performance.

Each question can be investigated using the available datasets and statistical methods covered in the module.

---

## Decision 1.2 – Allocation of Responsibilities

**Date:** 09/12/2026  
**Contributors:** All group members

### Decision

Allocate responsibilities as follows:

- **Question 1:** Ned
- **Question 2:** Samira and Abel
- **Question 3:** Mahi and Rohit

All members will contribute to the preparation, review and completion of the final group report.

### Justification

This allocation allows members to take responsibility for specific analyses while collaborating on statistical interpretation and report preparation.

---

## Decision 1.3 – Shared Workspace and Reproducibility

**Date:** 09/12/2026  
**Contributors:** All group members

### Decision

Use GitHub as the shared workspace and RStudio for statistical analysis.

Organise the repository into the following folders:

- Data
- Code
- Outputs
- Notes
- Reports

Each member will maintain their own R script, while analytical outputs will be organised into shared folders according to output type.

### Justification

This structure supports:

- Collaboration.
- Version control.
- Reproducibility.
- Documentation of individual contributions.
- Accessibility of analytical outputs.

### Final Decision

Maintain one shared GitHub repository throughout the project.

---

# 2. Question 1 – Player Injuries

**Research question:** Which player characteristics are associated with the probability of sustaining an injury during the season?

**Contributor:** Ned  
**Dataset:** `league_players.csv`

## Decision 2.1 

**Date:** 
**Contributor:** Ned

---

# 3. Question 2 – Goals Scored

**Research question:** How are match location and opponent strength associated with the number of goals scored by Ashford United?

**Contributors:** Samira and Abel  
**Dataset:** `ashford_matches.csv`

## Decision 3.1 – Initial Model Choice

**Date:** 09/12/2026  
**Contributors:** Samira and Abel

### Decision

Investigate Poisson regression as the initial modelling approach.

**Response variable:**

- `goals_scored`

**Explanatory variables:**

- `home_away`
- `opponent_rank`

### Justification

Goals scored is a non-negative integer count variable. Poisson regression provides an appropriate starting point for investigating its association with match location and opponent strength.

### Alternatives Considered

Alternative count regression models may be considered if diagnostic assessment indicates that Poisson regression is unsuitable.

### Final Decision

Proceed with Poisson regression, subject to model comparison and diagnostic assessment.

---

## Decision 3.2 – Data Preparation and Variable Coding

**Date:** 09/12/2026  
**Contributor:** Samira

### Decision

- Retain `goals_scored` as the count response.
- Convert `home_away` into a categorical factor.
- Use Away as the reference category.
- Initially treat `opponent_rank` as numerical.

### Justification

Using Away as the reference category allows home advantage to be interpreted relative to away matches. Treating opponent rank as numerical provides a parsimonious modelling approach given the limited sample size of 46 matches.

### Alternatives Considered

- Using Home as the reference category.
- Treating opponent rank as a categorical variable.

### Evaluation

Variable types, missing values, valid goal counts and opponent rankings were checked during data preparation. The suitability of treating opponent rank as numerical will be assessed during subsequent analysis.

### Final Decision

Retain the proposed variable coding for exploratory analysis and initial candidate models.

### Supporting Evidence

- `Q2_Samira_goals_scored.R`

---

## Decision 3.3 – Exploratory Statistical Analysis

**Date:** 09/12/2026  
**Contributor:** Samira

### Decision

Examine:

- Overall scoring performance.
- Descriptive statistics by match location.
- Frequency distribution of goals scored.
- Association between opponent rank and goals scored.
- Preliminary evidence of overdispersion.

Use Spearman correlation to investigate the monotonic association between opponent rank and goals scored.

### Justification

Exploratory statistics provide an initial understanding of the response distribution, potential home advantage and the association between opponent strength and attacking performance. Comparing the mean and variance provides a preliminary indication of potential overdispersion.

### Evaluation and Findings

- Number of matches: 46.
- Mean goals scored: 1.304.
- Variance of goals scored: 1.994.
- Mean home goals: 1.739.
- Mean away goals: 0.870.
- Spearman correlation: 0.289.

The variance exceeded the mean, suggesting potential overdispersion. Average home goals were approximately twice average away goals, indicating a potential home advantage. The Spearman correlation suggested a weak positive monotonic association between opponent rank and goals scored. One unusual observation involving eight goals scored was identified.

### Final Decision

- Retain match location and opponent rank as candidate explanatory variables.
- Retain the eight-goal observation for initial modelling.
- Investigate overdispersion and observation influence during model diagnostics.

### Supporting Evidence

- `Q2_overall_summary.csv`
- `Q2_home_away_summary.csv`
- `Q2_goal_frequency.csv`
- `Q2_opponent_rank_summary.csv`

---

## Decision 3.4 – Exploratory Visualisations

**Date:** 09/12/2026  
**Contributor:** Samira

### Decision

Produce four exploratory visualisations:

1. Frequency distribution of goals scored.
2. Boxplot of goals scored by match location, including individual observations.
3. Scatterplot of goals scored against opponent rank with an exploratory Poisson regression curve.
4. Location-specific Poisson regression curves.

### Justification

Visual exploration complements descriptive statistics and helps identify:

- Distributional patterns.
- Differences between home and away performance.
- Unusual observations.
- Potential relationships and interactions.

### Evaluation and Findings

- The distribution of goals scored was positively skewed.
- Approximately 87% of matches involved between zero and two goals.
- Median home goals were 2, compared with 1 for away matches.
- Home scoring performance exhibited greater overall variability.
- Exploratory regression curves indicated a positive association between opponent rank and goals scored.
- Location-specific curves suggested a potential interaction between match location and opponent rank.

Observation 8 was identified as an 8–0 home victory against the opponent ranked 24th. Although unusual, there was no evidence that the observation was erroneous.

### Final Decision

Compare additive and interaction Poisson regression models. Retain the eight-goal observation for initial modelling and assess its influence through diagnostic and sensitivity analyses.

### Supporting Evidence

- `Q2_goals_scored_distribution.png`
- `Q2_goals_scored_home_away.png`
- `Q2_goals_scored_opponent_rank.png`
- `Q2_goals_rank_by_location.png`

---

## Decision 3.5 – Candidate Model Specifications

**Date:** 09/12/2026  
**Contributor:** Samira

### Decision

Fit five candidate Poisson regression models using a log link function:

- **M0:** Intercept-only model.
- **M1:** Match location only.
- **M2:** Opponent rank only.
- **M3:** Match location and opponent rank.
- **M4:** Match location, opponent rank and their interaction.

### Justification

- M0 provides a baseline for comparison.
- M1 and M2 investigate each explanatory variable separately.
- M3 allows both explanatory variables to be considered simultaneously.
- M4 investigates whether the association between opponent rank and goals scored differs between home and away matches.

### Alternatives Considered

- Negative binomial regression.
- Quasi-Poisson regression.
- Alternative functional forms for opponent rank.

These alternatives may be investigated if supported by subsequent diagnostic assessment.

### Evaluation and Findings

All five models were fitted using 46 match observations.

**AIC results:**

- M0: 144.49
- M1: 139.70
- M2: 138.23
- M3: 133.43
- M4: 135.07

M3 achieved the lowest AIC.

Under the initial Poisson assumptions:

- Match location was statistically significant (p = 0.01137).
- Opponent rank was statistically significant (p = 0.00507).
- Expected home goals were approximately twice expected away goals, holding opponent rank constant.
- A one-position increase in opponent rank was associated with approximately 5.59% higher expected goals, holding location constant.
- The interaction term in M4 was not statistically significant (p = 0.547).

The residual deviance-to-degrees-of-freedom ratio for M3 was approximately 1.158.

### Final Decision

Retain M3 as the preferred preliminary candidate and conduct formal model comparison before diagnostic assessment.

### Supporting Evidence

- `Q2_Samira_goals_scored.R`
- `Q2_candidate_model_coefficients.csv`

---

## Decision 3.6 – Model Comparison and Initial Selection

**Date:** 09/12/2026  
**Contributor:** Samira

### Decision

Compare the five candidate models using:

- Akaike Information Criterion (AIC).
- Bayesian Information Criterion (BIC).
- Likelihood ratio tests between nested models.

### Justification

AIC and BIC assess the balance between model fit and complexity. Likelihood ratio tests assess whether additional explanatory terms significantly improve model fit under the assumed Poisson framework. Using these criteria together supports a transparent and statistically justified model selection process.

### Evaluation and Findings

M3 achieved the lowest:

- AIC: 133.4326.
- BIC: 138.9186.

Likelihood ratio tests indicated:

- Adding opponent rank to M1 significantly improved fit (p = 0.00405).
- Adding match location to M2 significantly improved fit (p = 0.00914).
- M3 significantly improved fit relative to M0 (p = 0.000537).
- Adding an interaction to M3 did not significantly improve fit (p = 0.54793).

Although M4 had a Delta AIC of 1.639, indicating relatively similar support under AIC, it had a higher BIC and insufficient statistical evidence supporting the interaction.

### Final Decision

Select M3, the additive Poisson regression model, as the preferred preliminary model because it:

- Achieves the lowest AIC and BIC.
- Retains both relevant explanatory variables.
- Avoids unnecessary model complexity.

Final selection remains subject to dispersion checks, residual diagnostics and sensitivity analysis.

### Supporting Evidence

- `Q2_model_comparison.csv`
- `Q2_likelihood_ratio_tests.csv`
- `Q2_model_AIC_comparison.png`

---

## Decision 3.7 – Initial Model Interpretation

**Date:** 09/12/2026  
**Contributor:** Samira

### Decision

Interpret M3 using:

- Exponentiated regression coefficients.
- Percentage changes in expected goals.
- 95% Wald confidence intervals.
- Model-based predictions.
- Coefficient and prediction plots.

### Justification

Poisson regression coefficients are estimated on the log scale. Exponentiating coefficients allows interpretation as expected goal ratios. Confidence intervals quantify uncertainty, while predictions communicate the practical implications of the fitted model.

### Alternatives Considered

Reporting only log-scale coefficients or p-values was considered less interpretable and insufficient for communicating effect sizes and uncertainty.

### Evaluation and Findings

**Match location:**

- Expected goal ratio: 2.000.
- 95% confidence interval: 1.169–3.421.
- p-value: 0.01137.
- Percentage change: 100% higher expected goals at home, holding opponent rank constant.

**Opponent rank:**

- Expected goal ratio: 1.056.
- 95% confidence interval: 1.016–1.097.
- p-value: 0.00507.
- Percentage change: approximately 5.59% higher expected goals per one-position increase in opponent rank, holding match location constant.

**Model-based predictions:**

- Expected home goals increased from 0.86 against the strongest opponent to 3.00 against the weakest opponent.
- Expected away goals increased from 0.43 to 1.50.
- Both coefficient confidence intervals excluded one under the preliminary Poisson assumptions.

The prediction plot communicated estimated associations, observed outcomes and uncertainty, while highlighting the unusual eight-goal observation.

### Final Decision

Retain the coefficient interpretation table, prediction tables and both graphs as preliminary analytical outputs. Prioritise the model-based prediction plot for potential inclusion in the final report. All estimates and conclusions remain subject to diagnostic and sensitivity assessment by Abel.

### Supporting Evidence

- `Q2_preliminary_coefficient_interpretation.csv`
- `Q2_preliminary_model_predictions.csv`
- `Q2_preliminary_selected_predictions.csv`
- `Q2_preliminary_coefficient_plot.png`
- `Q2_preliminary_prediction_plot.png`

---

## Decision 3.8 – Initial Analysis Handover

**Date:** 09/12/2026  
**Contributor:** Samira

### Decision

Retain M3 as the preferred preliminary model and hand over the analysis to Abel for independent diagnostic and sensitivity assessment.

### Justification

Although M3 achieved the lowest AIC and BIC, model selection criteria alone do not establish model adequacy.

Further investigation is required regarding:

- Potential overdispersion.
- Residual behaviour.
- Influence of the eight-goal observation.
- Possible dependence between fixtures.
- Suitability of the numerical opponent rank specification.

### Alternatives Considered

- Accepting M3 without further validation.
- Immediately excluding the eight-goal observation.
- Immediately replacing the Poisson model with an alternative count model.

These approaches were not selected because further diagnostic evidence was required.

### Evaluation

The following stages were completed:

- Data preparation.
- Exploratory statistical analysis.
- Exploratory visualisations.
- Candidate model fitting.
- Formal model comparison.
- Preliminary statistical interpretation.

### Final Decision

Proceed with independent diagnostic and sensitivity analyses before confirming the final model and statistical conclusions. Initial analysis is now complete, we will move onto the final model validation.

### Supporting Evidence

- `Q2_Samira_goals_scored.R`
- `Q2_model_comparison.csv`
- `Q2_likelihood_ratio_tests.csv`
- `Q2_preliminary_coefficient_interpretation.csv`
- `Q2_preliminary_prediction_plot.png`
- `Q2_handover.md`

---

## Decision 3.9 – Model Validation and Sensitivity Analysis

**Date:** 20/12/2026  
**Contributor:** Abel (with AI assistance)

### Decision

Assess the additive Poisson regression model M3 using:

- Dispersion checks.
- Residual diagnostics.
- Influence diagnostics.
- Opponent rank functional-form assessment.
- Sensitivity analysis.
- Exploratory dependence assessment.

### Justification

The preferred preliminary model requires diagnostic assessment to establish its suitability and determine whether statistical conclusions are sensitive to unusual observations or model assumptions.

### Evaluation and Findings

#### Dispersion Assessment

- Pearson dispersion ratio: 0.990.
- Approximate p-value: 0.489.
- Residual deviance ratio: 1.158.
- Approximate p-value: 0.221.

These checks provided no clear evidence of overdispersion. The Pearson dispersion check did not trigger a negative binomial model fit.

#### Opponent Rank Functional Form

Adding a quadratic opponent rank term improved deviance by 3.449 on one degree of freedom (p = 0.063). The relationship between opponent rank and goals scored warrants caution at the extremes.

#### Influence Diagnostics

The 8–0 home victory against the opponent ranked 24th had:

- Cook's distance: 0.639.
- Leverage: 0.162.

It was the only observation exceeding the Cook's distance screening threshold of 4/46.

#### Sensitivity Analysis

**Including all matches:**

- Home goal ratio: 2.000 (95% CI: 1.169–3.421).
- Opponent rank ratio: 1.056 (95% CI: 1.016–1.097).

**Excluding the eight-goal observation:**

- Home goal ratio: 1.706 (95% CI: 0.975–2.984).
- Opponent rank ratio: 1.034 (95% CI: 0.993–1.077).

Both confidence intervals included one after excluding the observation. The observation therefore materially affects the strength of the statistical evidence.

#### Dependence Assessment

The dataset does not contain opponent names.

Using opponent rank as a proxy produced 23 home and away residual pairs.

- Exploratory residual correlation: 0.337.
- 95% confidence interval: −0.087 to 0.658.

This exploratory assessment cannot establish independence between fixtures. The optional random-intercept model was not fitted because the `glmmTMB` package was unavailable.

### Recommendation

- Provisionally retain M3.
- Retain the eight-goal observation in the main analysis.
- Report the sensitivity of the estimated associations to this observation.
- Acknowledge limitations concerning the opponent rank relationship and potential dependence between fixtures.

### Final Decision

Final model selection and report conclusions remain subject to joint review and agreement between Samira and Abel.

### Supporting Evidence

- `code/Q2_abel_goals_scored.R`
- Q2 files in `outputs/diagnostic plots/`
- `outputs/model comparisons/Q2_opponent_rank_linearity_check.csv`
- `outputs/final figures and tables/Q2_M3_eight_goal_sensitivity_coefficients.csv`

---

## Decision 3.10 – Final Model Selection and Extended Sensitivity Analysis

**Date:** 29/12/2026  
**Contributors:** Samira and Abel  
**Additional analysis by:** Samira

### Decision

Conduct further sensitivity analysis to assess whether the evidence supporting a quadratic opponent rank term is influenced by the eight-goal observation identified during model validation. Determine the final model specification for Question 2 following joint review of the exploratory analysis, model comparisons, diagnostic assessment and sensitivity analyses.

### Justification

Abel's diagnostic assessment identified potential non-linearity in the relationship between opponent rank and goals scored, alongside an influential observation involving an 8–0 home victory against the opponent ranked 24th. Further investigation was required to determine whether the apparent non-linearity represented a consistent relationship or was sensitive to this individual observation.

### Alternatives Considered

- Retaining M3 with a linear opponent rank term on the log scale.
- Including a quadratic opponent rank term.
- Excluding the influential eight-goal observation from the primary analysis.

### Evaluation and Findings

#### Model Comparison Using All 46 Matches

| Model | AIC | BIC | Residual Deviance |
|---|---:|---:|---:|
| Linear | 133.4326 | 138.9186 | 49.7845 |
| Quadratic | 131.9838 | 139.2984 | 46.3357 |

The quadratic model achieved a slightly lower AIC, while BIC marginally favoured the simpler linear model.

The likelihood ratio test produced:

- Deviance difference: 3.4488.
- Degrees of freedom: 1.
- p-value: 0.0633.

Although the quadratic term improved model fit, there was insufficient statistical evidence to justify its inclusion at the 5% significance level.

#### Extended Sensitivity Analysis

Both model specifications were refitted after temporarily excluding observation 8, corresponding to the eight-goal home match against the opponent ranked 24th.

The reduced dataset contained 45 matches.

| Model | AIC | BIC | Residual Deviance |
|---|---:|---:|---:|
| Linear | 122.0967 | 127.5167 | 42.3867 |
| Quadratic | 123.5497 | 130.7764 | 41.8397 |

Following exclusion of the influential observation, both AIC and BIC favoured the linear model.

The likelihood ratio test produced:

- Deviance difference: 0.5470.
- Degrees of freedom: 1.
- p-value: 0.4596.

The evidence supporting the quadratic term weakened considerably following exclusion of the influential observation. This suggests that the apparent non-linearity was sensitive to the eight-goal match rather than providing strong evidence for a more complex functional form. AIC and BIC comparisons were conducted between models fitted to the same dataset.

#### Sensitivity of Estimated Associations

Abel's earlier sensitivity analysis demonstrated that excluding the eight-goal observation reduced the estimated associations for both match location and opponent rank.

| Explanatory Variable | All Matches: Ratio (95% CI) | Excluding Observation 8: Ratio (95% CI) |
|---|---|---|
| Home vs Away | 2.000 (1.169–3.421) | 1.706 (0.975–2.984) |
| Opponent rank | 1.056 (1.016–1.097) | 1.034 (0.993–1.077) |

Although both estimated associations remained positive, their confidence intervals included one following exclusion of the influential observation. The strength of the statistical evidence is therefore sensitive to this observation and should be interpreted with caution.

#### Overall Model Assessment

The combined analysis established that:

- M3 achieved the lowest AIC and BIC among the five original candidate models.
- Both explanatory variables improved model fit under the Poisson assumptions.
- There was insufficient evidence supporting an interaction between match location and opponent rank.
- Diagnostic assessment provided no clear evidence of overdispersion.
- The evidence supporting a quadratic opponent rank term was weak and sensitive to the influential observation.
- The eight-goal observation materially affected the strength of the estimated associations.
- Potential dependence between fixtures could not be ruled out.

### Final Decision

Following joint review and agreement between Samira and Abel:

- Select M3, the additive Poisson regression model, as the final model for Question 2.
- Retain match location and opponent rank as explanatory variables.
- Retain Away as the reference category.
- Retain a linear opponent rank term on the log scale.
- Do not include an interaction or quadratic opponent rank term.
- Retain all 46 observations in the primary analysis, as there is no evidence that the eight-goal observation is erroneous.
- Use the reduced dataset solely for sensitivity analysis.
- Report the influence of the eight-goal observation on model specification, estimated associations and statistical uncertainty.
- Acknowledge potential dependence between fixtures and limitations associated with treating opponent rank as numerical.
- Interpret the findings as statistical associations rather than causal relationships.

The final model was selected based on model comparison, diagnostic assessment, sensitivity analysis, interpretability and the principle of parsimony.

### Supporting Evidence

- `Q2_final_analysis.R`
- `Q2_linearity_sensitivity.csv`
- `Q2_linearity_LRT.csv`
- `Q2_model_comparison.csv`
- `Q2_likelihood_ratio_tests.csv`
- `Q2_opponent_rank_linearity_check.csv`
- `Q2_M3_eight_goal_sensitivity_coefficients.csv`
- Q2 residual and influence diagnostic plots.
- Q2 preliminary coefficient and prediction plots.

**Status:** Final model selection, diagnostic assessment and sensitivity analysis completed. Final model agreed by Samira and Abel.

---

## Decision 3.11 – Finalisation of Analytical Outputs

**Date:** 29/12/2026  
**Contributor:** Samira

### Decision

Consolidate the results of the agreed final additive Poisson regression model into a consistent set of final analytical outputs for Question 2.

Prepare:

- A final coefficient interpretation table.
- A complete model prediction table.
- A selected model prediction table.
- A final prediction figure with 95% confidence intervals.
- A final sensitivity analysis table.
- A final model assessment summary.

### Justification

The preliminary analysis and subsequent model validation generated multiple analytical outputs. Following agreement on the final model, these results were consolidated to ensure consistency between the selected model, statistical interpretation, visualisations and final report.

### Alternatives Considered

- Retaining the preliminary outputs without further consolidation.
- Presenting all exploratory and diagnostic outputs in the main report.
- Reporting only coefficient estimates and p-values.

These approaches were not prioritised because the final report requires clear communication of estimated associations, statistical uncertainty, model adequacy and sensitivity within a limited page allowance.

### Evaluation and Findings

#### Final Coefficient Interpretation

The final additive Poisson regression model produced:

- Home goal ratio: 2.000 (95% CI: 1.169–3.421).
- Opponent rank goal ratio: 1.056 (95% CI: 1.016–1.097).
- Home p-value: 0.01137.
- Opponent rank p-value: 0.00507.

#### Final Model Predictions

Predicted mean goals and pointwise 95% confidence intervals were generated for all 24 opponent rankings under both match locations, producing 48 predictions. Selected predictions were extracted for opponent ranks 1, 6, 12, 18 and 24.

#### Final Prediction Figure

A report-ready figure was produced displaying:

- Observed match outcomes.
- Predicted mean goals by opponent rank.
- Separate fitted curves for home and away matches.
- Pointwise 95% confidence intervals for the estimated mean.
- The influential eight-goal observation.

The figure was saved in PNG and PDF formats.

#### Final Sensitivity Analysis

Abel's earlier coefficient sensitivity analysis was reproduced and consolidated into the final analysis script.

Excluding observation 8 reduced:

- The home goal ratio from 2.000 to 1.706.
- The opponent rank goal ratio from 1.056 to 1.034.

Both confidence intervals included one following exclusion of the influential observation.

#### Final Model Assessment

The key diagnostic results were reproduced and summarised:

- Number of observations: 46.
- AIC: 133.433.
- BIC: 138.919.
- Pearson dispersion ratio: 0.990.
- Residual deviance ratio: 1.158.
- Pearson goodness-of-fit p-value: 0.489.
- Deviance goodness-of-fit p-value: 0.221.
- Maximum Cook's distance: 0.639.
- Most influential observation: 8.

The results were consistent with the previous model validation.

### Final Decision

- Retain the agreed additive Poisson regression model.
- Use the final coefficient interpretation and sensitivity analysis tables as the basis for reporting estimated associations and uncertainty.
- Prioritise the final prediction figure for inclusion in the main report.
- Retain the remaining analytical outputs in GitHub as supporting evidence.
- Preserve the original individual analysis scripts and preliminary outputs.
- Report the sensitivity to observation 8 and potential dependence between fixtures as statistical limitations.

### Supporting Evidence

- `Q2_final_analysis.R`
- `Q2_final_coefficient_interpretation.csv`
- `Q2_final_model_predictions.csv`
- `Q2_final_selected_predictions.csv`
- `Q2_final_prediction_plot.png`
- `Q2_final_prediction_plot.pdf`
- `Q2_final_sensitivity_analysis.csv`
- `Q2_final_model_assessment.csv`

**Status:** Final analytical outputs completed. Clean-session reproducibility check and final report preparation pending.

---

## Decision 3.12 – Final Code Consolidation and Reproducibility

**Date:** 29/12/2026  
**Contributor:** Samira

### Decision

Consolidate the final Question 2 analysis into a self-contained R script and verify that the final model, sensitivity analyses, tables and figures can be reproduced in a clean R session.

### Justification

The final analysis must be reproducible without relying on previously created objects in the RStudio environment or computer-specific file paths. This ensures that other group members and the assessor can reproduce the final analytical results.

### Implementation

- Consolidated package loading and data preparation.
- Added automatic output directory creation.
- Added dataset validation checks.
- Retained relative file paths to ensure portability.
- Added model convergence and sample size checks.
- Added checks for expected output files and table dimensions.
- Added numerical checks for key statistical results.
- Added code to record R session and package information.
- Restarted R and executed the complete final analysis script.

### Evaluation and Findings

An initial execution error occurred because the working directory was outside the project repository. This was resolved by setting the working directory to the project root without introducing computer-specific paths into the saved analysis script. The complete script subsequently executed successfully. All nine expected analytical output files were confirmed to exist.

The reproducibility checks confirmed:

- All four fitted models converged.
- The primary analysis retained all 46 matches.
- The reduced sensitivity analysis contained 45 matches.
- The final coefficient table contained two explanatory variables.
- The complete prediction table contained 48 predictions.
- The selected prediction table contained 10 predictions.
- The coefficient sensitivity table contained four results.
- The model assessment table contained 16 statistics.
- Final AIC and BIC values matched the previously recorded results.
- Estimated goal ratios matched the agreed final model.
- The Pearson dispersion ratio was reproduced.
- Observation 8 was confirmed as the most influential observation.
- The final prediction figure was successfully regenerated.

All programmed reproducibility checks passed.

### Final Decision

- Retain `Q2_final_analysis.R` as the consolidated script for the final model and analytical outputs.
- Preserve the original individual analysis scripts as evidence of contributions and methodological development.
- Retain relative file paths throughout the analysis.
- Use the verified final outputs as the basis for the Question 2 report.
- Include the relevant exploratory, model selection and diagnostic code in the final report appendix.

### Supporting Evidence

- `Q2_final_analysis.R`
- `Q2_session_info.txt`
- Final Question 2 analytical outputs.
- Successful R console reproducibility checks.

**Status:** Final model analysis, analytical outputs and final script reproducibility checks completed. Report write-up and appendix left to do.

---

### Decision: Consolidation of Question 2 Code

- **Decision:** Consolidate the individual analysis scripts and final analysis into a single reproducible R script for the report appendix.
- **Reason:** To ensure that all reported numerical results, model comparisons, confidence intervals and figures can be reproduced from the original dataset without unnecessary duplication.
- **Implementation:** Retain all original scripts in the shared repository and include the consolidated Q2 appendix script in the final report.
- **Agreed by:** Samira and Abel.
- 
- ### Reproducibility Verification

- **Decision:** Use the consolidated Q2 appendix script as the final reproducible code for the report.
- **Reason:** To ensure that all reported results and figures can be independently reproduced from the original dataset.
- **Verification:** The complete script was executed successfully without errors. All reported numerical results were reproduced, and both figures and session information were generated.
- **Verified by:** Samira.
- **Date:** 29/12/2026.

---

# 4. Question 3 – Goals Conceded

**Research question:** How are match location and opponent strength associated with the number of goals conceded by Ashford United?

**Contributors:** Mahi and Rohit  
**Dataset:** `ashford_matches.csv`

## Decision 4.1 – 

**Date:** 
**Contributors:** Mahi and Rohit

---

*This document is a running record of analytical decisions. All group members should update the relevant sections as the project progresses. Individual contributions should also be documented separately in the who-did-what file.*

