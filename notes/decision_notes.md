
# Decision Notes

## Purpose

This document records the decisions made throughout the MTH6134 group project, including statistical justifications, alternatives considered, evaluation, supporting evidence and final conclusions.

The document will be updated throughout the project to maintain a transparent record of the development of each analysis.

---

## 1. General Project Decisions

| Decision ID | Date | Contributor(s) | Decision | Justification | Alternatives considered | Evaluation and findings | Final decision / status | Supporting evidence |
|---|---|---|---|---|---|---|---|---|
| 1.1 | 09/12/2026 | All group members | Select three research questions investigating player injuries, goals scored and goals conceded. | The questions investigate distinct but complementary aspects of football performance: player availability, attacking performance and defensive performance. They can be investigated using the available datasets and statistical methods covered in the module. | Not documented. | All three questions provide opportunities for statistical modelling and interpretation. | Retain all three research questions. | Project brief and data brief. |
| 1.2 | 09/12/2026 | All group members | Allocate Q1 to Ned, Q2 to Samira and Abel, and Q3 to Mahi and Rohit. All members will contribute to the final report. | Allows individual responsibility while supporting collaboration, statistical interpretation and report preparation. | Not documented. | Responsibilities allocated across all five members. | Proceed with the agreed allocation. | Who-did-what document. |
| 1.3 | 09/12/2026 | All group members | Use GitHub as the shared workspace and RStudio for statistical analysis. Maintain individual R scripts and organise outputs into shared folders by output type. | Supports collaboration, version control, reproducibility and documentation of individual contributions. | Not documented. | Repository organised into Data, Code, Outputs, Notes and Reports folders. | Maintain one shared repository throughout the project. | GitHub repository and README. |

---

## 2. Question 1 – Player Injuries

**Research question:** Which player characteristics are associated with the probability of sustaining an injury during the season?

**Contributor:** Ned

**Dataset:** `league_players.csv`

| Decision ID | Date | Contributor(s) | Decision | Justification | Alternatives considered | Evaluation and findings | Final decision / status | Supporting evidence |
|---|---|---|---|---|---|---|---|---|
| 2.1 | 09/12/2026 | Ned | Investigate binomial logistic regression as the initial modelling approach. Potential predictors include age, position, training load, previous injuries, BMI and minutes played. | The response variable, `injured`, is binary. Logistic regression provides an appropriate framework for investigating associations between player characteristics and injury probability. | Alternative model specifications, including mixed-effects logistic regression to account for clustering by club. | Pending exploratory analysis, model fitting, comparison and diagnostic assessment. | Initial modelling approach agreed. Final model pending. | To be added. |

---

## 3. Question 2 – Goals Scored

**Research question:** How are match location and opponent strength associated with the number of goals scored by Ashford United?

**Contributors:** Samira and Abel

**Dataset:** `ashford_matches.csv`

