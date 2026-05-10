setwd("C:/Programs/R projects/Class/MLK")

install.packages(c("tm", "SnowballC", "RColorBrewer", "wordcloud"))
library(tm)
library(SnowballC)
library(wordcloud)
library(RColorBrewer)
# Corpus fixes Invalid multibyting strings

# Example
text1 <- c("This is a text.", "This is another one.")
text1
vs <- VectorSource(text1)
inspect(Corpus(vs))

text <- readLines("speech.txt")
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

# docs <- tm_map(docs, stemDocument)  # nolint

inspect(docs)

# Create Term-Document Matrix
dtm <- TermDocumentMatrix(docs)
m <- as.matrix(dtm)
m

v <- sort(rowSums(m), decreasing = TRUE)
v
d <- data.frame(words = names(v), freq = v)
head(d, 10)

set.seed(1234) # gives random instance
wordcloud(words = d$words, freq = d$freq, min.freq = 1,
          max.words = 200, random.order = FALSE, rot.per = 0.35,
          colors = brewer.pal(8, "Dark2"))
