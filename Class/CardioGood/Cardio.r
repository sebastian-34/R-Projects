install.packages("readr")
library(readr)
setwd("C:/Programs/R Projects")

#Read Data

myfile <- read.csv("Class/CardioGood/CardioGoodFitness.csv")
myfile

str(myfile) # Structure of the object

# Q1. What is the average age across all customers
age <- myfile$Age
mean(age) # option 2 : mean(myfile$Age)

# Median income level across customers
median(myfile$Income)

# Determine the # of miles covered by "most" customers
(myfile$Miles) # Not possible

# Average and Median # of Miles
mean(myfile$Miles)
median(myfile$Miles)

# Capture Variation
range(myfile$Miles)
sd(myfile$Miles) # Standard Deviation of miles
var(myfile$Miles) # Variation of miles

# Histrogram
hist(myfile$Miles)

m <- myfile$Miles
hist(m, xlab = "Miles", main = "Histogram of # of miles",
     col = "#5c1d96", border = "red", breaks = 20)

# Class Exercise
gen <- myfile$Gender # option 2 gen <- myfile[ , 3]
male <- gen[gen == "Male"]
female <- gen[gen == "Female"]

# Count of males & females # length(): Datatype - vector
nmales <- length(male)
nfemales <- length(female)
print(nmales)
print(nfemales)

# Calculate %: # of males / tot # entries
tot <- nrow(myfile)
mperc <- (nmales / tot) * 100
fperc <- (nfemales / tot) * 100
print(mperc)
print(fperc)

# Histogram Plausible?
hist(c(mperc, fperc)) # NO
