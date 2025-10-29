#### Problem 1

testsample <- rnorm(100)
testsample2 <- rnorm(100)
hist(testsample)
hist(testsample2)

# No these two samples to not create the same histogram


#### Problem 2

x <- scan(text = "26 30 54 25 70 52 51 26 67 18 21 29 17 12 18 35 30 36 36 21 24 18 10 43 28 15 26 27")

#make the histogram
hist(x, probability = TRUE)

lines(density(x, adj =1))

lines(density(x, adj = 2), lty = 2)

# The parameter changes how smooth the curve over the histogram is. 
# with adj =1 the curve follows the data more closely while with adj =2
# the line have less jumps.


#### Problem 3

mean(x)
median(x)
sd(x)
IQR(x)
mad(x)

## a) 
# The mean being larger than the median suggests that the data is right skewed

## b)
# The standard deviation is large, which means the data is very spread out
# The IQR and MAD are smaller since they are less affected by outliers like SD is


#### Problem 4
boxplot(x)

# Looking at the boxplot it appears that there are two upper outliers in this data set: 67 and 70

## a)
# create the plot again without outliers
newx <- scan(text = "26 30 54 25 52 51 26 18 21 29 17 12 18 35 30 36 36 21 24 18 10 43 28 15 26 27")
mean(newx)
median(newx)
# The new mean is 28, which is lower than the original dataset. This is because we have removed outliers
# The new median is also lower because we removed two upper values, so the median will automatically go down.

## b)
sd(newx)
mad(newx)
# The standard deviation is significantly lower now because we removed extra sources of variance
# The MAD stayed slightly the same, this is because this statistic is resistant to outliers.


########### OUTPUT #############


# > #### Problem 1
#   > 
#   > testsample <- rnorm(100)
# > testsample2 <- rnorm(100)
# > hist(testsample)
# > hist(testsample2)
# > 
#   > # No these two samples to not create the same histogram
#   > 
#   > 
#   > #### Problem 2
#   > 
#   > x <- scan(text = "26 30 54 25 70 52 51 26 67 18 21 29 17 12 18 35 30 36 36 21 24 18 10 43 28 15 26 27")
# Read 28 items
# > 
#   > #make the histogram
#   > hist(x, probability = TRUE)
# > 
#   > lines(density(x, adj =1))
# > 
#   > lines(density(x, adj = 2), lty = 2)
# > 
#   > # The parameter changes how smooth the curve over the histogram is. 
#   > # with adj =1 the curve follows the data more closely while with adj =2
#   > # the line have less jumps.
#   > 
#   > 
#   > #### Problem 3
#   > 
#   > mean(x)
# [1] 30.89286
# > median(x)
# [1] 26.5
# > sd(x)
# [1] 15.57381
# > IQR(x)
# [1] 15.75
# > mad(x)
# [1] 12.6021
# > 
#   > ## a) 
#   > # The mean being larger than the median suggests that the data is right skewed
#   > 
#   > ## b)
#   > # The standard deviation is large, which means the data is very spread out
#   > # The IQR and MAD are smaller since they are less affected by outliers like SD is
#   > 
#   > 
#   > #### Problem 4
#   > boxplot(x)
# > 
#   > # Looking at the boxplot it appears that there are two upper outliers in this data set: 67 and 70
#   > 
#   > ## a)
#   > # create the plot again without outliers
#   > newx <- scan(text = "26 30 54 25 52 51 26 18 21 29 17 12 18 35 30 36 36 21 24 18 10 43 28 15 26 27")
# Read 26 items
# > mean(newx)
# [1] 28
# > median(newx)
# [1] 26
# > # The new mean is 28, which is lower than the original dataset. This is because we have removed outliers
#   > # The new median is also lower because we removed two upper values, so the median will automatically go down.
#   > 
#   > ## b)
#   > sd(newx)
# [1] 11.82878
# > mad(newx)
# [1] 11.8608
# > # The standard deviation is significantly lower now because we removed extra sources of variance
#   > # The MAD stayed slightly the same, this is because this statistic is resistant to outliers.