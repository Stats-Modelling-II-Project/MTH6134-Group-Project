# Analysis 3: goals conceded by Ashford United
ashford <- read.csv("ashford_matches.csv")
ashford$home_away <- factor(ashford$home_away, levels = c("Home", "Away"))

# ---- Data ----
dim(ashford)
colSums(is.na(ashford))
table(ashford$home_away)
table(ashford$opponent_rank, ashford$home_away)   # each opponent once per venue
aggregate(goals_conceded ~ home_away, data = ashford,
          FUN = function(x) c(mean = mean(x), sd = sd(x), clean = sum(x == 0)))
rank_group <- cut(ashford$opponent_rank, breaks = c(0, 8, 16, 24),
                  labels = c("1-8", "9-16", "17-24"))
tapply(ashford$goals_conceded, rank_group, mean)
tapply(ashford$goals_conceded, list(rank_group, ashford$home_away), mean)

# ---- Candidate models and selection ----
M0 <- glm(goals_conceded ~ 1, family = poisson, data = ashford)
M1 <- glm(goals_conceded ~ home_away, family = poisson, data = ashford)
M2 <- glm(goals_conceded ~ opponent_rank, family = poisson, data = ashford)
M3 <- glm(goals_conceded ~ home_away + opponent_rank,
          family = poisson, data = ashford)
M4 <- glm(goals_conceded ~ home_away * opponent_rank,
          family = poisson, data = ashford)
AIC(M0, M1, M2, M3, M4)
anova(M3, M4, test = "Chisq")   # interaction
anova(M2, M3, test = "Chisq")   # location
anova(M1, M3, test = "Chisq")   # opponent rank

# ---- Final model ----
summary(M3)
exp(cbind(rate_ratio = coef(M3), confint(M3)))    # profile likelihood CIs
exp(10 * coef(M3)["opponent_rank"])               # ten places
exp(10 * confint(M3)["opponent_rank", ])

# Fitted means against a rank 12 opponent, 95% Wald intervals
mid <- data.frame(opponent_rank = 12,
                  home_away = factor(c("Home", "Away"),
                                     levels = c("Home", "Away")))
p <- predict(M3, newdata = mid, type = "link", se.fit = TRUE)
round(exp(cbind(fit = p$fit, lower = p$fit - 1.96 * p$se.fit,
                upper = p$fit + 1.96 * p$se.fit)), 2)

# ---- Goodness of fit and diagnostics ----
deviance(M3); df.residual(M3)
pchisq(deviance(M3), df.residual(M3), lower.tail = FALSE)
range(fitted(M3))
X2 <- sum(residuals(M3, type = "pearson")^2)
c(X2 = X2, dispersion = X2 / df.residual(M3))
std_res <- rstandard(M3)
range(std_res)
max(cooks.distance(M3)); 4 / nrow(ashford)
M5 <- update(M3, . ~ . + I(opponent_rank^2))
anova(M3, M5, test = "Chisq")

# Sensitivity check: quasi-Poisson standard errors
M3q <- update(M3, family = quasipoisson)
cbind(Poisson = coef(summary(M3))[, 2], Quasi = coef(summary(M3q))[, 2])

# ---- Figure 1 ----
pdf("figure1.pdf", width = 6.3, height = 2.3)
par(mar = c(3.2, 3.2, 0.3, 0.3), mgp = c(2, 0.6, 0), cex = 0.8)
home <- ashford$home_away == "Home"
plot(ashford$opponent_rank + ifelse(home, -0.15, 0.15), ashford$goals_conceded,
     pch = ifelse(home, 16, 17), col = ifelse(home, "blue", "red"),
     xlab = "Opponent final league rank (1 = strongest)",
     ylab = "Goals conceded", yaxt = "n")
axis(2, at = 0:3)
r <- 1:24
for (v in c("Home", "Away")) {
  new <- data.frame(opponent_rank = r,
                    home_away = factor(v, levels = c("Home", "Away")))
  lines(r, predict(M3, new, type = "response"),
        col = if (v == "Home") "blue" else "red",
        lty = if (v == "Home") 1 else 2)
}
legend("topright", c("Home", "Away"), pch = c(16, 17), lty = c(1, 2),
       col = c("blue", "red"), bty = "n")
dev.off()

# ---- Figure 2 ----
pdf("figure2.pdf", width = 6.3, height = 2.1)
par(mfrow = c(1, 2), mar = c(3.2, 3.2, 0.3, 0.8), mgp = c(2, 0.6, 0), cex = 0.75)
plot(fitted(M3), std_res, pch = 16, xlab = "Fitted values",
     ylab = "Std. deviance residuals")
abline(h = 0, lty = 2)
qqnorm(std_res, pch = 16, main = "")
qqline(std_res, col = "red")
dev.off()
