# install.packages("here")
# install.packages("tidyverse")


# (1 - INTRO TO R)
## Load packages
library(tidyverse)
library(here)

here()
here("data")


## Download the data, contains data about country stats on GDP, life expectancy, etc
download.file(
  "https://bit.ly/geospatial_data",
  here("data", "gapminder-data.csv")
)

## Math operations
x <- 100
y <- sqrt(x) - 8
z <- y + y
x - y - z


# (2 - Data Structures)

## Types of vectors
### use c() for numeric vector data with numbers
numeric_vector <- c(2, 6, 3)
numeric_vector 
str(numeric_vector)

### use c() for character vector data with characters
character_vector <- c("Amsterdam", "'s Gravenhage", "Delft")
character_vector
str(character_vector)

### use c() for logical data values
logical_vector <- c(TRUE, FALSE, TRUE)
logical_vector
str(logical_vector)


## Combining Vectors
cb_vector <- c("c", "b")
cb_vector
cbde_vector <- c(cb_vector, "d", "e")
cbde_vector

### Combine the abcd_vector with the numeric_vector
### the cbde_vector numeric value became characters
numeric_vector <- cbde_vector
numeric_vector
str(numeric_vector)

## Missing values
### Removing missing values
with_na <- c(1, 2, 1, 1, NA, 3, NA) # this vector has 2 missing values
mean(with_na) # mean() function cant interpret missing values
mean(with_na, na.rm = TRUE) # NA values are stripped before calculation
is.na(with_na) # this function of is it NA or not will provide logical values for the vector
sum(is.na(with_na)) # this nested is.na() function gives the total occurances of NA values in the vector
!is.na(with_na) # this is as not is.na() NA logical values
sum(!is.na(with_na)) # this gives total of not is.na() values
without_na <- with_na[!is.na(with_na)] # this assigns the not NA values for the with_na vector into without_na
without_na # print this assigned variable and it will return the vector with just values without NA, which makes it useful to do analysis like mean() or others
mean(without_na) # we now can do directly mean() function into our newly assigned variable without hassle


## Factors

### Creating factors
nordic_str <- c("Norway", "Sweden", "Denmark", "Iceland", "Finland") # the c() function means it combines separate values and joins them into ONE vector
nordic_str # regular characters get printed out
nordic_cat <- factor(nordic_str)
nordic_cat # with factor() function, R prints out more info about the 'Levels' sorted alphabetically 
str(nordic_cat) # this str() function shows the factor level sorted alphabetically, and each value in the vector is represented as its stored level number

### Inspect factors
levels(nordic_cat) # return all levels of this nordic_cat vector that is factored by sorted alphabetically
nlevels(nordic_cat) # return total numbers of levels in this nordic_cat vector

### Reorder levels
nordic_cat <- factor (
  nordic_cat,
  levels = c("Iceland", "Finland", "Norway", "Sweden", "Denmark")
) # this allows for now that the value Iceland will be considered first in the levels as the first category with finland as second and norway as third and so on
nordic_cat # print this variable

### Reordering factors
library(forcats)
nordic_cat <- fct_relevel(nordic_cat, "Norway", "Denmark", "Finland", "Iceland", "Sweden") # With this, Norway will be the first category, Denmark second and Finland third
nordic_cat

### Caution for working with factors in R
nordic_str # this print out the following --> [1] "Norway"  "Sweden"  "Denmark" "Iceland" "Finland"
nordic_cat2 <- factor(nordic_str, levels = c("Sweden", "Iceland")) # we missed several other values in the list of factor levels, so the print out would be NA
nordic_cat2 # this print out the following --> [1] <NA>    Sweden  <NA>    Iceland <NA> and also --> Levels: Sweden Iceland ; double check so no values are missed as the data loss is silent and we would only notice if we print it out to check it out for ourselves to catch that mistake
