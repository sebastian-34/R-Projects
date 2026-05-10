getwd()
setwd("C:/Programs/R projects/class/EUvaccine")

file <- read.csv("EUvaccine.csv")
View(file)

# Load require packages
install.packages(c("ggplot2", "tidyverse", "maps"))
library(ggplot2)
library(tidyverse)
library(maps)

# World Data

mapdata <- map_data("world")
View(mapdata)

mapdatanew <- left_join(mapdata, file, by = "region")
View(mapdatanew)

# Filter the data

mapdata1 <- mapdatanew %>% filter(!is.na(mapdatanew$Perc_vaccinated))
View(mapdata1)

# Visualize

map1 <- ggplot(mapdata1, aes(x = long, y = lat, group = group)) +
  geom_polygon(aes(fill = Perc_vaccinated, color = "blue"))
map1

map2 <- map1 +
  scale_fill_gradient(name = "% Vaccinated",
                      low = "yellow",
                      high = "red",
                      na.value = "grey") +
  theme(axis.text.x = element_blank(),
        axis.text.y = element_blank(),
        axis.ticks = element_blank(),
        axis.title = element_blank(),
        rect = element_blank())
map2

# ---------------------------

data1 <- data.frame(ID = 1:2, x1 = c("a1", "a2"),
                    stringsAsFactors = FALSE)
data2 <- data.frame(ID = 2:3, x2 = c("b1", "b2"),
                    stringsAsFactors = FALSE)
data1
data2

inner_join(data1, data2, by = "ID")
left_join(data1, data2, by = "ID")
right_join(data1, data2, by = "ID")
full_join(data1, data2, by = "ID")