| Decision ID | Date | Contributor(s) | Decision | Justification | Alternatives considered | Evaluation and findings | Final decision / status | Supporting evidence |
|---|---|---|---|---|---|---|---|---|
| 3.1 | 09/12/2026 | Samira and Abel | Investigate Poisson regression using `goals_scored` as the response and `home_away` and `opponent_rank` as explanatory variables. | Goals scored is a non-negative integer count variable, making Poisson regression an appropriate initial modelling framework. | Alternative count regression models if Poisson assumptions are not satisfied. | Model suitability to be assessed through model fitting, comparison and diagnostics. | Proceed with Poisson regression as the initial approach. | `ashford_matches.csv` |
| 3.2 | 09/12/2026 | Samira | Retain goals scored as a count response, code match location as a factor with Away as the reference category, and treat opponent rank as numerical. | Away provides a meaningful baseline for interpreting home advantage. Numerical rank provides a parsimonious specification given the sample size of 46 matches. | Home as the reference category; opponent rank as a categorical variable. | Variable types, missing values, valid goal counts and opponent rankings were checked. The numerical specification of rank requires subsequent assessment. | Retain the proposed variable coding for initial analysis. | `Q2_Samira_goals_scored.R` |
| 3.3 | 09/12/2026 | Samira | Examine overall descriptive statistics, scoring by match location, goal frequencies and Spearman correlation with opponent rank. | Provides an initial understanding of the response distribution, potential home advantage, dispersion and associations with opponent strength. | Not documented. | Across 46 matches, mean goals = 1.304 and variance = 1.994, suggesting potential overdispersion. Mean home goals = 1.739; mean away goals = 0.870. Spearman correlation = 0.289. One unusual eight-goal observation was identified. | Retain both predictors and the eight-goal observation. Investigate dispersion and influence after model fitting. | `Q2_overall_summary.csv`<br>`Q2_home_away_summary.csv`<br>`Q2_goal_frequency.csv`<br>`Q2_opponent_rank_summary.csv` |
| 3.4 | 09/12/2026 | Samira | Produce four exploratory visualisations: goal frequency, goals by location, goals against opponent rank and location-specific Poisson regression curves. | Visualisations help identify distributional patterns, variability, unusual observations and potential interactions. | Additive versus interaction model specifications. | Approximately 87% of matches involved zero to two goals. Median home goals = 2; median away goals = 1. Exploratory curves suggested a positive association with opponent rank and a potential interaction. Observation 8 was an 8–0 home victory against the opponent ranked 24th, with no evidence of a recording error. | Compare additive and interaction models. Retain the unusual observation for initial modelling and assess its influence subsequently. | `Q2_goals_scored_distribution.png`<br>`Q2_goals_scored_home_away.png`<br>`Q2_goals_scored_opponent_rank.png`<br>`Q2_goals_rank_by_location.png` |
| 3.5 | 09/12/2026 | Samira | Fit five candidate Poisson regression models with a log link: M0 (intercept only), M1 (location), M2 (rank), M3 (location + rank), M4 (location × rank). | The baseline and single-predictor models allow assessment of individual associations. The additive model adjusts for both predictors, while the interaction model investigates whether the rank association differs by location. | Negative binomial regression, quasi-Poisson regression and alternative functional forms for opponent rank if required. | AIC: M0 = 144.49; M1 = 139.70; M2 = 138.23; M3 = 133.43; M4 = 135.07. In M3, location p = 0.01137 and rank p = 0.00507. Expected home goals were approximately twice away goals. A one-position increase in rank was associated with 5.59% higher expected goals. M4 interaction p = 0.547. M3 residual deviance ratio = 1.158. | Retain M3 as the preferred preliminary candidate and conduct formal model comparison. | `Q2_Samira_goals_scored.R`<br>`Q2_candidate_model_coefficients.csv` |
| 3.6 | 09/12/2026 | Samira | Compare candidate models using AIC, BIC and likelihood ratio tests between nested models. | AIC and BIC balance model fit against complexity. Likelihood ratio tests assess whether additional terms significantly improve model fit under the Poisson assumptions. | M0, M1, M2, M3 and M4. | M3 achieved the lowest AIC (133.4326) and BIC (138.9186). Adding rank to M1 improved fit (p = 0.00405); adding location to M2 improved fit (p = 0.00914). M3 improved fit relative to M0 (p = 0.000537). M4 had a Delta AIC of 1.639 but higher BIC, and its interaction did not significantly improve fit (LRT p = 0.54793). | Select M3 as the preferred preliminary model. Final selection remains subject to diagnostic and sensitivity assessment. | `Q2_model_comparison.csv`<br>`Q2_likelihood_ratio_tests.csv`<br>`Q2_model_AIC_comparison.png` |
| 3.7 | 09/12/2026 | Samira | Interpret M3 using exponentiated coefficients, percentage changes, 95% Wald confidence intervals and predicted mean goals. Produce coefficient and prediction plots. | Exponentiated coefficients provide interpretable expected goal ratios. Confidence intervals quantify uncertainty, while predictions communicate practical implications. | Reporting only log-scale coefficients or p-values. | Home-to-away expected goal ratio = 2.000 (95% CI: 1.169–3.421; p = 0.01137). Rank ratio = 1.056 (95% CI: 1.016–1.097; p = 0.00507), corresponding to a 5.59% increase per rank position. Predicted home goals increased from 0.86 to 3.00 between the strongest and weakest opponents; away goals increased from 0.43 to 1.50. Both coefficient intervals excluded 1 under preliminary Poisson assumptions. | Retain interpretation tables and both plots. Prioritise the prediction plot for potential inclusion in the report. Conclusions remain subject to validation by Abel. | `Q2_preliminary_coefficient_interpretation.csv`<br>`Q2_preliminary_model_predictions.csv`<br>`Q2_preliminary_selected_predictions.csv`<br>`Q2_preliminary_coefficient_plot.png`<br>`Q2_preliminary_prediction_plot.png` |
| 3.8 | 09/12/2026 | Samira | Hand over M3 and the preliminary analysis to Abel for independent diagnostic and sensitivity assessment. | Model selection criteria alone do not establish model adequacy. Potential overdispersion, the eight-goal observation and possible dependence between fixtures require further investigation. | Accept M3 without validation; immediately exclude the eight-goal observation; immediately replace Poisson regression with another count model. | Exploratory analysis, candidate model fitting, formal model comparison and preliminary interpretation completed. Further diagnostic evidence is required before confirming conclusions. | Preliminary analysis complete. Proceed with independent model validation. | `Q2_Samira_goals_scored.R`<br>`Q2_model_comparison.csv`<br>`Q2_likelihood_ratio_tests.csv`<br>`Q2_preliminary_coefficient_interpretation.csv`<br>`Q2_preliminary_prediction_plot.png`<br>`Q2_handover.md` |
| 3.9 | 20/12/2026 | Abel (with AI assistance) | Validate M3 using dispersion, residual, influence, rank-shape, sensitivity and exploratory dependence checks. | Assess whether the preferred preliminary model is statistically adequate and whether conclusions are sensitive to unusual observations or model assumptions. | Quadratic rank specification; exclusion of the eight-goal observation for sensitivity analysis; negative binomial regression; random-intercept model. | Pearson dispersion ratio = 0.990 (approx. p = 0.489); residual deviance ratio = 1.158 (approx. p = 0.221), providing no clear evidence of overdispersion. Quadratic rank term improved deviance by 3.449 on 1 df (p = 0.063), warranting caution at rank extremes. The 8–0 match had Cook's distance = 0.639 and leverage = 0.162 and was the only observation exceeding the 4/46 Cook's distance screening threshold. With all matches, home ratio = 2.000 (95% CI: 1.169–3.421) and rank ratio = 1.056 (1.016–1.097). Without this match, home ratio = 1.706 (0.975–2.984) and rank ratio = 1.034 (0.993–1.077). Both intervals then included 1. Using rank as a proxy for opponent identity gave 23 residual pairs, with correlation = 0.337 (95% CI: −0.087 to 0.658). This does not establish independence. The random-intercept model was not fitted because `glmmTMB` was unavailable. The Pearson check did not trigger a negative binomial fit. | Provisionally retain M3 and the eight-goal observation in the main analysis. Report sensitivity and limitations. Final agreement between Samira and Abel remains pending. | `code/Q2_abel_goals_scored.R`<br>Q2 files in `outputs/diagnostic plots/`<br>`outputs/model comparisons/Q2_opponent_rank_linearity_check.csv`<br>`outputs/final figures and tables/Q2_M3_eight_goal_sensitivity_coefficients.csv` |

---

## 4. Question 3 – Goals Conceded

**Research question:** How are match location and opponent strength associated with the number of goals conceded by Ashford United?

**Contributors:** Mahi and Rohit

**Dataset:** `ashford_matches.csv`

| Decision ID | Date | Contributor(s) | Decision | Justification | Alternatives considered | Evaluation and findings | Final decision / status | Supporting evidence |
|---|---|---|---|---|---|---|---|---|
| 4.1 | 09/12/2026 | Mahi and Rohit | Investigate Poisson regression using `goals_conceded` as the response and `home_away` and `opponent_rank` as explanatory variables. | Goals conceded is a non-negative integer count variable. Poisson regression provides an appropriate initial framework for investigating associations between defensive performance, match location and opponent strength. | Alternative count regression models if diagnostic assessment indicates that Poisson regression is unsuitable. | Pending model fitting, comparison and diagnostic assessment. | Initial modelling approach agreed. Final model pending. | To be added. |

---

*This document is a record of decisions and should be updated whenever a new decision is made. Individual contributions should also be recorded separately in the who-did-what document.*

