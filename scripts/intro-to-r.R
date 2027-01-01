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



# (3 - Exploring Data Frames & Data frame Manipulation with dplyr)

## Reading dataset
 gapminder <- read.csv(here("data", "gapminder-data.csv")) # NOTE --> as of 2026-12-25, the R lesson has the mistyped 'gapminder_data.csv" so even if the download worked, read.csv() would report that the file doesn't exist
 
## Exploring dataset
str(gapminder)
head(gapminder)
summary(gapminder) 
nrow(gapminder) # total num of rows for this gapminder dataset
ncol(gapminder) # total num of columns for this gapminder dataset

country_vec <- gapminder$country # access the column of country of this dataset
head(country_vec) # shows the first 6 rows, which is the default in R, in the vector of that accessed column of country of the gapminder dataset, including repeats
head(unique(country_vec), 15) # lists each country once and remove repeats, showing the first 15 in this list

## Data frame Manipulation with dplyr
### Select - Select data from the dataset
year_country_gdp <- select(gapminder, year, country, gdpPercap) # select the columns year, cuontry, and gdpPercap columns and save them as a new data frame 
head(year_country_gdp) # view the default first 6 in each of the new data frame year_country_gdp

### Pipe - Select data using the pipe
year_country_gdp <- gapminder |>
  select(year, country, gdpPercap) # directly pipe the gapminder dataset into select() for the year, country, and gdpPercap columns to be saved as a new data frame
head(year_country_gdp) # print the default first 6 row of this data frame year_country_gdp

### Filter - Filtering data from the dataset
year_country_gdp_euro <- gapminder |>
  filter(continent != "Europe" & year >= 2000) |>
  select(year, country, gdpPercap) # we pipe the gapminder dataset into filter() to see results for outside the continent Europe AND is equal to or later than the year 2000, and pipe that filtered result into select() for the year, country, and gdpPercap columns; saved to the new data frame year_country_gdp_euro
head(year_country_gdp_euro) # print the default first 6 rows of this data frame year_country_gdp_euro

### Challenge: filtered data frame --> Write a single command (which can span multiple lines and includes pipes) that will produce a data frame that has the values for life expectancy, country and year, only for EurAsia.
life_country_year_1 <- gapminder |>
  filter(continent == "Europe" | continent == "Asia") |>
  select(lifeExp, country, year)
head(life_country_year_1)

### Modified challenge - life_country_year_2
life_country_year_2 <- gapminder |>
  distinct(country, .keep_all = TRUE) |>
  filter(continent != "Asia") |>
  select(lifeExp, country, year) # the added distinct(country, ...) function removes repeated countries, and .keep_all = TRUE keeps the other columns of year, pop, continent, lifeExp, and gdpPercap
head(life_country_year_2, 10)

### Group and summarize
gapminder |> # select the dataset and pipe the following
  group_by(continent) |> # group the data by continent and pipe the following
  summarize(avg_gdpPercap = mean(gdpPercap)) # create the stats of mean as the average of all rows for gdpPercap

### Challenge: longest and shortest life expectancy
gapminder |>
  group_by(country) |>
  summarize(avg_lifeExp = mean(lifeExp)) |>
  filter(avg_lifeExp == max(avg_lifeExp) | 
           avg_lifeExp == min(avg_lifeExp))

### Modified challenge - avg_gdpPercap
gapminder |>
  group_by(country) |>
  summarize(avg_gdpPercap = mean(gdpPercap)) |>
  filter(avg_gdpPercap == max(avg_gdpPercap) | 
           avg_gdpPercap == min(avg_gdpPercap))

### Modified challenge - avg_pop
gapminder |>
  group_by(country) |>
  summarize(avg_pop = mean(pop)) |>
  filter(avg_pop == max(avg_pop) | 
           avg_pop == min(avg_pop))

### Multiple groups and summary variables
gapminder |>
  group_by(continent, year) |>
  summarize(avg_gdpPercap = mean(gdpPercap)) # group the columns continent and year, and summarize() for mean() avg_gdpPercap

