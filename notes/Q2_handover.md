# Q2 – Initial Analysis and Handover

**Started by:** Samira  
**Continued by:** Abel  
**Date:** 09/12/2026  

The initial analysis is now complete, with model checks and validation remaining. This file summarises the findings from my initial analysis for Abel to review before taking over the diagnostic and sensitivity analyses.

---

## 1. Research Question

How are match location and opponent strength associated with the number of goals scored by Ashford United?

## 2. Data

**Dataset:** `ashford_matches.csv`

- 46 matches.
- Response variable: `goals_scored`.
- Explanatory variables: `home_away` and `opponent_rank`.
- Away is the reference category.
- Opponent rank is treated as numerical, with higher ranks representing weaker opponents.

## 3. Exploratory Findings

- Ashford scored 60 goals across 46 matches.
- Mean goals scored: 1.304.
- Variance: 1.994.
- Mean home goals: 1.739.
- Mean away goals: 0.870.
- Ashford did not score in 14 matches.
- Spearman correlation between opponent rank and goals scored: 0.289.

Home scoring was roughly twice away scoring. The variance exceeded the mean, so dispersion should be checked after fitting the model. Observation 8 was an 8–0 home win against the opponent ranked 24th. I have kept this observation in the analysis, but its influence needs to be checked.

## 4. Model Comparison

I fitted five Poisson regression models with a log link.

| Model | Specification | AIC | BIC |
|---|---|---:|---:|
| M0 | Intercept only | 144.492 | 146.320 |
| M1 | Match location | 139.696 | 143.353 |
| M2 | Opponent rank | 138.229 | 141.886 |
| M3 | Location + rank | 133.433 | 138.919 |
| M4 | Location, rank and interaction | 135.072 | 142.386 |

M3 is the preferred preliminary model:

`goals_scored ~ home_away + opponent_rank`

M3 had the lowest AIC and BIC. The likelihood ratio tests showed that adding opponent rank to M1 (p = 0.00405) and match location to M2 (p = 0.00914) improved model fit. Adding an interaction to M3 did not significantly improve fit (p = 0.54793). Although M4 had a similar AIC, I selected M3 for further checks because it is simpler and there was little evidence supporting the interaction.

## 5. Preliminary Results

| Variable | Goal Ratio | 95% Wald CI | P-value |
|---|---:|---:|---:|
| Home vs away | 2.000 | 1.169–3.421 | 0.01137 |
| Opponent rank | 1.056 | 1.016–1.097 | 0.00507 |

Expected goals at home were twice those away, holding opponent rank constant. Each one-position increase in opponent rank was associated with approximately 5.59% higher expected goals, holding match location constant. These results still depend on the Poisson assumptions and need to be reviewed after the diagnostics.

## 6. Remaining Work for Abel

- Check Pearson dispersion and residual deviance.
- Examine residuals against fitted values and explanatory variables.
- Check whether the relationship with opponent rank is linear on the log scale.
- Check for influential observations using Cook's distance and leverage.
- Refit the model without observation 8 and compare coefficients and confidence intervals.
- Consider possible dependence between home and away fixtures against the same opponents.
- Consider alternative count models if the Poisson diagnostics suggest a problem.

The eight-goal observation should not be removed from the final analysis just because it is unusual. Once these checks are complete, we can review the results together and agree on the final model and conclusions.

## 7. Code and Outputs

The initial analysis is contained in: `Q2_Samira_goals_scored.R`

The preferred model is stored as `m3` and `preferred_model` when the script is run. The descriptive statistics, exploratory graphs, model comparisons and preliminary interpretation outputs are saved in the relevant output folders.

## 8. Suggested Figure for the Report

`Q2_preliminary_prediction_plot.png`

I suggest using the prediction plot because it shows observed goals, separate fitted curves for home and away matches and pointwise 95% confidence intervals for the estimated means. The figure and interpretation can be updated if the final model changes following the diagnostic checks.
