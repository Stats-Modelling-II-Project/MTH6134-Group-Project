# MTH6134 – Statistical Modelling II
## Group Project: Midland Premier League 2023/24

### 1. Project Overview

This repository contains our group project for MTH6134 Statistical
Modelling II at Queen Mary University of London.

The project investigates player injuries, attacking performance and
defensive performance using simulated data from the 2023/24 Midland
Premier League season.

**Submission deadline:** 6 January 2027, 23:59.

### 2. Research Questions and Task Allocation

| Question | Research Question | Initial Model | Group Members |
|---|---|---|---|
| Q1 | Which player characteristics are associated with the probability of sustaining an injury during the season? | Binomial logistic regression | Neda |
| Q2 | How are match location and opponent strength associated with the number of goals scored by Ashford United? | Poisson regression | Samira and Abel |
| Q3 | How are match location and opponent strength associated with the number of goals conceded by Ashford United? | Poisson regression | Mahi and Rohit |

Each member is responsible for their allocated analysis. All members
contribute to reviewing the results and completing the group report.

### 3. Datasets

| Dataset | Description | Observations |
|---|---|---:|
| `league_players.csv` | Player characteristics and injury information across 24 clubs | 620 |
| `ashford_matches.csv` | Ashford United's match results and opponent information | 46 |

The additional dataset, `ashford_matches_individual.csv`, is used
separately for the individual reports.

### 4. Repository Structure

**Data**
- Original datasets.

**Code**
- `Q1_Neda_injuries.R`
- `Q2_Samira_goals_scored.R`
- `Q2_Abel_goals_scored.R`
- 'Q2_final_analysis.R'
- 'Q2_appendix.R'
- `Q3_Mahi_goals_conceded.R`
- `Q3_Rohit_goals_conceded.R`
- `final_reproducibility.R`

**Outputs**
- Descriptive Statistics
- Exploratory Graphs
- Model Comparisons
- Diagnostic Plots
- Final Figures and Tables
- Q2 appendix

**Notes**
- `who_did_what.md` - Record of each member's contributions.
- `decision_notes.md` - Record of modelling decisions, alternatives
  considered and reasons for selecting the final models.
- 'Q2_handover.md' - Hand over the analysis to Abel for independent diagnostic and sensitivity assessment.

**Reports**
- Group Report
- Group Contribution Summary

### 5. Analysis

For each research question, we aim to:

- Explore the data using summary statistics and graphs.
- Fit and compare appropriate statistical models.
- Justify the choice of final model.
- Check model assumptions and goodness of fit.
- Interpret results using estimates and confidence intervals.
- Discuss the limitations of the analysis.

Earlier analyses, alternative models and unused outputs are kept
in the repository to show how our work developed.

### 6. Working with GitHub and RStudio

- Pull the latest changes before starting work.
- Make changes in the relevant R script.
- Save outputs in the appropriate folders.
- Update the contribution record and decision notes when needed.
- Stage, commit and push changes with a clear commit message.
- Avoid overwriting another member's work without discussing it first.

Use relative file paths so that the scripts can run on different
computers. Save tables as CSV files and graphs as PNG or PDF files.

The final R script should reproduce the results used in the group report.

### 7. Final Submission

**Group submission:**
- Group report (maximum four pages).
- R code appendix.
- Link to the shared GitHub repository.
- One-page Group Contribution Summary.

**Individual submission:**
- Individual analysis (500 words, one figure or table and R code appendix).
- Reflection on feedback (100 words).
- Reflection on AI use (100 words).

Individual reports are completed and submitted independently.
