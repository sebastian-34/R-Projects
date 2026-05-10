install.packages(c("ozmaps", "tidyverse", "ggplot2", "maps"))
library(ozmaps)
library(tidyverse)
library(ggplot2)
library(maps)

#i
data <- ozmap_states
data
# Dimension is XY

#ii
oz_states <- data %>% filter(NAME == "Other Territories")
oz_states

#iii
ggplot(data) + geom_sf(color = "white", aes(fill = NAME)) +
  theme(legend.position = "none")

#iV
ggplot(data) + geom_polygon(color = "white", aes(fill = NAME)) +
  theme(legend.position = "none")
# Error: Requires the following missing
# aesthetic: x and y
# I think a possible reason for this error is the format of the geometry data
# within the data provided by ozmap_states. The data provides coordinates rather
# than an actual x and y