gdp_pop_bycontinents_byyear <- gapminder |>
  group_by(continent, year) |>
  summarize(
    avg_gdpPercap = mean(gdpPercap),
    sd_gdpPercap = sd(gdpPercap),
    avg_pop = mean(pop),
    sd_pop = sd(pop),
    n_obs = n()
  ) # take multiple summaries, grouping the columns of   continent, year, avg_gdpPercap, sd_gdpPercap, and avg_pop
head(gdp_pop_bycontinents_byyear) # print out, making sure the console window is stretched wide so can view the full 7 columns

### Frequencies - use the count() function to see only the total number of observations per group
gapminder |>
  count(continent)
gapminder |>
  count(continent) |>
  arrange(n) # sort by number of Oceania, Americas, Europe, Asia, Africa; default arrange() is smallest to largest sorting in R
gapminder |>
  filter(year == 2007) |> # the latest year in this gapminder dataset
  group_by(continent) |>
  summarize(total_pop = sum(pop)) |>
  arrange(desc(total_pop))         # largest to smallest; smallest to largest is (total_pop)

### Mutate - create new columns based on the values in existing columns
gapminder_gdp <- gapminder |>
  mutate(gdpBillion = gdpPercap * pop / 10^9) # made a new column gdpBillion as (GDP per capita) times (total population) divided by 10^9 in a data frame with values based on existing columns
head(gapminder_gdp) # print the first 6 rows as default in R of this new data frame





# (4 - Introduction to visualisation)
### Setting things up
library(tidyverse) # have the tidyverse loaded, and also make sure have the ggplot2 downloaded in RStudio
ggplot (
  data = gapminder, # data
  aes(x = lifeExp) # asthetic layer decides the column lifeExp goes to X
)+ # use + as a pipe to add layers
  geom_histogram() # geometry layer draws the chosen histogram graph

### Working with visualisation
gapminder |> # select a dataset
  filter(year == 2007 & continent == "Americas") |> # filter year and continent
  ggplot(aes(x = country, y = gdpPercap)) + # the x and y axes represent each of their chosen columns
  geom_col() # geometry layers drawns the chosen column graph
  
gapminder |> # using the following to better display the labels
  filter(year == 2007 & continent == "Americas") |>
  ggplot(aes(x = country, y = gdpPercap)) +
  geom_col()+
  coord_flip() # flips the axes to better display the labels

gapminder |> # using the following to change the order in which countries are displayed
  filter(year == 2007 & continent == "Americas") |>
  mutate(country = fct_reorder(country, gdpPercap)) |> # this mutate() function serves to reorder factor levels so that the country with the highest gdp per capita is displayed first and then follows in descending order
   ggplot(aes(x = country, y = gdpPercap)) +
  geom_col()+
  coord_flip() # flips the axes to better display the labels

### Giving colors for better visualisations
gapminder |>
  filter(year == 2007 & continent == "Americas") |>
  mutate(country = fct_reorder(country, gdpPercap)) |>
  ggplot (aes(
    x = country,
    y = gdpPercap,
    fill = lifeExp # using fill for lifeExp; use 'colour' for points and lines
)) +
  geom_col() +
  coord_flip() +
  scale_fill_viridis_c() # used for its readability and colorblind-proofness are the palettes available in the viridis package; _c stands for continuous scale

### Simplifying the lifeExp to just if it is below or above average for simple visualisations, and then make use of the saved object and add things to it
savedPlot <- gapminder |>
  filter(year == 2007 & continent == "Americas") |>
  mutate(
    country = fct_reorder(country, gdpPercap),
    lifeExpCat = if_else(lifeExp >= mean(lifeExp), "high", "low")) |> # piping this filtered and modified data into ggplot()
  ggplot(aes(x = country, y = gdpPercap, fill = lifeExpCat)) +
  geom_col() +
  coord_flip() + 
  scale_fill_manual(values = c("light green", "dark red")) # the chosen color to be filled is modified manually
savedPlot # call it to see the new chart

savedPlot <- savedPlot + labs(
  title = "GDP per capita in Americas",
  subtitle = "Year 2007",
  x = "Country",
  y = "GDP per capita",
  fill = "Life Expectancy Categories"
)
savedPlot


## Writing data
### Saving data in a format of our choice and in a dedicated folder
ggsave(
  plot = savedPlot,
  filename = here("fig_output", "plot_americas_2007_life_expectancy.pdf")
) # name the plot we want to save 

