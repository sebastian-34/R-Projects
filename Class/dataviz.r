install.packages("RColorBrewer")
library(RColorBrewer)

# Histogram

data(VADeaths)

par(mfrow = c(1, 2))
hist(VADeaths, breaks = 12, col = brewer.pal(5, "Set3"), border = "#96a5d0")
hist(VADeaths, col = brewer.pal(3, "Greens"), main = "Green colored")

# Line chart

data("AirPassengers")
plot(AirPassengers)

# Barplot

data("iris")
str(iris)
unique(iris$Species)

petlen <- iris$Petal.Length
irisspec <- iris$Species

barplot(petlen, col = c(1, 2, 3))
barplot(c(irisspec, petlen), col = c(1, 2, 3)) # doesn't work
barplot(table(irisspec, petlen), col = c(1, 2, 3))

legend(40, 10, unique(iris$Species), fill = c(1, 2, 3))

# Scatter Plot

plot(iris$Petal.Length, iris$Species)

# Matrix Scatterplot

plot(iris, col = c("red", "blue", "green"))

# Box Plot

summary(iris)

boxplot(iris$Petal.Length, col = "green", horizontal = TRUE)
boxplot(iris$Petal.Length ~ iris$Species,
        col = topo.colors(3), horizontal = TRUE)

