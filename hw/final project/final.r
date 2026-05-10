library(arules)
library(arulesViz)

data("AdultUCI")
dim(AdultUCI)
AdultUCI[["fnlwgt"]] <- NULL
AdultUCI[["education-num"]] <- NULL
summary(AdultUCI)

apriori_rules <- apriori(AdultUCI, parameter = list(sup = 0.2, conf = 0.5, maxlen = 15), target = "rules") # nolint: line_length_linter.
summary(apriori_rules)

top_rules <- head(sort(apriori_rules, by = "lift"), 15)
plot(top_rules, method = "graph", engine = "html")


