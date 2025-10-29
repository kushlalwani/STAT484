##################
# Homework 7
# Kush Lalwani


############
# Problem 1)

data(mtcars)
head(mtcars)

# a)
which(mtcars$wt > 4)

#b)
heavycars <- mtcars[mtcars$wt > 4,]
row.names(heavycars)

#c) 
mean(mtcars$disp[mtcars$hp >= 200])

#d)
mtcars[which.max(mtcars$mpg),]

#e)
mtcars["Honda Civic","mpg"]


########################
#Problem 2)

mtcars$hp_per_wt <- mtcars$hp / mtcars$wt

cor(mtcars$hp, mtcars$qsec) #check correlation between hp and qsec
# This is a relatively strong negative correlation

cor(mtcars$hp_per_wt, mtcars$qsec) # check correlation between new variable and acceleration
# this is also a negative relation, but it is closer to -1, so it is stronger than the previous correlation


##########################
# Problem 3)

subset(mtcars, cyl == 4 & am == 0)
