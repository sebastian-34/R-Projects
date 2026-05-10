install.packages("dplyr", "ggplot2", "wordcloud2")

library(dplyr)
library(ggplot2)
library(wordcloud2)

basket <- read.csv(file.choose(), header = FALSE)
View(basket)

# Rename Columns
colnames(basket) <- c("Date", "Transaction_ID", "Item")
View(basket)

# Dimensions
dim(basket)

# Missing or null values
colSums(is.na(basket))
any(is.null(basket)) # Check for null entries

# Check for duplicates
dim(unique(basket))

# Modify my data
basket <- unique(basket)
View(basket)

# Frequently sold items
most_sold <- basket %>% group_by(Item) %>% count() %>% arrange(desc(n))

wordcloud2(most_sold, size = 0.2, shape = "star")

# Yearly Sales

basket$Year <- sapply(basket$Date,
                      FUN = function(x) strsplit(x, split = "-")[[1]][1])
View(basket)

most_sold <- basket %>% group_by(Year) %>% count() %>% arrange(desc(n))
most_sold

# Create Yearly sales barplot

ggplot(most_sold, aes(x = Year, y = n)) +
  geom_bar(stat = "identity", aes(fill = as.factor(Year)), show.legend = FALSE) + # nolint
  ggtitle("Yearly Sales") + theme_bw() + scale_fill_brewer(palette = "Spectral")

# Monthly Sales

basket$Date <- as.Date(basket$Date)

basket$Month <- format(basket$Date, "%m")

monthly_sold <- basket %>% group_by(Month) %>% count() %>% arrange(desc(n))
monthly_sold
#visual for monthly sold

ggplot(monthly_sold, aes(x = Month, y = n)) +
  geom_bar(stat = "identity", aes(fill = as.factor(Month)), show.legend = FALSE) + # nolint
  ggtitle("Monthly Sales") + theme_bw() + scale_fill_brewer(palette = "Spectral") # nolint

# Market Basket Analysis
install.packages("arules", "arulesViz")
install.packages("arulesViz")
library(arules)
library(arulesViz)

basket_trans <- split(x = basket[, "Item"], f = basket$Transaction_ID)
basket_trans <- as(basket_trans, "transactions")

apriori_rules <-  apriori(basket_trans,
                          list(sup = 0.15, conf = 0.8), target = "rules")

summary(apriori_rules)
inspect(apriori_rules)

plot(apriori_rules)

# Interactive Maps
plot(head(sort(apriori_rules, by = "lift"), 22),
     method = "graph", engine = "interactive")

plot(head(sort(apriori_rules, by = "lift"), 22),
     method = "graph", engine = "htmlwidget")

# Display grouped data
plot(head(apriori_rules, 22), method = "grouped")

# Dispaly top rules
# Method 1 # ENG 311
inspect(sort(apriori_rules, by = "lift", decreasing = TRUE))

# Method 2
best_rules <- apriori_rules[quality(apriori_rules)$lift>1.21]
inspect(best_rules)