?ggsave # Using help documentation; the saved plot is not very readable and we can read that it uses the “size of the current graphics device”. That would explain why our saved plots look slightly different. Feel free to explore the documentation to see how to adapt the size e.g. by adapting width, height and units parameter.

### Saving the data as a cleaned dataset, specifying save the data only for Americas
gapminder_americas_2007 <- gapminder |>
  filter(year == 2007 & continent == "Americas") |>
  mutate(
    country_reordered = fct_reorder(country, gdpPercap),
    lifeExpCat = if_else(lifeExp >= mean(lifeExp), "high", "low")
  )
write.csv(gapminder_americas_2007,
          here("data_output", "gapminder_americas_2007.csv"),
          row.names = FALSE
        )


### Modified and finalized visualisation, improved from the workshop variant
final_saved_plot <- gapminder |>
  filter(year == 2007 & continent == "Americas") |>
  mutate(country = fct_reorder(country, gdpPercap)) |>
  ggplot (aes(
    x = country,
    y = gdpPercap,
    fill = lifeExp # using fill for lifeExp; use 'colour' for points and lines
  )) +
  geom_col() +
  coord_flip() +
  scale_fill_viridis_c() 

final_saved_plot <- final_saved_plot + labs(
  title = "GDP per capita in Americas",
  subtitle = "Year 2007",
  x = "Country",
  y = "GDP per capita",
  fill = "Life Expectancy (Years)"
)
final_saved_plot


ggsave(here("fig_output", "gdp_americas_2007.png"),
       plot = final_saved_plot,
       width = 8, height = 7, dpi = 300) # size in inches





# (5 - Introduction to Geospatial Concepts), no scripts to run, concepts only.
### Coordinate reference systems (CRS) --> World Geodetic System 1984 (WGS84) is the best known global reference system (EPSG:4326).

### California CRS --> EPSG:4326 (WGS84 degrees worldwide), EPSG:26945 (State Plane Zone 5 meters, Southern California), EPSG:32611 (UTM 11N meters, drone and raster, Southern California), EPSG:3310 (California Albers equal-area, whole state area)

### Vector can be lines, points, or polygons represented as discrete features. Raster is pixels, represent continuous values like elevation, or categorical classes like land cover.



# (6 - Open and Plot Vector Layers)
### Metadata for vector layers include geometry type, CRS, and extent and can be examined with the sf functions st_geometry_type(), st_crs(), and st_bbox(), respectively.
library(tidyverse) # visualize data
library(sf) # work with spatial vector data

### Importing shapefile and reading it
boundary_Delft <- st_read("data/delft-boundary.shp", quiet = TRUE)
boundary_Delft

### Reading and Checking Spatial Metadata
st_read("data/delft-boundary.shp")
st_geometry_type(boundary_Delft)
st_crs(boundary_Delft)
st_crs(boundary_Delft)$Name # check projection name
st_crs(boundary_Delft)$espg # check espg code number
st_bbox(boundary_Delft) # shows extent, xmin ymin xmax ymax, of the layer stored in boundary_Delft

### Reprojecting a vector layer with boundary_Delft_reprojected
boundary_Delft_reprojected <- st_transform(boundary_Delft, crs = 28992) # reprojects boundary from EPSG 4326 degrees to EPSG 28992 meters
st_crs(boundary_Delft_reprojected) # prints full CRS lines

### Check original and updated variables
st_crs(boundary_Delft)$epsg # prints CRS espg code
st_bbox(boundary_Delft)
st_crs(boundary_Delft)$units_gdal
boundary_Delft

st_crs(boundary_Delft_reprojected)$epsg # prints CRS espg code
st_bbox(boundary_Delft_reprojected)
st_crs(boundary_Delft_reprojected)$units_gdal
boundary_Delft_reprojected

### Plotting a vector layer
ggplot(data = boundary_Delft_reprojected) +
  geom_sf(size = 3, color = "black", fill = "green2") +
  labs(title = "Delft Administrative Boundary") +
  coord_sf(datum = st_crs(28992)) # displays the axes in meters instead of latitudes and longitudes


