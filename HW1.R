#### Exercise 1
P1 <- c(25,45,67,46,57,23,83,59,12,64)

## a)
max(P1)

## b)
min(P1)

## c)
mean(P1)


#### Exercise 2

## a)
P1[9] <- 42
P1

## b)
mean(P1)

## c)
sum(P1>40)

## d)
mean(P1[which(P1>40)]) 
#inside square brackets you find indices where the elements are greater than 40
#Then you take the mean of P1 at only those elements


#### Exercise 3

## a) 
sum(P1)

## b)
sum(P1)/length(P1)

## c)
log(P1,base=10)

## d)
P1 - mean(P1)


#### Exercise 4
a <- 11:20
b <- c(2,4,6,8)

## a)
# I think this will output every element of a doubled
a * 2

## b)
# I think that this will output "12 14 16 18"
a[b]

## c)
# I think this will output "NA"
b[a]

## d)
# I think this will output a vector containing 
# elements from both lists combined
c(a,b)

## e)
# I think this will result in an error
a + b
