# AWS Serverless Automated Batch ETL Pipeline
## RDS → Amazon EventBridge → Step Functions →Glue → S3 → Athena → Power BI

### ATM Transaction Analysis – Spar Nord Bank, Denmark

**Technologies:** AWS RDS (MySQL) | Python | SQL | Amazon EC2 | Hadoop | Sqoop | AWS Glue | PySpark | Amazon S3 | AWS Glue Data Catalog | Amazon Athena | Power BI

---

## 1. Project Overview

This project focuses on designing and implementing a batch ETL (Extract, Transform, Load) pipeline to analyse ATM transaction patterns for Spar Nord Bank across Denmark.

The dataset contains approximately **2.5 million ATM withdrawal transaction records from 113 ATMs**, collected during 2017.

The objective is to transform raw transactional data into an analytics-ready dimensional model and generate insights into ATM usage, transaction failures, withdrawal behaviour, and the impact of weather conditions.

The project explores two approaches to building the ETL pipeline:

1. **Traditional ETL:** Amazon RDS → Sqoop → Hadoop HDFS → PySpark → Amazon S3 → Amazon Redshift.
2. **Serverless ETL:** Amazon RDS → AWS Glue → PySpark → Amazon S3 → AWS Glue Data Catalog → Amazon Athena.

The second approach uses AWS Glue as a managed ETL service, reducing the need to maintain Hadoop infrastructure.

## 2. Business Problem

Spar Nord Bank operates ATMs across Denmark and needs to understand transaction patterns and machine performance to improve operational decisions.

The analysis focuses on:

- Identifying ATMs with the highest and lowest transaction activity.
- Analysing failed and inactive transactions.
- Understanding ATM failures under different weather conditions.
- Identifying monthly, weekly, and daily transaction trends.
- Analysing withdrawal amounts and card-type patterns.
- Supporting better ATM operational planning and refill scheduling.

## 3. Dataset Description

The project uses ATM transaction data containing approximately 2.5 million records from 113 ATMs across Denmark during 2017.

| Data Category | Key Attributes |
|---|---|
| Transaction Information | Year, month, day, weekday, hour |
| ATM Details | ATM ID, manufacturer, status |
| Location | Street, ZIP code, latitude, longitude |
| Weather | Temperature, wind speed, pressure, cloud cover, weather type |
| Transaction Details | Card type, currency, service type, amount, error messages |

## 4. Architecture and Data Flow

### A. Traditional ETL Architecture

```text
CSV Dataset
     |
     v
Python + Pandas
     |
     v
Amazon RDS (MySQL)
     |
     v
Amazon EC2
     |
     v
Sqoop
     |
     v
Hadoop HDFS
     |
     v
PySpark Transformation
     |
     v
Amazon S3
     |
     v
Amazon Redshift
     |
     v
SQL Analytics
```

This implementation demonstrates how Sqoop transfers structured data from MySQL RDS into Hadoop HDFS, where PySpark performs the required transformations.

### B. AWS Glue Serverless ETL Architecture

```text
CSV Dataset
     |
     v
Python + Pandas
     |
     v
Amazon RDS (MySQL)
     |
     v
AWS Glue JDBC Connection
     |
     v
AWS Glue Crawler
     |
     v
AWS Glue Data Catalog
     |
     v
AWS Glue ETL Job (PySpark)
     |
     v
Amazon S3
     |
     v
AWS Glue Crawler
     |
     v
AWS Glue Data Catalog
     |
     v
Amazon Athena
     |
     v
SQL Analytics
     |
     v
Power BI
```

The serverless implementation uses AWS Glue to extract data from RDS, perform PySpark transformations, and write the output tables into Amazon S3. Athena then queries the S3 data through the Glue Data Catalog.

## 5. Technologies Used

| Technology | Purpose |
|---|---|
| Amazon RDS (MySQL) | Source database for ATM transaction data |
| MySQL Workbench | Database connection, SQL queries, and table management |
| Python | CSV data ingestion and automation |
| Pandas | Reading and preparing CSV data |
| SQLAlchemy / PyMySQL | Python-to-MySQL database connectivity |
| Amazon EC2 | Compute environment for traditional Hadoop processing |
| Apache Hadoop / HDFS | Distributed storage for the traditional ETL implementation |
| Apache Sqoop | Importing data from MySQL RDS into HDFS |
| AWS Glue | Managed ETL service |
| PySpark | Data cleaning, transformation, and dimensional modelling |
| Amazon S3 | Storage for transformed output files |
| AWS Glue Data Catalog | Metadata and schema management |
| AWS Glue Crawler | Automatic schema discovery |
| Amazon Athena | Serverless SQL analytics on S3 data |
| Amazon Redshift | Target data warehouse in the traditional architecture |
| Power BI | Data visualization and reporting |

## 6. Project Implementation

### Step 1: Amazon RDS Database Creation

- Created an Amazon RDS MySQL database instance.
- Connected to the instance using MySQL Workbench.
- Created the `atm_project` database.
- Created the `atm_database` table to store ATM transaction records.

### Step 2: CSV Data Ingestion Using Python

Used Python, Pandas, SQLAlchemy, and PyMySQL to automate the ingestion of CSV data into MySQL.

The Python script reads the CSV file and inserts the records into the MySQL table hosted on Amazon RDS.

This reduces the need for manual data imports.

### Step 3: Traditional Extraction Using Sqoop and Hadoop

