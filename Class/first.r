x <- 5 # x = 5 nolint
y=2 # y <- 2 nolint

class(x) # Identify class of object x - "numeric"

x = as.integer(x) # changes the class
class(x)

is.integer(x) # checks the class

# Character
var1 <- "4.5"
class(var1)

var2 <- c("Hi", "Mercyhurst", "4.5") # combining elements c()
class(var2)

var3 <- c(Hi, Mercyhurst, "4.5") # error - no quotes
class(var3)

var4 <- c("first", "second", "third", "second", "first", "second")

var5 <- factor(var4) # Factor type variable
#                    # lists all different inputs i.e.- first, second, third
var5

# Logical data type
var6 <- c(1, 5.6, "hi", "4.5")
var7 <- var6 > 1
class(var7) # "logical" - True or False
var7 # FALSE TRUE TRUE TRUE

var8 <- c("5", "Mercyhurst", "5", "hi") # Character Vector
var9 <- c(1, 3, 4, 9.8, -9 / 7) # Numeric Vector

var10 <- var9 == -1 # Logical Vector
var10

# Creating a matrix
data <- c(2, 3, 4, 5, 6, 7)
var11 <- matrix(data, nrow = 3, ncol = 2, byrow = TRUE)
# you can use 2:7 instead of data
# byrow changes the input into the matrix to horizontal insead of verticle
print(var11)

var <- c(1, 2, "3")
class(var) # character

class(var[2]) # character

var12 <- 1:4
class(var12) # integer

# Create an Array
var13 <- array(1:24, dim = c(2, 4, 3))
# dimension (dim) = #row, #coloumn, #tables/blocks
var13
var13[row = 2, col = 2, table = 1] # extracts a specific entry
#if argument left blank takes whole column, etc.


#data frame
Names <- c("Amy", "Roy", "Chris")
Age <- c(25, 41, 70)
Gender <- c("F", "M", "M")
# all coloumns and rows need to be the same amount of data spaces
D <- data.frame(Names, Age, Gender)
D
D$Gender # pulls from specific coloumn or D[,3]


#List
x <- c(1, 2)
y <- c("A")
z <- c(3.4, 5, 6)
l <- list(x, y, z)
l
l[3]
