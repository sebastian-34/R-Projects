#1a
m1 <- matrix(c(seq(from = 10, to = 90, by = 10)), nrow = 3, ncol = 3)
print(m1)

#1b
m1[2, 2] <- 100
print(m1)

#2
a1 <- array(2:13, dim = c(2, 3, 2))
print(a1)

#3
#Returns True

#4
v <- c("3.33", "3.14", "9.95")
v <- as.integer(v)
class(v)