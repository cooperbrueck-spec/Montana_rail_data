library(tidyverse)
library(readxl)

# ------------------------------------------------------------------
# 1. Set folder path
# ------------------------------------------------------------------
data_path <- "C:/Users/coope/OneDrive/Western_transportation_institute/Data"

# ------------------------------------------------------------------
# 2. Get all sector 48-49 yearly files
# ------------------------------------------------------------------
files <- list.files(
  path = data_path,
  pattern = "^oes_research_[0-9]{4}_sec_48-49\\.xlsx$",
  full.names = TRUE
)

# ------------------------------------------------------------------
# 3. Read and combine all files
# ------------------------------------------------------------------
oes_combined <- files |>
  map_dfr(function(file) {
    
    # extract year from filename
    year <- stringr::str_extract(basename(file), "[0-9]{4}") |>
      as.numeric()
    
    # read excel file
    df <- read_excel(file)
    
    # add year column
    df |>
      mutate(year = year)
  })

# ------------------------------------------------------------------
# 4. Inspect result
# ------------------------------------------------------------------
glimpse(oes_combined)

# optional check
count(oes_combined, year)
names(oes_combined)

library(tidyverse)

# ------------------------------------------------------------------
# 1. Standardize key columns
# ------------------------------------------------------------------
oes_clean <- oes_combined |>
  mutate(
    area_title_use = coalesce(area_title, AREA_TITLE),
    naics_use      = coalesce(naics, NAICS),
    occ_code_use   = coalesce(`occ code`, OCC_CODE),
    tot_emp_use    = coalesce(tot_emp, TOT_EMP)
  )

# ------------------------------------------------------------------
# 2. Filter to Montana and industry-total rows only
# ------------------------------------------------------------------
mt_transport_trends <- oes_clean |>
  filter(area_title_use == "Montana") |>
  filter(occ_code_use == "00-0000") |>
  filter(naics_use %in% c("482000", "484000", "485000", "488000")) |>
  mutate(
    industry = case_when(
      naics_use == "482000" ~ "Rail",
      naics_use == "484000" ~ "Trucking",
      naics_use == "485000" ~ "Transit",
      naics_use == "488000" ~ "Support Activities"
    )
  ) |>
  select(year, industry, employment = tot_emp_use) |>
  distinct()

view(mt_transport_trends)


library(tidyverse)

# ------------------------------------------------------------------
# 1. Clean the plotting data
# ------------------------------------------------------------------
mt_transport_trends_plot <- mt_transport_trends |>
  mutate(
    employment = na_if(employment, "**"),
    employment = as.numeric(employment),
    industry = factor(
      industry,
      levels = c("Rail", "Trucking", "Transit", "Support Activities")
    )
  ) |>
  arrange(industry, year)

# ------------------------------------------------------------------
# 2. Check structure
# ------------------------------------------------------------------
glimpse(mt_transport_trends_plot)

# ------------------------------------------------------------------
# 3. Plot
# ------------------------------------------------------------------


oes_clean |>
  filter(
    area_title_use == "Montana",
    naics_use == "482000",
    year %in% 2016:2018
  ) |>
  select(year, occ_code_use, tot_emp_use)


library(tidyverse)

# ------------------------------------------------------------
# 1. Main plot data
# ------------------------------------------------------------
p_trends <- ggplot(
  mt_transport_trends_plot,
  aes(x = year, y = employment, color = industry, group = industry)
) +
  geom_line(linewidth = 1.2, na.rm = TRUE) +
  geom_point(size = 2, na.rm = TRUE) +
  
  # ----------------------------------------------------------
# 2. Add manual connecting segment for Rail: 2015 to 2019
# ----------------------------------------------------------
geom_segment(
  data = tibble(
    x = 2015,
    xend = 2019,
    y = mt_transport_trends_plot |>
      filter(industry == "Rail", year == 2015) |>
      pull(employment),
    yend = mt_transport_trends_plot |>
      filter(industry == "Rail", year == 2019) |>
      pull(employment)
  ),
  aes(x = x, xend = xend, y = y, yend = yend),
  inherit.aes = FALSE,
  color = "#F8766D",
  linewidth = 1.2
) +
  
  scale_x_continuous(breaks = 2012:2024) +
  labs(
    title = "Employment Trends in Transportation Industries in Montana",
    x = "Year",
    y = "Annual Average Employment",
    color = "Industry"
  ) +
  theme_minimal(base_size = 14)

p_trends

# Set figure save path
fig_path <- "C:/Users/coope/OneDrive/Western_transportation_institute/Results/Figures"

# Save plot as PDF
ggsave(
  filename = file.path(fig_path, "mt_transport_employment_trends.pdf"),
  plot = p_trends,
  width = 11,
  height = 7,
  units = "in"
)