- Launched an Amazon EC2 instance using Amazon Linux 2.
- Installed Java and Hadoop.
- Configured HDFS and YARN.
- Installed and configured Apache Sqoop.
- Added the MySQL JDBC driver.
- Connected Sqoop to the Amazon RDS MySQL database.
- Imported the ATM transaction table into HDFS.

Sqoop parallel processing was configured using `atm_id` as the splitting column and four mappers.

### Step 4: AWS Glue-Based Data Extraction

To explore a managed alternative to Sqoop, implemented an AWS Glue-based extraction workflow.

- Configured the required IAM permissions.
- Created an AWS Glue Data Catalog database.
- Created a JDBC connection to Amazon RDS.
- Configured an AWS Glue Crawler.
- Generated catalog metadata for the source MySQL table.

### Step 5: Data Transformation Using PySpark

Created an AWS Glue ETL job using the PySpark script editor.

The source transaction table was cleaned, transformed, and structured into five output tables:

1. `dim_location`
2. `dim_atm`
3. `dim_date`
4. `dim_card_type`
5. `fact_atm_transaction`

The transformed tables were written as separate CSV outputs into Amazon S3.

### Step 6: Data Storage and Querying Using Amazon S3 and Athena

- Stored the transformed dimensional and fact tables in Amazon S3.
- Created a dedicated Glue Crawler for the S3 output.
- Generated metadata tables in the Glue Data Catalog.
- Used Amazon Athena to query the transformed data directly from S3.

Athena provides serverless SQL querying without requiring a dedicated database cluster for this workflow.

### Step 7: Analytical Queries and Visualization

The project defines analytical questions to investigate ATM transaction behaviour.

Key analytical questions include:

1. Which 10 ATMs have the highest number of inactive transactions?
2. How many ATM failures occur under different weather conditions?
3. Which ATMs have the highest transaction counts throughout the year?
4. What are the monthly trends in inactive transactions?
5. Which ATMs have the highest total withdrawal amounts?
6. How are failed transactions distributed across card types?
7. How does ATM activity differ between weekdays and weekends?
8. What is the most active day for each ATM in the Vejgaard location?

SQL is used for analytical querying, with Power BI identified as the visualization layer.

## 7. Dimensional Data Modelling

The project structures transactional data into dimension tables and a central fact table.

### Dimension Tables

| Table | Description |
|---|---|
| `dim_location` | Geographic information about ATM locations |
| `dim_atm` | ATM identifiers, manufacturer, and location references |
| `dim_date` | Date, time, month, weekday, and related attributes |
| `dim_card_type` | Card categories used in transactions |

### Fact Table

**`fact_atm_transaction`**

Stores transaction-level measures and relevant foreign keys linking the fact records to the dimension tables.

This structure supports analytical queries across ATM, location, date, and card-type dimensions.

## 8. Traditional ETL vs AWS Glue

An important learning outcome was comparing a traditional Hadoop-based ETL pipeline with a managed AWS Glue implementation.

| Sqoop + Hadoop | AWS Glue |
|---|---|
| Requires EC2 infrastructure | Fully managed ETL service |
| Requires HDFS and Hadoop configuration | No self-managed Hadoop cluster |
| Manual environment configuration | Managed execution environment |
| Infrastructure maintenance required | AWS manages the underlying infrastructure |
| Sqoop handles database extraction | JDBC connections and Glue Crawlers support extraction and metadata discovery |
| PySpark transformations | PySpark transformations within Glue |

**Key learning:** AWS Glue provides a more managed and cloud-native approach to batch ETL, reducing infrastructure administration compared with the traditional Sqoop and Hadoop workflow.

## 9. Key Learning Outcomes

Through this project, I gained practical experience in:

- Building batch ETL pipelines.
- Connecting Python applications with MySQL databases.
- Working with Amazon RDS and EC2.
- Understanding Hadoop, HDFS, YARN, and Sqoop.
- Implementing data transformations using PySpark.
- Building managed ETL workflows using AWS Glue.
- Managing schemas and metadata through the Glue Data Catalog.
- Storing transformed datasets in Amazon S3.
- Querying data using Amazon Athena.
- Understanding dimensional modelling and fact/dimension tables.
- Comparing traditional and serverless data engineering approaches.

## 10. Future Improvements

Potential improvements to the project include:

- Automating ETL execution and scheduling.
- Implementing workflow orchestration and monitoring.
- Improving data quality checks and validation.
- Adding incremental data processing.
- Developing interactive Power BI dashboards.
- Implementing more advanced analytical and predictive models.

## 11. Repository Contents

The repository contains the project assignment materials and supporting implementation resources, including:

- MySQL database scripts.
- Dimensional modelling SQL.
- Python/Jupyter Notebook resources for database ingestion.
- Project documentation and implementation references.

Refer to the repository files for the corresponding scripts and implementation details.

## 12. Conclusion

This project provided practical exposure to the complete batch data engineering lifecycle, from raw CSV ingestion and relational database storage to distributed processing, dimensional modelling, cloud storage, and analytical querying.

By implementing both a traditional Sqoop/Hadoop workflow and an AWS Glue-based serverless workflow, the project demonstrates an understanding of different approaches to building scalable data pipelines on AWS.

---

**Project Author:** Akshar Patel

**GitHub Repository:** https://github.com/Axarp/upGrad_AWS_Serverless_ETL_Assignment

**Technical Article:** https://medium.com/@patelakshar2025/aws-serverless-automated-batch-etl-pipeline-fb62169fd276

