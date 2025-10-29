#### Exercise 1

#testing the two examples
rep(4,times=5)
rep(c(1,2),each=3)

#starting the problem by creating the vector
test <- rep(1:3,times=3,each=4)
test

# converting the numbers to labels
fact <- factor(test, levels = 1:3, labels = c("Low","Medium","High"))
fact

# changing the labels of previous vector
levels(fact) <- c("Never","Rarely","Sometimes")
fact


#### Exercise 2

#convert into a character vector
character_v <- as.character(fact)
fact

#convert into a numeric vector
num_v <- as.numeric(factor(character_v, 
                           levels = c("Never","Rarely","Sometimes")))
num_v


#### Exercise 3

a<-factor(scan(text="2 4 3 3 2 1 1 2 3 4 2 3 3 4 1 3 2 1 4 3 2 4"))

# need to convert the numbers into a size
a_ord <- ordered(a,levels = c("1","2","3","4"),
                   labels = c("Sm","Med","Lg","X-Lg"))

# Count the number of sizes that are equal to or bigger than Lg
sum(a_ord >= "Lg")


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


#### OUTPUT ##########
# 
# #### Exercise 1
# > 
#   > #testing the two examples
#   > rep(4,times=5)
# [1] 4 4 4 4 4
# > rep(c(1,2),each=3)
# [1] 1 1 1 2 2 2
# > 
#   > #starting the problem by creating the vector
#   > test <- rep(1:3,times=3,each=4)
# > test
# [1] 1 1 1 1 2 2 2 2 3 3 3 3 1 1 1 1 2 2 2 2 3 3 3 3 1 1 1 1 2 2 2 2 3 3 3 3
# > 
#   > # converting the numbers to labels
#   > fact <- factor(test, levels = 1:3, labels = c("Low","Medium","High"))
# > fact
# [1] Low    Low    Low    Low    Medium Medium Medium Medium High   High   High   High   Low   
# [14] Low    Low    Low    Medium Medium Medium Medium High   High   High   High   Low    Low   
# [27] Low    Low    Medium Medium Medium Medium High   High   High   High  
# Levels: Low Medium High
# > 
#   > # changing the labels of previous vector
#   > levels(fact) <- c("Never","Rarely","Sometimes")
# > fact
# [1] Never     Never     Never     Never     Rarely    Rarely    Rarely    Rarely    Sometimes
# [10] Sometimes Sometimes Sometimes Never     Never     Never     Never     Rarely    Rarely   
# [19] Rarely    Rarely    Sometimes Sometimes Sometimes Sometimes Never     Never     Never    
# [28] Never     Rarely    Rarely    Rarely    Rarely    Sometimes Sometimes Sometimes Sometimes
# Levels: Never Rarely Sometimes
# > 
#   > 
#   > #### Exercise 2
#   > 
#   > #convert into a character vector
#   > character_v <- as.character(fact)
# > fact
# [1] Never     Never     Never     Never     Rarely    Rarely    Rarely    Rarely    Sometimes
# [10] Sometimes Sometimes Sometimes Never     Never     Never     Never     Rarely    Rarely   
# [19] Rarely    Rarely    Sometimes Sometimes Sometimes Sometimes Never     Never     Never    
# [28] Never     Rarely    Rarely    Rarely    Rarely    Sometimes Sometimes Sometimes Sometimes
# Levels: Never Rarely Sometimes
# > 
#   > #convert into a numeric vector
#   > num_v <- as.numeric(factor(character_v, 
#                                +                            levels = c("Never","Rarely","Sometimes")))
# > num_v
# [1] 1 1 1 1 2 2 2 2 3 3 3 3 1 1 1 1 2 2 2 2 3 3 3 3 1 1 1 1 2 2 2 2 3 3 3 3
# > 
#   > 
#   > #### Exercise 3
#   > 
#   > a<-factor(scan(text="2 4 3 3 2 1 1 2 3 4 2 3 3 4 1 3 2 1 4 3 2 4"))
# Read 22 items
# > 
#   > # need to convert the numbers into a size
#   > a_ord <- ordered(a,levels = c("1","2","3","4"),
#                      +                    labels = c("Sm","Med","Lg","X-Lg"))
# > 
#   > # Count the number of sizes that are equal to or bigger than Lg
#   > sum(a_ord >= "Lg")
# [1] 12
# > 
#   > 
#   > #### Exercise 4
#   > 
#   > barplot(table(sample(x=1:6,size=1000,replace=TRUE)))
# > 
#   > #If we add a second die to this simulation the range will change
#   > #from 1-6 into 2-12 because those are the min and max values for the sum of two die.
#   > # The distribution will also change from uniform as there will be different ways
#   > # to produce sums between 3 and 11. This will lead to a triangular distribution
#   > 
#   > roll1 <- sample(1:6, size = 1000, replace = TRUE)
# > roll2 <- sample(1:6, size = 1000, replace = TRUE)
# > sums <- roll1 + roll2
# > barplot(table(sums))
# > 
#   > ## Extra
#   > #if we use different sized die, we will need to change the range for the sample function
#   > # The distribution will also most likely change into a different shape
#   > 
#   > roll1 <- sample(1:4, size = 1000, replace = TRUE)
# > roll2 <- sample(1:10, size = 1000, replace = TRUE)
# > sums <- roll1 + roll2
# > barplot(table(sums))
# > 
