
# 1) 
############################################

# Data
data(mtcars)

# Make cyl a 2-level factor:
cyl2 <- factor(ifelse(mtcars$cyl == 8, "8", "<8"), levels = c("<8","8"))
am2  <- factor(mtcars$am, levels = c(0,1), labels = c("automatic","manual"))

# Contingency table
tab <- table(cyl2, am2)
tab

# Chi-squared test
chisq_out <- chisq.test(tab, correct = FALSE)
chisq_out


# The Test statistic is 7.1584 with 1 degree of freedom. We also see that the p-value is 0.007
# This suggests that there is a relationship between cylinder and transmission type



# 2) 
############################################

data(faithful)

# Quick looks at each variable
summary(faithful$eruptions)
summary(faithful$waiting)

# Histograms 
hist(faithful$eruptions, main = "Histogram: Eruptions", xlab = "minutes")
hist(faithful$waiting,   main = "Histogram: Waiting",   xlab = "minutes")

# Scatterplot: 
plot(faithful$eruptions, faithful$waiting,
     xlab = "Eruption length (min)", ylab = "Waiting time (min)",
     main = "Old Faithful: Waiting vs. Eruption Length", pch = 19)

# Looking at the scatterplot there appears to be linear relationship between eruption length and waiting time. 
# This means that as waiting time increases, the eruption length tends to increase and vice versa. 
# We see that the data is clusted in two segments, this means that there are some short eruptions with short wait times
# and also long eruptions with longer wait times. This displays a bimodal distribution.


# 3) 
############################################

mod_lin <- lm(waiting ~ eruptions, data = faithful)
summary(mod_lin)

# Fitted line on the scatterplot
abline(mod_lin, lwd = 2, col = "red")

# Residual diagnostics
hist(mod_lin$residuals, main = "Residuals: Histogram", xlab = "Residual")

# In this linear model, you can see a clear positive linear relationship.
# The slope of the relationship is 10.73, this means that for every one minute increase in eruption length, 
# the waiting time tends to increase by 10.73 minutes. The R-squared of this model is also 0.81 which 
# means that about 81% of the variability in the data can be explained by the variables. We can also see
# that the residuals tend to follow a normal distribution which is standard for linear models. 


# 4) 
############################################

cut_pt <- 3

faithful$erupt_cat <- cut(
  faithful$eruptions,
  breaks = c(-Inf, cut_pt, Inf),
  labels = c(paste0("<= ", cut_pt, " min"), paste0("> ", cut_pt, " min"))
)

table(faithful$erupt_cat)

# Fit ANOVA 
mod_aov <- lm(waiting ~ erupt_cat, data = faithful)
summary(mod_aov)
anova(mod_aov)

# Compare models 
boxplot(waiting ~ erupt_cat, data = faithful,
        ylab = "Waiting time (min)", xlab = "Eruption group",
        main = "Waiting vs. Eruption Group (2-way ANOVA via lm)")

# We can see that the groups have a significantly different waiting time distributions. 
# I chose 3 as the split point for the groups because it looked about the split in the scatterplot.
# changing the cutpoint for the data might result in different boxplots. We could see the boxplots get
# closer together as the split point gets higher or lower. 

