setwd("C:/Programs/R projects/Class/appleproj")

install.packages(c("syuzhet", "lubridate", "ggplot2",
                   "scales", "reshape2", "dplyr"))
library(syuzhet)
library(lubridate)
library(ggplot2)
library(scales)
library(reshape2)
library(dplyr)

apple <- read.csv("apple.txt", header = TRUE)
View(apple)

tweets <- iconv(apple$text, to = "utf-8", sub = "byte")

#obtain sentiments

s <- get_nrc_sentiment(tweets)
head(s, 10)


barplot(colSums(s), las = 2, col = rainbow(10),
        ylab = "Total Count", main = "Sentiment Scores for Apple Tweets")



