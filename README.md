Montana Rail Industry Workforce & Economic Profile

Western Transportation Institute (WTI) – Internship Project
Research Focus: Montana Rail Industry

1. Project Overview

This project aims to identify, compile, and analyze workforce and economic data related to the Montana rail industry, with the goal of producing a comprehensive dataset and summary of the industry’s employment structure, wages, projected growth, and occupational composition.

The primary objective is to recreate Table 13 from the West Region Phase 1 JNPR Final Report, but restricted specifically to the Montana rail industry.

The final deliverables will include:

A complete Montana rail workforce dataset

A Montana-specific recreation of Table 13

Additional summary tables and figures

Graphs and demographic breakdowns

A written industry overview

Proper documentation of all data sources

This project is being completed as part of an internship with the Western Transportation Institute (WTI).

2. Core Research Objectives

Identify occupations most relevant to Montana’s rail industry.

Collect workforce data including:

Employment levels

Average wages

Education requirements

Projected growth

Annual openings

Identify current and long-term rail projects affecting Montana.

Compile demographic and structural characteristics of Montana rail.

Document all sources and methodologies used.

3. Defining the Montana Rail Industry

The rail industry will primarily be defined using:

NAICS Codes

482111 – Line-Haul Railroads

482112 – Short Line Railroads

Broader Transportation Supersector (48–49) where necessary

SOC Codes (Occupational Focus)

Initial relevant rail-specific occupations include:

SOC Code	Occupation
53-4011	Locomotive Engineers
53-4021	Railroad Brake, Signal, and Switch Operators
53-4031	Railroad Conductors and Yardmasters

Additional transportation-related occupations may be included if data or industry structure indicates relevance to Montana rail.

Before data collection begins, a screening process will determine:

Which occupations are significantly represented in Montana rail

Which occupations meaningfully affect Montana rail infrastructure and operations

4. Table 13 Replication (Montana Version)

The Montana-specific version of Table 13 will include:

SOC Code

Occupation Title

Number of Employees (Montana)

Average Annual Wage (Montana)

Typical Education Required

Current Employment Level

Projected Employment

Projected Annual Openings

Projected Growth Rate

Data will primarily come from:

BLS Occupational Employment & Wage Statistics (OEWS)

BLS Employment Projections

Montana Department of Labor & Industry (DLI)

O*NET

Railroad Retirement Board (RRB)

5. Data Sources
Primary Data Sources

Bureau of Labor Statistics (BLS)

OEWS (Occupational Employment and Wage Statistics)

Employment Projections

QCEW (Quarterly Census of Employment and Wages)

NAICS/SOC crosswalks

Montana Department of Labor & Industry

Montana-specific employment and wage data

Long-term occupational projections

O*NET

Occupational descriptions

Skills and education requirements

Railroad Retirement Board

Rail workforce retirement statistics

Industry workforce structure

Supporting & Contextual Sources

West Region Phase 1 JNPR Final Report (reference framework)

BLS Rail Workforce document (data source links)

Long-Term Rail Projects (national, adapted for Montana relevance)

State-level rail industry reports

Industry association publications

Montana rail infrastructure and freight reports

6. Repository Structure
Core Reference Documents

West Region Phase 1 JNPR Final
Complete transportation industry review for the western region.
Used as structural guide for Montana-specific replication.

BLS Rail Workforce
Document containing links to BLS rail-related datasets.

Rail Transportation Excel File
National-level rail transportation data.
Serves as structural example; does not include state breakdowns.

Priority Occupation Excel File
List of transportation occupations, job descriptions, and skills.
Used to determine which SOC codes to include.

Long Term Projects
National rail projects; used to identify implications for Montana.

Remaining documents
Contextual materials to:

Identify relevant occupations

Understand Montana rail structure

Identify workforce trends

Identify current job openings

7. Methodology
Step 1: Occupational Identification

Review Priority Occupation file

Review Montana rail employers

Cross-reference SOC codes with NAICS 4821

Identify occupations significantly tied to Montana rail

Step 2: Data Collection

Data will be:

Downloaded manually

Accessed via API where available (BLS API preferred)

Scraped if necessary (with documentation)

Step 3: Data Processing

All data processing will be done in:

RStudio

Excel (for structured table output and WTI sharing)

Step 4: Table Construction

Recreate Table 13 structure

Populate with Montana-specific data

Document source for each variable

Step 5: Visualization

Potential outputs:

Employment trends over time

Wage comparisons

Age and retirement structure (if available)

Growth projections

Montana rail industry overview charts

8. Technical Environment

Primary Environment:

RStudio

Possible R Packages:

blsAPI

tidyverse

httr

jsonlite

readxl

writexl

ggplot2

API Keys:

BLS API (recommended for reproducibility)

All scripts should:

Be modular

Document source and variable definitions

Store raw vs processed data separately

9. Expected Final Outputs

Clean Montana Rail Industry Dataset(s)

Montana-Specific Table 13

Additional summary tables

Graphs and industry visualizations

Written summary of:

Workforce structure

Projected growth

Wage profile

Occupational distribution

Documented data sources and methodology

10. Current Project Status

Project Stage: Initial Phase

Next Steps:

Finalize occupation list

Confirm NAICS scope

Identify which datasets allow Montana-specific breakdowns

Establish API-based workflow for reproducibility

11. Data Documentation & Citations

All datasets must include:

Source

Year

Variable definitions

NAICS/SOC codes used

Access method (download/API/scrape)

Citation formatting does not need to follow strict academic style but must clearly identify:

Where the data came from

When it was accessed

Which dataset/version was used

12. Long-Term Extensions

Potential future additions:

IMPLAN or RIMS II multipliers

Economic impact analysis

Retirement risk modeling (RRB data)

Comparison to Western regional rail industry

Policy implications for Montana workforce development

13. Notes for Codex / Automation

When generating scripts:

Prioritize API-based access where possible.

Use NAICS 482111 and 482112 filters.

Focus first on SOC codes:

53-4011

53-4021

53-4031

Cross-reference Montana DLI projections with BLS projections.

Structure output tables to mirror Table 13 format.

14. Research Question

What is the current structure, wage profile, and projected growth of the Montana rail industry workforce, and how does it compare to broader transportation trends?
