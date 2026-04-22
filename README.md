**Montana Rail Industry Analysis**

Comprehensive, reproducible economic and workforce analysis of Montana’s rail industry conducted for the Western Transportation Institute. This project combines public labor market, industry, occupational, demographic, and geospatial data to evaluate the current condition of Montana’s rail sector and support strategic planning.

**Project Overview**

This repository contains all scripts, data workflows, figures, and tables used to build a Montana-focused rail industry report. The work updates and expands earlier western regional transportation analyses by creating Montana-specific outputs using the most recent publicly available data.

**Core themes include**:

- Rail industry employment and wages
- Rail-related occupations and workforce pipeline
- Geographic concentration of rail activity
- County-level infrastructure patterns
- Transportation industry comparisons
- Long-term occupational growth outlook
- Replicable public-data workflows in R
- Main Research Questions
- How large is Montana’s rail industry relative to other transportation industries?
- Which occupations are most important to rail employment in Montana?
- Where is rail infrastructure concentrated across the state?
- Which counties appear most tied to freight and rail activity?
- How do wages compare across rail-related occupations?
- What occupations may face future shortages or growth opportunities?
- How can public data be combined to better understand a specialized industry with suppressed data limitations?

**Data Sources**

\This project uses only public or publicly accessible datasets.

Labor Market Data
- U.S. Bureau of Labor Statistics Occupational Employment and Wage Statistics (OEWS)
- U.S. Bureau of Labor Statistics Quarterly Census of Employment and Wages (QCEW)
- Projections Central long-term occupational projections
Demographic & Business Data
- U.S. Census Bureau County Business Patterns
- U.S. Census Bureau American Community Survey
Geospatial Data
- U.S. Department of Transportation North American Rail Network shapefiles
- U.S. Census Bureau TIGER/Line county shapefiles
- Tribal reservation boundary files

**Major Deliverables**
- Workforce & Occupation Outputs
- Montana rail-related occupations ranked by employment
- Wage tables for rail occupations
- Rail share vs non-rail industry occupation tables
- Growth outlook tables using projections data
Industry Outputs
- Transportation industry employment trends
- Rail vs trucking vs warehousing comparisons
- Montana transportation sector composition figures
- Geographic Outputs
- Montana county rail maps
- Rail mileage by county
- County freight/transportation clusters
- Reservation and infrastructure overlays

Created Montana-specific replacements for legacy western-region report tables and figures, including:

- Transportation expenditures
- Transit systems and intercity connectivity
- Railroads and freight rail mileage
- Transportation growth rates
- Employment share by industry
- Rail workforce tables
- 

**Tools & Software**
- R
- tidyverse
- sf
- ggplot2
- readr
- dplyr
- tidycensus
- openxlsx

Version-controlled using GitHub.

**Key Challenges Solved**
Suppressed county and industry employment data
Matching multiple federal classification systems
Combining tabular and geospatial sources
Translating raw data into publication-quality figures and tables


**Repository Structure**
data/          Raw public datasets
scripts/       Cleaning and analysis scripts
figures/       Final maps and charts
tables/        Exported Excel and CSV outputs

Author

Cooper Brueck
Economics, Montana State University
