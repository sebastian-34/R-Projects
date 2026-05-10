setwd("C:/Programs/R Projects/hw/midterm 2")

library(tm)
library(wordcloud)
library(syuzhet)
library(ggplot2)
library(RColorBrewer)
#1

text <- readLines("stateoftheunion.txt")

View(text)

# Read the data
docs <- Corpus(VectorSource(text))
inspect(docs)

# Filter the data
to_space <- content_transformer(function(x, pattern) gsub(pattern, "", x))

docs <- tm_map(docs, to_space, "/") #removes "/"
docs <- tm_map(docs, to_space, "@")
docs <- tm_map(docs, to_space, "\\|")

docs <- tm_map(docs, content_transformer(tolower)) #lowercase
docs <- tm_map(docs, removeNumbers)
docs <- tm_map(docs, removePunctuation)
docs <- tm_map(docs, removeWords, stopwords("english"))
docs <- tm_map(docs, stripWhitespac) #Removes extra spaces

inspect(docs)

dtm <- TermDocumentMatrix(docs)
m <- as.matrix(dtm)
m

v <- sort(rowSums(m), decreasing = TRUE)
v
d <- data.frame(words = names(v), freq = v)
head(d, 10)

wordcloud(words = d$words, freq = d$freq, min.freq = 1,
          max.words = 100, random.order = FALSE, rot.per = 0.35,
          colors = brewer.pal(8, "Dark2"))

# The speech has a sentiment regarding government and unity



#2

apple <- read.csv("apple.txt", header = TRUE)
View(apple)

tweets <- iconv(apple$text, to = "utf-8", sub = "byte")

s <- get_nrc_sentiment(tweets)
head(s, 10)


barplot(colSums(s), las = 2, col = rainbow(10),
        ylab = "Total Count", main = "Sentiment Scores for Apple Tweets")

#3

data(mtcars)

pairs(mtcars, main = "Scatter-Plot Matrix for mtcars Dataset")

pairs(mtcars[, c("mpg", "disp", "hp", "wt")], main = "Scatter-Plot Matrix for Selected Variables") # nolint

# The most linear association is between disp and hp, and disp and wt