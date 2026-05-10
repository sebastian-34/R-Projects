install.packages("readr")
library(readr)

setwd("C:/Programs/R projects/hw/hw3")

myfile <- read.csv("CensusSchool.csv")
myfile

#i
str(myfile)

#ii
factor(c(myfile$travel))

#iii
range(myfile$cellcost)
# (NA, NA): Yes, Reason - Entries in Data Conists of NA (not applicable data)

#iv
hist(myfile$cellcost)
# Yes, The data doesn't contradict because NA isn't a numerical value
# and thus can't be shown on the histogram
