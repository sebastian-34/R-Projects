setwd("C:/Programs/R Projects/Class/Advertising")

library(ggplot2)

mydata <- read.csv("Advertising.csv")
View(mydata)

# Dimension
dim(mydata)

# Assess linear association
plot(mydata$Radio, mydata$Sales, data = mydata, col = "red")

# Simple Lin Reg
simple_fit <- lm(Sales ~ Radio, data = mydata)
summary(simple_fit)
abline(simple_fit, col = "blue", lwd = 2)

# Multi-Lin Reg
plot(mydata)

ggplot(simple_fit, aes(x = Radio, y = Sales)) + geom_point() +
  stat_smooth(method = "lm", col = "red", fill = "yellow")

# Model 1 : Pairing of 2
multi_fit <- lm(Sales ~ Radio + TV, data = mydata)
summary(multi_fit)

# Model 2 : TV, Radio, Newspaper
multi_fit2 <- lm(Sales ~ Radio + TV + Newspaper, data = mydata)
summary(multi_fit2)
