# Kush Lalwani
# HW10
##########################

library(tidyverse)
library(lattice)

# Problem 1
#######################

data(iris)

pairs(iris[,1:4])

# The strongest relation that I see looks to be 
# between the petal length and the petal width.
# Sepal length and Sepal width also do look like 
# a strong relation, but not as strong as the petals.


# Problem 2
#######################

pairs(iris[,1:4], col = iris$Species)

#Yes, adding color to this plot does change my conclusions
# about the correlations. With this group seperation, we can
# see that some species of iris' are more likely to have different
# measurements. This means that the correlation within the species 
# will most likely be higher

xyplot(Sepal.Length ~ Sepal.Width | Species, data = iris)


# Problem 3
############################

data(state)

x77 <- state.x77

pca <- prcomp(x77, scale. = TRUE)
summary(pca)

sum(summary(pca)$importance["Proportion of Variance",1:3])

# about 79.28% of the variation in the dataset is explained by the first 3 PCs

# Variables with largest loadings
pca$rotation

# On the 1st PC, Illiteracy has the largest loading (0.4677)
# On the 2nd PC, Area has the largest loading (0.5876)
# On the 3rd PC, Population has the largest loading (0.6563)


# Problem 4
################################
first20 <- x77[1:20,]

hc <- hclust(dist(scale(first20)))
dendro <- as.dendrogram(hc)

par(mar = c(5,4,2,12))
plot(dendro, horiz = TRUE)

# I am honestly surprised to see the two New England states, Connecticut and Maine, 
# in the same cluster as many of the midwest states. I would them to be in the same 
# group as other New England states as they are a lot more similar to each other. 
