<!-- https://www.kaggle.com/datasets/jockeroika/cars-dataset/data -->


## Car Market Data Analysis

This project analyzes car market data using Python (Jupyter Notebook), SQL and Power BI to extract and visualize key business insights about sales performance, pricing, advertisement trends, and car specifications.

The project combines exploratory data analysis (EDA) from the Jupyter Notebook (analysis.ipynb) with several SQL scripts to perform relational queries and aggregations on automotive datasets. Power BI for data visualization

#### Project Overview
&nbsp;
The analysis explores various aspects of the automotive market:

+ Car models and brand specifications

+ Sales data and trends over time

+ Price analysis by model and brand

+ Advertisement behavior across multiple dimensions

+ Trim specifications per brand and model

#### The objective is to identify:

+ Top-selling brands and models

+ Most advertised car types and years

+ Price–profit relationships

+ Sales performance by year and category


#### Data Sources
&nbsp;
This project assumes a relational database containing the following key tables:

| Table           | Description                                         |
|-----------------|-----------------------------------------------------|
| `carmodel`      | Contains car brand and model information            |
| `price`         | Entry-level price per model                         |
| `advertisement` | Advertised car listings with prices and years       |
| `sales`         | Yearly units sold per model                         |
| `trim`          | Design and specification details for each car model |



#### Jupyter Notebook (analysis.ipynb)
&nbsp;
The notebook performs:

+ Data exploration and visualization of each dataset

+ Cleaning and preprocessing to ensure consistency

+ Merging of relational data for in-depth analysis

+ Identification of correlations between sales, pricing, and advertisements


#### Sections:
* Explore the Car Model DataFrame
  - Overview of available brands and models.

* Sales Data Refinement
  - Aggregations and time-based sales trends.

* Price Data Refinement
  - Average pricing, distribution, and variance.

* Trim Data Refinement
  - Specification counts and brand–trim combinations.

* Advertisement Data Refinement
  - Advertisement counts by brand, year, and vehicle type.


#### SQL Analysis Scripts
1. ```advert.sql``` — Advertisement Insights

Analyzes advertisement data to identify:

+ Most advertised body types, fuel types, and usage types (used vs. new)

+ Advertisement distribution by year

+ Most advertised brands and models

+ Monthly advertisement frequency by brand and model

2. ```revenue_pricing.sql``` — Revenue & Pricing Insights

Calculates price and profit performance:

+ Average price per brand, model, and combination

+ Profit analysis based on entry price vs. advertised price

+ Uses CTEs for cleaner calculation of average margins

3. ```total_sales.sql``` — Sales Performance

Evaluates total and segmented car sales:

+ Total unit sales and count of records

+ Sales performance by year, brand, and model

+ Combined brand–model breakdowns ordered by sales volume

4. ```trim.sql``` — Trim & Specifications

Explores trim-level design information:

+ Count of total trim specifications

+ Trim distribution per brand

+ Shows top trim configurations by popularity

### Visualizations

#### Revenue Dashboard
![Revenue](images/revenue_pricing.png)

#### Sales Dashboard
![Sales](images/Sales_Dashboard.png)

#### Advertisement Dashboard
![Advertisement](images/advertisement_dashboard.png)


### How to Run

#### Setup Docker

```
docker volume create postgres_data

docker run -d --name car_db \
    -e POSTGRES_PASSWORD=password \
    -v postgres_data:/var/lib/postgresql/data \
    -p 5431:5432 \
    postgres:15-alpine


docker exec -it car_db psql -U postgres
```

#### Run the SQL Scripts
&nbsp;
1. Connect to your PostgreSQL (or compatible) database.

2. Execute each .sql file in order:
&nbsp;
```
psql -d car_market_db -f advert.sql
psql -d car_market_db -f revenue_pricing.sql
psql -d car_market_db -f total_sales.sql
psql -d car_market_db -f trim.sql
```
 
Run the Notebook `analysis.ipynb`


#### Example Insights

+ Maybach and Rolls-Royce vehicle brands had the higest average revenue sales across the years

+ Ferrari, Rolls-Royce, Aston Martin are vehicle brands with the highest total sales price

+ Ford, Vauxhall, and Volkswagen are vehicle brands sold the most

+ Ford, Audi, and Volkswagen are vehicle brands advertised the most

+ 31.5 million unit vehicles sold across the years

+ Diesel and Petrol Engine were advertised the most


#### Technologies Used

+ Python 

+ Docker

+ PostgreSQL

+ Power BI


### File Structure
```
car_sales_project/
│
├── dataset                       # Raw Dataset
├── images                        # Power bi images
├── notebooks                     # notebook folder
    ├── analysis.ipynb            # Main data exploration notebook
├── sql                           # sql scrips folder
    ├── advert.sql                # Advertisement data analysis
    ├── revenue_pricing.sql       # Pricing and profit analysis
    ├── total_sales.sql           # Sales aggregation queries
    ├── trim.sql                  # Trim-level data exploration
├── src
    ├── new_datasets              # Cleaned Dataset
    ├── connect_postgres.py       # script for sql injection
    ├── db.py                     # engine connection
└── README.md                     # Project documentation (this file)
```

####  Future Improvements

+ Implement predictive models for sales forecasting and price optimization
+ Effect of COVID on vehicle sales


#### Caveat
Data Captured within the year 2000 and early 2021. Data is not up-to-date


 