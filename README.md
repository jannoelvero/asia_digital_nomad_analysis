# asia_digital_nomad_analysis

# Asia Digital Nomad Destination Analysis

## Project Overview

The Asia Digital Nomad Destination Analysis is an end to end data analytics
project designed to compare destinations across Asia using factors relevant
to digital nomads and long stay travelers.

The project combines destination level and country level indicators covering
internet connectivity, affordability, hotel availability, climate, lifestyle
activities, governance, healthcare, disaster risk, and international tourism.

The final analytical dataset contains:

106 destinations

48 Asian countries

31 variables

The project uses Python for data preparation and statistical analysis, MySQL
for relational data storage and SQL analysis, Tableau for visualization and
storytelling, and Kaggle for publishing the final analytical dataset and
notebook.

---

## Project Objectives

The main objective is to evaluate Asian destinations from multiple
perspectives that may influence digital nomad destination selection.

The analysis focuses on:

1. Internet connectivity
2. Affordability
3. Hotel availability
4. Governance
5. Healthcare coverage
6. Disaster risk

The project does not attempt to identify one universally best destination.
Instead, it demonstrates the tradeoffs between different destination
characteristics and supports evidence based destination comparison.

---

## Research Questions

### RQ1: Internet Speed by Destination

How does internet download speed vary across Asian destinations?

The analysis ranks destinations according to available internet download
speed and examines the overall distribution of connectivity performance.

### RQ2: Affordability by Destination

Which destinations offer the greatest affordability?

The Price Level Index is used as a relative affordability indicator. Lower
values represent relatively more affordable locations.

### RQ3: Hotel Availability by Destination

Which destinations have the greatest hotel availability?

Mapped hotel locations within 5 km of each destination are used as an
indicator of accommodation availability and tourism infrastructure.

### RQ4: Governance and Healthcare

Is governance significantly associated with healthcare coverage?

Governance is represented by the Corruption Perceptions Index score, while
healthcare coverage is represented by the UHC Service Coverage Index.

This research question includes formal hypothesis testing.

### RQ5: Disaster Risk by Country

Which Asian countries have the highest disaster risk?

The World Risk Index is used to compare relative disaster risk across
countries.

### RQ6: Healthcare Coverage by Country

Which Asian countries have the highest healthcare coverage?

The UHC Service Coverage Index is used to compare national coverage of
essential health services.

---

## Dataset

The final analytical dataset contains 106 destinations and 31 variables.

Each row represents one destination.

Some indicators are measured at the destination level, while others are
measured at the country level. Country level values are therefore repeated
for destinations belonging to the same country.

Country level statistical analyses use one observation per country to avoid
treating repeated national values as independent observations.

### Main Variable Groups

Geographic information

Internet connectivity

Hotel availability

Affordability

Climate

Destination activities

Governance

Healthcare

Disaster risk

International tourism

---

## Data Dictionary

| Variable | Level | Description |
| --- | --- | --- |
| destination_id | Destination | Unique identifier for each destination |
| destination | Destination | Destination or city name |
| country | Country | Country name |
| iso3 | Country | Three letter ISO country code |
| region | Country | Asian geographic subregion |
| latitude | Destination | Destination latitude |
| longitude | Destination | Destination longitude |
| download_mbps | Destination | Average internet download speed in Mbps |
| upload_mbps | Destination | Average internet upload speed in Mbps |
| latency_ms | Destination | Average internet latency in milliseconds |
| mapped_hotels_5km | Destination | Number of mapped hotels within 5 km |
| price_level_index | Country | Relative price level indicator |
| average_temperature_c | Destination | Average temperature in degrees Celsius |
| average_annual_precipitation_mm | Destination | Average annual precipitation in millimeters |
| beach_available | Destination | Beach availability indicator |
| surfing_available | Destination | Surfing availability indicator |
| diving_available | Destination | Diving availability indicator |
| hiking_available | Destination | Hiking availability indicator |
| cycling_available | Destination | Cycling availability indicator |
| nature_access_available | Destination | Nature access indicator |
| nightlife_available | Destination | Nightlife availability indicator |
| cpi_score | Country | Corruption Perceptions Index score |
| government_effectiveness_score | Country | Government effectiveness indicator |
| political_stability_score | Country | Political stability indicator |
| rule_of_law_score | Country | Rule of law indicator |
| health_expenditure_per_capita_usd | Country | Health expenditure per person in US dollars |
| physicians_per_1000 | Country | Physicians per 1,000 people |
| uhc_service_coverage_index | Country | Universal Health Coverage Service Coverage Index |
| world_risk_index | Country | World Risk Index |
| international_tourist_arrivals | Country | Number of international tourist arrivals |
| tourist_arrivals_year | Country | Reporting year for international tourist arrivals |

