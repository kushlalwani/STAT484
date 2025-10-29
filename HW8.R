# Homework 8
# Kush Lalwani
##################################


# Problem 1)
##################

#This dataset is from one of my other classes.
# It is a simple dataset that contains a collection of bears found in the wild 


bears <- read.table("bears.txt", header = TRUE)
# ID       : Identification number for each bear
# Age      : Age of the bear in months (NA if unknown)
# Month    : Month of capture (numeric, 1 = January, …, 12 = December)
# Sex      : Sex of the bear (1 = male, 2 = female)
# Head.L   : Head length in centimeters
# Head.W   : Head width in centimeters
# Neck.G   : Neck girth in centimeters
# Length   : Body length in centimeters (nose to tail)
# Chest.G  : Chest girth in centimeters
# Weight   : Weight of the bear in kilograms
# Obs.No   : Observation number (useful for repeated measures of the same bear)
# Name     : Name or tag code given to the bear (character/string)


# a) 
# To read in this data correctly, I initially tried to to read.csv
# this didn't work because this file is saved as a txt, and the delimiters
# were not commas. So instead I used read.table, with the header parameter
# set to True so that the headers wouldn't be included in the data.

# b) 

# I am happy with the way that this data read in. R was able to determine all the 
# quantitative and categorical variables correctly. However there are a few NAs in
# this data in the age column. 

# c) 
head(bears)
summary(bears)


#Problem 2)
###################
library(readxl)

states <- read_excel("StatesData.xls", col_names = TRUE, skip = 3)

all_na_cols <- vapply(states, function(x) all(is.na(x)), logical(1)) #remove entire column of NAs
states <- states[ , !all_na_cols, drop = FALSE]

#remove the averages and the blank row
states <- states[-c(52,51),]

head(states)

# fit the regression line
model <- lm(data = states, Illiteracy ~ Income)
summary(model)

#find the pvalue
p_val_slope <- coef(summary(model))[2, "Pr(>|t|)"]
cat("\nSlope p-value:", format(p_val_slope, digits = 6), "\n")

#Plot the model
plot(states$Income, states$Illiteracy,
     xlab = "Income (1975)", ylab = "Illiteracy (%)",
     main = "Illiteracy vs Income (States)")
abline(model, lwd = 2)
