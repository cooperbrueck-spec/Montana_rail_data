
library(sf)
library(ggplot2)
library(dplyr)
library(tigris)

options(tigris_use_cache = TRUE)
options(tigris_class = "sf")

# counties
mt_counties <- counties(state = "MT", year = 2023, cb = TRUE) |>
  st_transform(4326)

# reservation shapefile YOU ALREADY HAVE
reservations <- st_read(
  "C:/Users/coope/OneDrive/Western_transportation_institute/Data/cb_2023_us_aiannh_500k/cb_2023_us_aiannh_500k.shp"
) |>
  st_transform(4326)

# Montana only
mt_reservations <- reservations |>
  filter(grepl("Reservation", NAME, ignore.case = TRUE))

ggplot() +
  geom_sf(
    data = mt_counties,
    fill = "grey97",
    color = "grey20",
    linewidth = 0.45
  ) +
  geom_sf(
    data = mt_reservations,
    aes(fill = NAME),
    color = "black",
    linewidth = 0.25,
    alpha = 0.72
  ) +
  theme_minimal()