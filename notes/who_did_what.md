# Contribution Record

This document records each group member's contributions to the MTH6134 project, including completed tasks and supporting files.

---

## Contribution Log

| Date | Member | Question | Task completed | Supporting evidence |
|---|---|---|---|---|
| 09/12/2026 | Samira | Q2 | Imported and checked the match dataset, including variable types, missing values, goal counts and opponent rankings. | `Q2_Samira_goals_scored.R` |
| 09/12/2026 | Samira | Q2 | Prepared the data, set Away as the reference category and treated opponent rank as numerical. | `Q2_Samira_goals_scored.R`, Decision 3.2 |
| 09/12/2026 | Samira | Q2 | Calculated descriptive statistics, compared home and away scoring, examined goal frequencies and calculated Spearman correlation with opponent rank. | `Q2_Samira_goals_scored.R`, four Q2 descriptive statistics CSV files |
| 09/12/2026 | Samira | Q2 | Produced four exploratory graphs and identified the unusual eight-goal observation. | `Q2_Samira_goals_scored.R`, four Q2 exploratory graphs |
| 09/12/2026 | Samira | Q2 | Fitted five candidate Poisson models, checked convergence and sample sizes, and extracted coefficient estimates. | `Q2_Samira_goals_scored.R`, `Q2_candidate_model_coefficients.csv` |
| 09/12/2026 | Samira | Q2 | Compared models using AIC, BIC and likelihood ratio tests. Selected the additive Poisson model (M3) as the preferred preliminary model. | `Q2_model_comparison.csv`, `Q2_likelihood_ratio_tests.csv`, `Q2_model_AIC_comparison.png` |
| 09/12/2026 | Samira | Q2 | Interpreted preliminary coefficients, calculated goal ratios and 95% confidence intervals, and generated model predictions, coefficient plots and prediction plots. | `Q2_Samira_goals_scored.R`, five preliminary Q2 outputs |
| 09/12/2026 | Samira | Q2 | Checked reproducibility, documented the initial findings and model selection, and prepared the handover to Abel for diagnostic and sensitivity checks. | `Q2_Samira_goals_scored.R`, `Q2_handover.md`, Decision 3.8 |
| 20/12/2026 | Abel | Q2 | Checked Poisson model fit, dispersion, residuals and influential observations. Investigated alternative rank specifications, sensitivity to the eight-goal match and possible dependence between fixtures. Recorded recommendations and limitations. | `Q2_abel_goals_scored.R`, Q2 diagnostic and sensitivity outputs, Decision 3.9 |
| 29/12/2026 | Samira | Q2 | Reviewed Abel's diagnostic and sensitivity results, including dispersion, influence, rank specification and possible dependence. | Abel's diagnostic plots and sensitivity results |
| 29/12/2026 | Samira | Q2 | Created the final analysis script and investigated whether removing the eight-goal observation affected the evidence for a quadratic rank term. | `Q2_final_analysis.R` |
| 29/12/2026 | Samira | Q2 | Compared linear and quadratic models using AIC, BIC and likelihood ratio tests, with and without observation 8. | `Q2_linearity_sensitivity.csv`, `Q2_linearity_LRT.csv` |
| 29/12/2026 | Samira and Abel | Q2 | Reviewed the combined analysis and agreed to retain M3 using all 46 matches. Agreed on the interpretation, sensitivity results and limitations. | `Q2_final_analysis.R`, Decision 3.10 |
| 29/12/2026 | Samira | Q2 | Updated the decision notes with the extended sensitivity analysis and reasons for selecting the final model. | Decision 3.10 |
| 29/12/2026 | Samira | Q2 | Produced the final coefficient table with estimates, goal ratios, percentage changes, confidence intervals and p-values. | `Q2_final_coefficient_interpretation.csv` |
| 29/12/2026 | Samira | Q2 | Generated 48 model predictions with 95% confidence intervals and extracted predictions for five selected opponent rankings. | `Q2_final_model_predictions.csv`, `Q2_final_selected_predictions.csv` |
| 29/12/2026 | Samira | Q2 | Produced the final prediction plot showing observed scores, fitted home and away means and confidence intervals. Saved it in PNG and PDF formats. | `Q2_final_prediction_plot.png`, `Q2_final_prediction_plot.pdf` |
| 29/12/2026 | Samira | Q2 | Reproduced and consolidated Abel's coefficient sensitivity results, comparing estimates with and without observation 8. | `Q2_final_sensitivity_analysis.csv` |
| 29/12/2026 | Samira | Q2 | Reproduced the main diagnostic statistics and produced a summary of model fit, dispersion and observation influence. | `Q2_final_model_assessment.csv` |
| 29/12/2026 | Samira | Q2 | Consolidated the final outputs and documented the results and presentation decisions. | `Q2_final_analysis.R`, Decision 3.11 |
| 29/12/2026 | Samira | Q2 | Organised the final script, including package loading, data validation, automatic folder creation and relative file paths. | `Q2_final_analysis.R` |
| 29/12/2026 | Samira | Q2 | Added automated checks for convergence, sample sizes, output dimensions, generated files and numerical results. | `Q2_final_analysis.R` |
| 29/12/2026 | Samira | Q2 | Restarted R, resolved a working directory issue and successfully reproduced the final results, tables and prediction figure. | `Q2_final_analysis.R`, R console output |
| 29/12/2026 | Samira | Q2 | Recorded R session and package information and documented the successful reproducibility checks. | `Q2_session_info.txt`, Decision 3.12 |
| 29/12/2026 | Samira | Q2 | Combined the original analysis scripts and final analysis into one reproducible appendix script, removing duplicated code. | `code/Q2_appendix.R` |
| 29/12/2026 | Samira | Q2 | Ran the consolidated appendix and verified that the reported results, figures and session information were reproduced. | `code/Q2_appendix.R`, `outputs/q2 appendix/`, Decision 3.13 |
| 30/12/2026 | Samira | Q2 | Completed the Q2 section of the group report, including exploratory findings, model selection, interpretation, diagnostic results, sensitivity analysis and limitations. Incorporated the final prediction figure and R code appendix. | Group Report, `Q2_final_prediction_plot.pdf`, `Q2_appendix.R` |

## Updating the Record

- Record completed tasks and the date they were completed.
- Include the relevant question and supporting files.
- Record joint contributions where applicable.
- Update the record throughout the project.