### Challenge: Import line and point vector layers; Read in delft-streets.shp and delft-leisure.shp and assign them to lines_Delft and points_Delft respectively
lines_Delft <- st_read("data/delft-streets.shp")
points_Delft <- st_read("data/delft-leisure.shp")

st_crs(lines_Delft)$epsg
st_crs(points_Delft)$epsg # points and lines shapefiles already store coordinates in EPSG 28992, so only boundary_Delft was needed transform to match the CRS in EPSG 28992
st_geometry_type(lines_Delft) # shows total features are in each file
st_geometry_type(points_Delft) # shows total features are in each file
st_bbox(lines_Delft) # shows extent for each object
st_geometry_type(points_Delft) # shows extent for each object







# (7 - Explore and plot by vector layer attributes)
### Exploring Query Vector Feature Metadata
lines_Delft # have a look at the data content
ncol(lines_Delft) # number of columns of this data
names(lines_Delft) # names of columns of this data
head(lines_Delft) # give the first 6 row
head(lines_Delft$highway, 10) # locate the column of highway and list out the first 10 rows from result
unique(lines_Delft$highway) # locate the column of highway and list out all unique values in this field

### Using factors in sf objects
factor(lines_Delft$highway) |> levels() # show all unique values, in alphabetical order, excludes NA values

### Challenge: Attributes for different spatial classes; Explore the attributes associated with the points_Delft spatial object.
ncol(points_Delft) # this data has 3 fields
factor(points_Delft$leisure) |> levels() |> head(n=3) # show only unique values for the field leisure, based on alphabetical order, giving out the first 3 rows

### Subset features - select a subset of features from a spatial object of cycleway; Calculate the total length of cycleway, and then plot only the cycleway
cycleway_Delft <- lines_Delft |>
  filter(highway == "cycleway")
nrow(lines_Delft)     # 11244 features
nrow(cycleway_Delft)  # 1397 cycleway features

cycleway_Delft_length <- cycleway_Delft |>
  mutate(length = st_length(geometry))
cycleway_Delft_length |>
  summarise(total_length = sum(length)) # total length is 115550.1 [m]; this summarise() is similar to cycleway_Delft_length to prints total length summary

ggplot(data = cycleway_Delft) +
  geom_sf() +
  labs(title = "Slow mobility network in Delft", subtitle = "Cycleways") +
  coord_sf(datum = st_crs(28992))


### Challenge: Now with motorway
motorway_Delft <- lines_Delft |>
  filter(highway == "motorway")
nrow(motorway_Delft) # 48 motorway features
motorway_Delft_length <- motorway_Delft |>
  mutate(length = st_length(geometry)) |>
  select(everything(), geometry) |>
  summarise(total_length = sum(length)) # this summarise() is similar to motorway_Delft_length to prints total length summary

ggplot(data = motorway_Delft)+
  geom_sf(linewidth = 1.5) +
  labs(title = "Fast mobility network", subtitle = "Motorways") +
  coord_sf(datum = st_crs(28992))


### Customize plots with different colors 
unique(lines_Delft$highway)
road_types <- c("motorway", "primary", "secondary", "cycleway")
lines_Delft_selection <- lines_Delft |>
  filter(highway %in% road_types) |>
  mutate(highway = factor(highway, levels = road_types))

road_colors <- c("blue", "green", "navy", "purple") # assigned colors to "motorway", "primary", "secondary", "cycleway"
ggplot(data = lines_Delft_selection) +
  geom_sf(aes(color = highway)) +
  scale_color_manual(values = road_colors) +
  labs(
    color = "Road Type",
    title = "Mobility Network of Delft",
    subtitle = "Main Roads & Cycleways"
  ) +
  coord_sf(datum = st_crs(28992))


### Challenge: Adjust line width
line_widths <- c(1, 0.75, 0.5, 0.25)
ggplot(data = lines_Delft_selection) +
  geom_sf(aes(color = highway, linewidth = highway)) +
  scale_color_manual(values = road_colors) +
  scale_linewidth_manual(values = line_widths) +
  labs(
    color = "Road Type (Color)",
    linewidth = "Road Type (Thickness)",
    title = "Mobility Network of Delft",
    subtitle = "Main Roads & Cycleways"
  ) +
  coord_sf(datum = st_crs(28992))







