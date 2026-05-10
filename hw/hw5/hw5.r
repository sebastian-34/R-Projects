setwd("C:/Programs/R projects/hw/hw5")

install.packages("ggplot2", "wordcloud", "readr", "tm", dependencies = TRUE)

library(tm)
library(readr)
library(wordcloud)
library(ggplot2)
library(RColorBrewer)



#1

#i
text <- read.csv("CIS150HW5Data.txt")

docs <- Corpus(VectorSource(text))
View(docs)

to_space <- content_transformer(function(x, pattern) gsub(pattern, "", x))

docs <- tm_map(docs, to_space, "/") #removes "/"
docs <- tm_map(docs, to_space, "@")
docs <- tm_map(docs, to_space, "\\|")

docs <- tm_map(docs, content_transformer(tolower)) #lowercase
docs <- tm_map(docs, removeNumbers)
docs <- tm_map(docs, removePunctuation)
docs <- tm_map(docs, removeWords, stopwords("english"))
docs <- tm_map(docs, stripWhitespac) #Removes extra spaces

dtm <- TermDocumentMatrix(docs)

m <- as.matrix(dtm)

v <- sort(rowSums(m), decreasing = TRUE)
d <- data.frame(Words = names(v), Frequency = v)
data <- head(d, 5)
data

#ii

ggplot(data, aes(x = reorder(Words, -Frequency), y = Frequency)) +
  geom_bar(stat = "identity", fill = brewer.pal(5, "Dark2")) +
  labs(x = "Words", title = "5 Most Frequent Words")

#iii

head(d, 8)
# The top 8 most frequent words signifies a
# positive feeling towards the work and team health

#iv

wordcloud(words = d$Words, freq = d$Frequency, min.freq = 5,
          max.words = 100, random.order = FALSE, rot.per = 0.40,
          colors = brewer.pal(8, "Dark2"))