---

## Data Sources

The project integrates data from multiple public sources.

### OpenStreetMap

OpenStreetMap and the Overpass API were used for geographic and mapped hotel
information.

Hotel availability represents mapped hotel locations within 5 km of each
destination.

### World Bank

World Bank data were used for international tourism and selected country
level indicators.

International tourist arrivals use the World Bank indicator:

ST.INT.ARVL

International tourism, number of arrivals.

### Transparency International

The Corruption Perceptions Index was used as one of the governance
indicators.

### World Risk Index

The World Risk Index was used to represent country level disaster risk and
vulnerability.

### Additional Data Sources

Additional public data sources were used during project development for:

Internet performance

Climate

Affordability

Governance

Healthcare

Destination characteristics

Exact source metadata and reference periods should be reviewed in the raw
data and project documentation before reuse.

Original data providers retain ownership and licensing rights over their
respective source data.

---

## Tools and Technologies

### Python

Python was used for:

Data collection

Data cleaning

Data validation

Exploratory data analysis

Descriptive statistics

Outlier detection

Probability and statistical analysis

Normality testing

Correlation analysis

Hypothesis testing

Main Python libraries include:

pandas

NumPy

Matplotlib

SciPy

SQLAlchemy

PyMySQL

### MySQL

MySQL was used for:

Relational data storage

Data integration

SQL analysis

Country and destination level tables

Analytical views

Tableau ready views

### Tableau

Tableau was used for:

Data visualization

Destination comparison

Country comparison

Dashboard development

Analytical storytelling

### Kaggle

Kaggle was used to publish:

The final analytical dataset

The reproducible analytical notebook

Project documentation

---

## Project Workflow

The project follows an end to end data analytics workflow.

### 1. Define the Problem

Identify the major factors that may influence destination suitability for
digital nomads.

### 2. Collect Data

Collect destination and country level indicators from public data sources.

### 3. Store Raw Data

Original source data are retained in the raw data directory.

### 4. Clean and Validate Data

Python is used to standardize country names, ISO3 codes, numerical fields,
missing values, and duplicate records.

### 5. Exploratory Data Analysis

The dataset is examined using descriptive statistics, distributions,
outlier analysis, and correlation analysis.

### 6. Statistical Analysis

Normality and statistical relationships are evaluated using appropriate
statistical methods.

### 7. SQL Analysis

Cleaned data are loaded into MySQL for relational storage, integration, and
analytical querying.

### 8. Tableau Visualization

SQL analytical views and cleaned data are used to develop Tableau
visualizations and dashboards.

### 9. Interpretation and Action

Results are interpreted from the perspective of digital nomads and
destination comparison.

### 10. Publication

The final dataset and analytical notebook are prepared for Kaggle, while
the complete project repository is maintained on GitHub.

---

## Exploratory Data Analysis

EDA includes:

Dataset structure inspection

Data type validation

Missing value analysis

Duplicate detection

Descriptive statistics

Univariate analysis

Bivariate analysis

Distribution analysis

Outlier detection

Correlation analysis

The final dataset contains:

106 rows

31 columns

0 duplicate rows

0 duplicate destination IDs

Missing values were retained when source information was unavailable rather
than being automatically replaced with zero.