# (8 - Plot multiple shapefiles with custom legend)
### Plotting Multiple Vector Layers; We will create a plot that combines our leisure locations (point_Delft), municipal boundary (boundary_Delft) and street (lines_Delft) objects. We will also build a custom legend with unique symbols.

points_Delft$leisure <- factor(points_Delft$leisure)
levels(points_Delft$leisure) |> length() # 15 unique values of the leisure field for points_Delft
leisure_colors <- rainbow(15) # 15 types of colors = 15 unique values

ggplot() +
  geom_sf(data = boundary_Delft_reprojected, fill = "lightgrey", color = "lightgrey") +
  geom_sf(data = lines_Delft_selection, aes(color = highway), linewidth = 1) +
  geom_sf(data = points_Delft, aes(fill = leisure), shape = 21) +
  scale_color_manual(values = road_colors, name = "Road Type") +
  scale_fill_manual(values = leisure_colors, name = "Leisure Location") +
  labs(titled = "Mobility network and leisure in Delft") +
  coord_sf(datum = st_crs(28992))






# (9 - Handling spatial projections and CRS)
### Reading and checking spatial metadata; Working with spatial data from different sources
municipal_boundary_NL <- st_read("data/nl-gemeenten.shp")
country_boundary_NL <- st_read("data/nl-boundary.shp")

st_crs(municipal_boundary_NL)$epsg # prints 28992 meters
st_crs(country_boundary_NL)$epsg # prints 28992 meters
st_crs(boundary_Delft)$epsg # prints 4326 degrees, before
st_crs(boundary_Delft_reprojected)$epsg # prints 28992, after reprojection of changed CRS

ggplot() +
  geom_sf(data = country_boundary_NL, color = "gray18", linewidth = 2) + 
  geom_sf(data = municipal_boundary_NL, color = "gray40") +
  geom_sf(data = boundary_Delft_reprojected, color = "purple", fill = "purple") +
  labs(title = "Map of Contiguous NL Municipal Boundaries") +
  coord_sf(datum = st_crs(28992))

### Export a shapefile
st_write(boundary_Delft_reprojected, "data/boundary_Delft_reprojected.gpkg", driver = "ESRI Shapefile") # using driver = "ESRI Shapefile" ensures that the output is correctly saved as a .shp file









# (15 - Import and Visualize OSM data with Overpass API)
### Extract geospatial data from OpenStreetMap
library(tidyverse)
library(sf)
assign("has_internet_via_proxy", TRUE, environment(curl::has_internet)) # run this line of code to check if connected to internet 

library(osmdata)
bb <- osmdata::getbb("Brielle, NL") # city, country; code
bb

### Extracting features
x <- opq(bbox = bb) |> # opq standards for OSM Overpass query
  add_osm_feature(key = "building") |>
  osmdata_sf() # return an OSM Overpass query as an osmdata object in sf format.
str(x$osm_polygons)

### Mapping with projection and visualisation
buildings <- x$osm_polygons |>
  st_transform(crs = 28992)

start_date <- as.numeric(buildings$start_date)
buildings$build_date <- if_else(start_date < 1900, 1900, start_date)

ggplot(data = buildings) +
  geom_sf(aes(fill = build_date, colour = build_date)) +
  scale_fill_viridis_c(option = "viridis") +
  scale_colour_viridis_c(option = "viridis") +
  coord_sf(datum = st_crs(28992))

### Replicability
extract_buildings <- function(cityname, year = 1900) {
  bb <- getbb(cityname)

  x <- opq(bbox = bb) |>
    add_osm_feature(key = "building") |>
    osmdata_sf()

  buildings <- x$osm_polygons |>
    st_transform(crs = 28992)

  start_date <- as.numeric(buildings$start_date)

  buildings$build_date <- if_else(start_date < year, year, start_date)
  ggplot(data = buildings) +
    geom_sf(aes(fill = build_date, colour = build_date)) +
    scale_fill_viridis_c(option = "viridis") +
    scale_colour_viridis_c(option = "viridis") +
    ggtitle(paste0("Old buildings in ", cityname)) +
    coord_sf(datum = st_crs(28992))
}

extract_buildings("Brielle, NL") # test on Brielle

extract_buildings("Naarden, NL") # test on Naarden




