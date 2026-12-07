library(dplyr)
library(readr)


# Analysis of the relationship between categorical fish
# Size and scale length
fish_data <- read_csv("data/Gaeta_etal_CLC_data_1.csv") 

fish_data_cat <- fish_data |>
  mutate(length_cat = ifelse(length > 300, "big", "small")) |>
  filter(scalelength >= 1)
fish_data_cat
