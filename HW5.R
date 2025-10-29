# HW 5

### Problem 1

#?hist
# I learned that the histogram function has a lot of different parameters that can be used to modify how the histogram looks.
# You can also see all of the default values assigned to the parameters which contribute to the appearance of the base histogram.

#?plot
# First I learned that there are multiple functions that share the name plot(). The one that we are looking at here is from the graphics package.
# This is a function that will show a scatterplot of the data passed in. I also learned about what the parameters do and what the default values are.





### Problem 2

# From the hist() documentation, I found a link to truehist() in the MASS package.
# This function plots a histogram, but instead of having counts in the bins, it has a density estimate.
# This means that the sum of all the bars is equal to 1 instead of the total amount of observations.

x <- c(1,1,1,1,1,2,2,3,3,3,3,3,3,4,4,5,5,5,5,5,5,5)
hist(x)
library(MASS)
truehist(x)

# From the plot() help file document, I found a link to smoothScatter(). 
# This is very similar to the base plot() function, but it recommened for datasets that contain thousands of points.
# This uses a kernel density estimate for the plot

n <- 10000
x1  <- matrix(rnorm(n), ncol = 2)
x2  <- matrix(rnorm(n, mean = 3, sd = 1.5), ncol = 2)
x   <- rbind(x1, x2)

oldpar <- par(mfrow = c(2, 2), mar=.1+c(3,3,1,1), mgp = c(1.5, 0.5, 0))
smoothScatter(x)





### Problem 3
v1 <- c(2,4,6,8)
v2 <- c(-2,-1,0,1,2,3)

# Search term: "outer product of two vectors"
# Link used: https://stat.ethz.ch/R-manual/R-devel/library/base/html/outer.html

v1 %o% v2