# (16 - Basic GIS operations with R and sf)
library(tidyverse)
library(sf)
library(osmdata)
library(leaflet)
library(lwgeom)
library(units)
assign("has_internet_via_proxy", TRUE, environment(curl::has_internet))

### Conservation in Brielle, NL
bb <- osmdata::getbb("Brielle, NL")
x <- opq(bbox = bb) |>
  add_osm_feature(key = "building") |>
  osmdata_sf()
buildings <- x$osm_polygons |>
  st_transform(crs = 28992)
summary(buildings$start_date)


old <- 1800 # buildings before 1800 classified as old
buildings$start_date <- as.numeric(buildings$start_date)

buildings_old <- buildings |>
  filter(start_date <= old)
ggplot(data = buildings_old) +
  geom_sf(color = "red") +
  coord_sf(datum = st_crs(28992))

### Buffers - creating buffers around polygons, with the goal that the conservation zone should be 100 meters
distance <- 100 # in meters
st_crs(buildings_old) # check to make sure this layer projection is measured in meters; LENGTHUNIT["metre",1]]]

buildings_old_buffer <- st_buffer(x = buildings_old, dist = distance)
ggplot(data = buildings_old_buffer) +
  geom_sf() +
  coord_sf(datum = st_crs(28992))

### Unions - fuse the overlapping buffers into one polygon and then create unique IDs to identify the new polygons
single_old_buffer <- st_union(buildings_old_buffer) |>
  st_cast(to = "POLYGON") |>
  st_as_sf()

nrow(single_old_buffer) # 7 total rows in single_old_buffer 
single_old_buffer <- single_old_buffer |>
  mutate("ID" = as.factor(seq_len(nrow(single_old_buffer)))) |>
  st_transform(crs = 28992)

### Centroids - represent buildings by a single point of ID from single_old_buffer rather than their actual footprint for quicker visualisation speed; s2 works with geographic projections, so to calculate centroids in projected; CRS units (meters), we need to disable it.
sf::sf_use_s2(FALSE)

centroids_old <- st_centroid(buildings_old) |>
  st_transform(crs = 28992)
ggplot() +
  geom_sf(data = single_old_buffer, aes(fill = ID)) +
  geom_sf(data = centroids_old) +
  coord_sf(datum = st_crs(28992))

### Intersection & join - distinguish conservation areas based on the number of historic buildings they contain; find how many centroids each fused buffer polygon contains by intersecting the layer of polygons with the layer of points and the corresponding function is st_intersection() to join the aggregated number of centroids with the original layer, using a spatial left join function st_join(., left=T)
centroids_buffer <-
  st_intersection(centroids_old, single_old_buffer) |> # join the aggregated number of centroids with the original layer
  mutate(n = 1) 

centroid_by_buffer <- centroids_buffer |>
  group_by(ID) |>
  summarise(n_buildings = n())

single_buffer <- single_old_buffer |>
  st_join(centroid_by_buffer, left = TRUE) # joins the centroid_by_buffer

ggplot() +
  geom_sf(data = single_buffer, aes(fill = n_buildings)) +
  scale_fill_viridis_c(
    alpha = 0.8,
    begin = 0.6,
    end = 1,
    direction = -1,
    option = "B"
  ) +
  coord_sf(datum = st_crs(28992))


### Maps of the number of buildings per zone; Calculating area and density of spatial features
ggplot() +
  geom_sf(data = buildings) +
  geom_sf(data= single_buffer, aes(fill = n_buildings), colour = NA) +
  scale_fill_viridis_c(
    alpha = 0.6,
    begin = 0.6,
    end = 1,
    direction = -1,
    option = "B"
  )

single_buffer$area <- st_area(single_buffer) |>
  set_units("km^2")

single_buffer$buildings_old_per_km2 <-
  as.numeric(single_buffer$n_buildings / single_buffer$area)

ggplot() + 
  geom_sf(data = buildings) +
  geom_sf(data = single_buffer,
          aes(fill=buildings_old_per_km2),
          colour = NA) +
  ggtitle("Old buildings per km^2 in Brielle, NL") +
  scale_fill_viridis_c(
    alpha = 0.6,
    begin = 0.6,
    end = 1,
    direction = -1,
    option = "B"
  )
