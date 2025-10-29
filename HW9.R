# Kush Lalwani
# HW9
############
library(tidyverse)

#Problem 1
##############

ufc <- read.csv("ufc.csv")

unstacked <- unstack(ufc, Dbh ~ Species)

#extract the WP variable
wp <- unstacked$WP

# using logical extraction
wp2 <- ufc$Dbh[which(ufc$Species=="WP")]


# Problem 2 
#########################
avg <- aggregate(cbind(Dbh,Height) ~ Species, data = ufc, mean)

avg


# Problem 3
############################
avg_mat <- as.matrix(avg[,c("Dbh","Height")])
rownames(avg_mat) <- avg$Species

barplot(t(avg_mat), beside = TRUE)

# Problem 4
##############################
model <- lm(Height ~ Dbh, data = ufc)
summary(model)$r.squared

ggplot(ufc, aes(x = Dbh, y = Height)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE, color = "red")
