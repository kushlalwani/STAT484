#### Exercise 4

barplot(table(sample(x=1:6,size=1000,replace=TRUE)))

#If we add a second die to this simulation the range will change
#from 1-6 into 2-12 because those are the min and max values for the sum of two die.
# The distribution will also change from uniform as there will be different ways
# to produce sums between 3 and 11. This will lead to a triangular distribution

roll1 <- sample(1:6, size = 1000, replace = TRUE)
roll2 <- sample(1:6, size = 1000, replace = TRUE)
sums <- roll1 + roll2
barplot(table(sums))

## Extra
#if we use different sized die, we will need to change the range for the sample function
# The distribution will also most likely change into a different shape

roll1 <- sample(1:4, size = 1000, replace = TRUE)
roll2 <- sample(1:10, size = 1000, replace = TRUE)
sums <- roll1 + roll2
barplot(table(sums))

#### Problem 2

x <- scan(text = "26 30 54 25 70 52 51 26 67 18 21 29 17 12 18 35 30 36 36 21 24 18 10 43 28 15 26 27")

#make the histogram
hist(x, probability = TRUE)

lines(density(x, adj =1))

lines(density(x, adj = 2), lty = 2)

# The parameter changes how smooth the curve over the histogram is. 
# with adj =1 the curve follows the data more closely while with adj =2
# the line have less jumps.