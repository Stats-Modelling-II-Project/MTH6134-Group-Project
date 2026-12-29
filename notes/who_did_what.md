# Contribution Record

## Purpose

This document records individual contributions throughout
the MTH6134 group project. All members should update this
record whenever they complete a meaningful task.

## Contribution Log

| Date | Member | Question | Task completed | Evidence / file |
|---|---|---|---|---|
| | | | | |
| 09/12/2026 | Samira | Q2 | Imported and inspected the match dataset, identified relevant variables and examined data types, missing values, match locations and goals scored frequencies. | `Q2_Samira_goals_scored.R` |
| 09/12/2026 | Samira | Q2 | Prepared the Q2 dataset, checked variable validity, coded match location as a categorical factor with Away as the reference category, and retained opponent rank as a numerical predictor. | `Q2_Samira_goals_scored.R`, `decision-notes.md` - Decision 3.1 |
| 09/12/2026 | Samira | Q2 | Produced overall descriptive statistics for goals scored, compared home and away scoring performance, examined goal frequencies and investigated the preliminary association between opponent rank and goals scored using Spearman correlation. | `Q2_Samira_goals_scored.R` and four Q2 CSV tables in Descriptive Statistics |
| 09/12/2026 | Samira | Q2 | Produced four exploratory visualisations examining the distribution of goals scored, home and away scoring performance, opponent rank and the combined association between match location and opponent rank. Investigated the unusual eight-goal observation. | `Q2_Samira_goals_scored.R` and four Q2 PNG files in Exploratory Graphs |
| 09/12/2026 | Samira | Q2 | Specified and fitted five candidate Poisson regression models, including intercept-only, single-predictor, additive and interaction models. Checked model convergence and sample sizes and extracted preliminary coefficient estimates. | `Q2_Samira_goals_scored.R`, `Q2_candidate_model_coefficients.csv` |
| 09/12/2026 | Samira | Q2 | Compared five candidate Poisson regression models using AIC, BIC and likelihood ratio tests. Produced model comparison tables and a Delta AIC visualisation, and identified the preferred preliminary model for diagnostic assessment. | `Q2_Samira_goals_scored.R`, `Q2_model_comparison.csv`, `Q2_likelihood_ratio_tests.csv`, `Q2_model_AIC_comparison.png` |
| 09/12/2026 | Samira | Q2 | Conducted formal model comparison using AIC, BIC and six likelihood ratio tests. Produced model comparison tables and a Delta AIC visualisation. Identified and statistically justified the additive Poisson regression model (M3) as the preferred preliminary model. | `Q2_Samira_goals_scored.R`, `Q2_model_comparison.csv`, `Q2_likelihood_ratio_tests.csv`, `Q2_model_AIC_comparison.png` |
| 09/12/2026 | Samira | Q2 | Interpreted the preferred preliminary additive Poisson model, calculated expected goal ratios, percentage changes and 95% confidence intervals. Generated model-based predictions across opponent ranks and produced coefficient and prediction plots with confidence intervals. | `Q2_Samira_goals_scored.R` and five preliminary Q2 outputs in Final Figures and Tables |
| 09/12/2026 | Samira | Q2 | Calculated and interpreted expected goal ratios, percentage changes and 95% confidence intervals for the preferred preliminary model. Generated predicted mean goals across opponent ranks and match locations. Produced coefficient and prediction plots, documented findings and identified potential figures for the final report. | `Q2_Samira_goals_scored.R`, `Q2_preliminary_coefficient_interpretation.csv`, `Q2_preliminary_model_predictions.csv`, `Q2_preliminary_selected_predictions.csv`, `Q2_preliminary_coefficient_plot.png`, `Q2_preliminary_prediction_plot.png` |
| 09/12/2026 | Samira | Q2 | Conducted final reproducibility checks, reviewed preliminary analytical outputs, documented model selection and statistical findings, and prepared a structured handover outlining the remaining diagnostic and sensitivity analyses for Abel. | `Q2_Samira_goals_scored.R`, `Q2_handover.md`, `decision-notes.md` - Decision 3.8 |
| 20/12/2026 | Abel | Q2 | Ran the Poisson validation, examined residuals and influence, compared rank shapes and the eight-goal sensitivity models, and explored paired residuals using rank as a proxy for opponent. Recorded the provisional recommendation and limitations. | `code/Q2_abel_goals_scored.R`, Q2 files in `outputs/diagnostic plots/`, `outputs/model comparisons/Q2_opponent_rank_linearity_check.csv`, `outputs/final figures and tables/Q2_M3_eight_goal_sensitivity_coefficients.csv`, `decision-notes.md` - Decision 3.9 |
| 29/12/2026 | Samira | Q2 | Reviewed Abel's diagnostic and sensitivity analysis results, assessing model adequacy, overdispersion, influential observations, potential non-linearity and dependence between fixtures. | Abel's Q2 diagnostic plots, model comparison tables and sensitivity analysis outputs |
| 29/12/2026 | Samira | Q2 | Created a final analysis script and conducted additional sensitivity analysis to investigate whether the eight-goal observation influenced the evidence supporting a quadratic opponent rank term. | `Q2_final_analysis.R` |
| 29/12/2026 | Samira | Q2 | Compared linear and quadratic Poisson models using AIC, BIC and likelihood ratio tests, both with and without the influential observation. Generated additional model comparison tables and evaluated the results. | `Q2_linearity_sensitivity.csv`, `Q2_linearity_LRT.csv` |
| 29/12/2026 | Samira and Abel | Q2 | Jointly reviewed the complete statistical analysis and agreed to retain the additive Poisson regression model (M3) using all 46 matches. Agreed on the interpretation of findings, sensitivity analysis and statistical limitations. | `Q2_final_analysis.R`, Decision 3.10 |
| 29/12/2026 | Samira | Q2 | Updated the decision-notes document to record the extended sensitivity analysis, final model selection, statistical justification, limitations and joint agreement. | `decision-notes.md` – Decision 3.10 |
| 29/12/2026 | Samira | Q2 | Generated the final coefficient interpretation table, including regression estimates, expected goal ratios, percentage changes, 95% confidence intervals and p-values. | `Q2_final_coefficient_interpretation.csv` |
| 29/12/2026 | Samira | Q2 | Generated 48 final model predictions with 95% confidence intervals and extracted representative predictions for five selected opponent rankings. | `Q2_final_model_predictions.csv`, `Q2_final_selected_predictions.csv` |
| 29/12/2026 | Samira | Q2 | Produced a report-ready prediction figure displaying observed goals, fitted mean goals, match location and confidence intervals. Exported the figure in PNG and PDF formats. | `Q2_final_prediction_plot.png`, `Q2_final_prediction_plot.pdf` |
| 29/12/2026 | Samira | Q2 | Reproduced and consolidated Abel's earlier coefficient sensitivity analysis, comparing estimated associations with and without the influential eight-goal observation. | `Q2_final_sensitivity_analysis.csv` |
| 29/12/2026 | Samira | Q2 | Reproduced key model diagnostic statistics and generated a consolidated assessment table covering model fit, dispersion, leverage and observation influence. | `Q2_final_model_assessment.csv` |
| 29/12/2026 | Samira | Q2 | Consolidated final analytical outputs within the final analysis script and documented the decisions concerning final results and presentation. | `Q2_final_analysis.R`, `decision-notes.md` – Decision 3.11 |
| 29/12/2026 | Samira | Q2 | Consolidated the final analysis script, including package loading, data validation, automatic directory creation and relative file paths. | `Q2_final_analysis.R` |
| 29/12/2026 | Samira | Q2 | Implemented automated reproducibility checks covering model convergence, sample sizes, output dimensions, file existence and key numerical results. | `Q2_final_analysis.R` |
| 29/12/2026 | Samira | Q2 | Conducted a clean-session reproducibility check, resolved the working directory issue and successfully reproduced the final statistical results, tables and prediction figure. | `Q2_final_analysis.R`, successful console output |
| 29/12/2026 | Samira | Q2 | Added R session and package information recording to support reproducibility. | `Q2_session_info.txt` |
| 29/12/2026 | Samira | Q2 | Documented the final code consolidation and successful reproducibility checks in the group decision notes. | `decision-notes.md` – Decision 3.12 |
| 29/12/2026 | Samira | Q2 | Consolidated the individual and final analysis scripts into a reproducible R code appendix, removing duplication and retaining all code required to reproduce the reported results and figures. | `code/Q2_appendix.R` |
| 29/12/2026 | Samira | Q2 | Tested the consolidated R appendix, verified reproducibility of all reported numerical results and generated the final output files and session information. | `code/Q2_appendix.R`, `outputs/q2 appendix/` |

## Instructions

- Record completed tasks rather than planned tasks.
- Include the relevant research question.
- Provide the filename or link to supporting evidence.
- Add entries throughout the project.
- Record joint contributions where applicable.