---

## Outlier Analysis

The IQR method was used to identify potential outliers.

Outliers were detected in several variables, including:

Internet download speed

Internet latency

Mapped hotel availability

Price level index

Political stability

Health expenditure per capita

UHC service coverage

International tourist arrivals

Legitimate extreme observations were retained because large differences
between countries and destinations may represent meaningful real world
variation rather than data errors.

---

## Statistical Analysis

### Normality Testing

The Shapiro Wilk test was used to evaluate normality before selecting
inferential statistical methods.

The significance level used throughout the hypothesis testing process was:

Alpha = 0.05

### RQ4 Hypothesis Test

Research question:

Is governance significantly associated with healthcare coverage?

Variables:

CPI Score

UHC Service Coverage Index

Null hypothesis:

There is no significant association between CPI Score and UHC Service
Coverage Index.

Alternative hypothesis:

There is a significant association between CPI Score and UHC Service
Coverage Index.

The UHC Service Coverage Index did not satisfy the normality assumption.
Therefore, Spearman rank correlation was selected.

### RQ4 Results

Countries analyzed: 47

Spearman correlation: 0.5814

P value: 0.0000182

Alpha: 0.05

Approximate test statistic: 4.7936

Lower critical value: negative 2.0141

Upper critical value: 2.0141

Decision:

Reject the null hypothesis.

### Interpretation

The analysis found a moderate positive and statistically significant
association between CPI Score and UHC Service Coverage Index.

Countries with higher CPI scores tend to have higher UHC service coverage
within the countries analyzed.

The result represents an association and should not be interpreted as
evidence that governance directly causes higher healthcare coverage.

---

## Key Findings

### Internet Connectivity

Internet speed varies substantially across destinations.

Singapore records the highest download speed in the dataset, while several
destinations across different Asian regions also demonstrate strong
connectivity.

### Affordability

The lowest Price Level Index values are concentrated primarily in Southern
Asia.

Destinations in Bhutan, India, Pakistan, and Nepal appear among the most
affordable locations in the dataset.

### Hotel Availability

Istanbul has the highest number of mapped hotels within 5 km, followed by
Kathmandu and Denpasar.

Several established tourism destinations demonstrate substantial mapped
accommodation infrastructure.

### Governance and Healthcare

A statistically significant positive association was identified between
CPI Score and UHC Service Coverage Index.

Spearman correlation was approximately 0.58 with a p value below 0.05.

### Disaster Risk

The Philippines records the highest World Risk Index in the dataset,
followed by India and Indonesia.

Disaster risk represents an important consideration when comparing
otherwise attractive destinations.

### Healthcare Coverage

Singapore and South Korea have the highest UHC Service Coverage Index at
88, followed by Japan at 86.

High healthcare coverage is found across several Asian regions.

---

## Digital Nomad Insights

The analysis demonstrates that destination selection should be
multidimensional.

A destination with excellent internet connectivity may have a relatively
high cost of living.

A highly affordable destination may have different levels of healthcare
coverage or infrastructure.

A destination with substantial tourism infrastructure may also face higher
disaster risk.

Digital nomads should therefore evaluate destinations according to their
individual priorities rather than relying on a single overall indicator.

Important dimensions include:

Connectivity

Affordability

Accommodation

Healthcare

Governance

Disaster risk

Climate

Lifestyle characteristics

---

## Tableau Analysis

The Tableau component translates the analytical results into visual
destination and country comparisons.

The main Tableau analyses include:

Internet Speed by Destination

Affordability by Destination

Hotel Availability by Destination

Governance and Healthcare

Disaster Risk by Country

Healthcare Coverage by Country

Related visualizations are combined where appropriate to create a coherent
analytical story rather than presenting isolated charts.

---

## Repository Structure

```text
asia_digital_nomad_analysis/
│
├── data/
│   ├── raw/
│   └── clean/
│
├── notebooks/
│
├── images/
│
├── sql/
│
├── tableau/
│
└── README.md