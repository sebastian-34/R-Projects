#1 -------------------------------

#i
matrix(1:0, nrow = 5, ncol = 5)

#ii
sample(-50:50, 10)

#iii
cbind(c(1, 2, 3), c(4, 5, 6), c(7, 8, 9))

#iv
numbs <- c(1, 2, 3, 4, 5)
sum(numbs)
mean(numbs)
prod(numbs)

#2 -------------------------------

subjects <- c("Mary", "Adrian", "Kevin", "Lauren", "George")
marks <- c(76, 65, 89, 99, 43)

barplot(marks, names.arg = subjects, ylab = "Marks", xlab = "Subjects",
        col = c(1, 2, 3, 4, 5))
