# Kush Lalwani
# Final Project
##########################

library(dplyr)

# Section 1
##########################

#load files into R
quant <- read.csv("Project_Quant.csv")
cat <- read.csv("Project_Cat.csv")


# combine the two datasets together
combined <- quant |>
  inner_join(cat, by = "ID")

# Check if the dataset is 522 observations and 11 variables
dim(combined)

# Fixing the labels for categorical
combined <- combined |>
  mutate(
    aircond = ifelse(aircond == 1, "Yes", "No"),
    pool = ifelse(pool == 1, "Yes","No"),
    quality = ifelse(quality == 1, "High",ifelse(quality == 2, "Medium", "Low")))

str(combined)

# Section 2
########################

psu_id <- 4097
set.seed(psu_id)

# The R help says to use slice_sample instead of sample_n
size20 <- combined |> slice_sample(n=20)
set.seed(psu_id)
size30 <- combined |> slice_sample(n=30)
set.seed(psu_id)
size50 <- combined |> slice_sample(n=50)


# Section 3
#######################

# Box Plots
boxplot(combined$age, main = "Age (Full)", ylab = "Years")
boxplot(size20$age,  main = "Age (Sample 20)", ylab = "Years")
boxplot(size30$age,  main = "Age (Sample 30)", ylab = "Years")
boxplot(size50$age,  main = "Age (Sample 50)", ylab = "Years")

# From these plots, we can see that the spread among them is quite different
# For example the one using the full dataset has a lot more outliers on the upper end
# The sampled versions have less outliers in their boxplots. 
# The averages for them are also quite close to eachother.

#Summaries
summary(combined$age)
summary(size20$age)
summary(size30$age)
summary(size50$age)

# From the summaries, the findings from the plots are confirmed.
# We see that all of the means are relatively close to eachother. 
# All of the quartile measures are also close, this means that the 
# all of these have a similar spread, but some of them have outliers present


# Section 4
#########################

# create the two way table
tab <- table(combined$quality, combined$aircond)
signif(prop.table(tab, margin = 1),2)

# chi square test
chisq.test(tab)

tab50 <- table(size50$quality, size50$aircond)
signif(prop.table(tab50, margin = 1),2)

chisq.test(tab50)

# Comparing the two chi-square tests, we see that the one using the full dataset has
# a much larger test statistic (105.6 vs 11.15)
# Both also use a distribution with 2 degrees of freedom
# However the one using the full data has a much lower pvalue.
# The one that only uses 50 observations also has a warning that states the 
# approximation may be incorrect.
# In both cases we would reject the null hypothesis for alpha = 0.05
# This means that there is an association between the variables.
# So the quality of the house is related to whether it has AC or not


# Section 5
##############################

means_full <- combined |>
  group_by(quality) |>
  summarize(
    mean_price = mean(price),
    mean_sqft  = mean(sqft)
  )

means_50 <- size50 |>
  group_by(quality) |>
  summarize(
    mean_price = mean(price),
    mean_sqft  = mean(sqft)
  )

# full barplot
barplot(t(as.matrix(means_full[, c("mean_price","mean_sqft")])),
        beside = TRUE, names.arg = means_full$quality,
        las = 2, legend.text = c("Price ($)", "Square Feet"),
        main = "Full Data: Means by Quality")

# 50 sample barplot
barplot(t(as.matrix(means_50[, c("mean_price","mean_sqft")])),
        beside = TRUE, names.arg = means_50$quality,
        las = 2, legend.text = c("Price ($)", "Square Feet"),
        main = "Sample 50: Means by Quality")


# In these plots you can see that they have very different units. This leads to the 
# square feet not being able to be seen. The units for the price is in dollars and
# it will be in hundreds of thousands. On the other hand, the square feet will only 
# be in the lower thousands or hundreds. 



# We can adjust the price to show this meaningful information still
# We can make a new variable that is the price per square foot
# This way we can still see how price and square foot relate to the 
# quality of the house
combined <- combined |> mutate(price_per_sqft = price / sqft)
size50  <- size50  |> mutate(price_per_sqft = price / sqft)

# Recompute means for adjusted price
adj_full <- combined |>
  group_by(quality) |>
  summarize(mean_ppsf = mean(price_per_sqft))

adj_50 <- size50 |>
  group_by(quality) |>
  summarize(mean_ppsf = mean(price_per_sqft))

# new barplots
barplot(adj_full$mean_ppsf, names.arg = adj_full$quality, las = 2,
        ylab = "Mean $ per sqft", main = "Full: Mean $/sqft by Quality")
barplot(adj_50$mean_ppsf, names.arg = adj_50$quality, las = 2,
        ylab = "Mean $ per sqft", main = "Sample 50: Mean $/sqft by Quality")

# These new plots suggest that the price per square foot of the house is based
# on the quality of the house. We can see that the highest quality houses have the 
# highest ppsf, followed by the medium, and last the low quality housing.


# Section 6
##############################

# Full regression
fit_full <- lm(price ~ sqft, data = combined)
R2_full  <- summary(fit_full)$r.squared
summary(fit_full)

plot(combined$sqft, combined$price,
     xlab = "Square feet", ylab = "Price",
     main = paste0("Full: Price_k vs Sqft (R^2 = ", round(R2_full, 2), ")"))
abline(fit_full, lwd = 2)

# Sample 50 regression
fit_50 <- lm(price ~ sqft, data = size50)
R2_50  <- summary(fit_50)$r.squared
summary(fit_50)

plot(size50$sqft, size50$price,
     xlab = "Square feet", ylab = "Price",
     main = paste0("Sample 50: Price_k vs Sqft (R^2 = ", round(R2_50, 2), ")"))
abline(fit_50, lwd = 2)

# Both of these model have similar slopes. The model that uses the full dataset
# has a slope of 158.95 and the model that uses 50 observations has a slope of 140.44
# The full model also has a higher r-squared than the reduced model. This means that 
# more of the variability in the full model is explained by the sq feet variable.

# Section 7
####################################

# Overall I think that using a sample size of 50 can be good for certain things,
# but it may not be ideal for other uses. This subset of just 50 observations can 
# be treated as a sample from a large population. Samples provide a pretty good
# understanding of the true population parameters. For example, looking at the 
# work above, many of the parameters for tests and regressions were very close to 
# each other. In this scenario, the full population dataset isn't too large. 
# For larger datasets it may be more useful to use a subset of the data rather than
# use the full data. The sample could provide a meaningful understanding of the population
# with only a fraction of the computational complexity.
