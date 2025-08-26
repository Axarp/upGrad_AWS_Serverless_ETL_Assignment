create database atm_project;
use atm_project;

# there is a three way to import data into MySQL
#1) Pandas + SQLAlchemy: Python projects, automation
#2) LOAD DATA INFILE: Large datasets, performance (we Used)
#3) Table Data Import Wizard: GUI users, quick data upload (for small data)
# Add csv file using table data import wisard and creat new table

CREATE TABLE atm_database (
  year INT,
  month VARCHAR(20),
  day INT,
  weekday VARCHAR(20),
  hour INT,
  atm_status VARCHAR(20),
  atm_id INT PRIMARY KEY,
  atm_manufacturer VARCHAR(50),
  atm_location VARCHAR(100),
  atm_streetname VARCHAR(100),
  atm_street_number INT,
  atm_zipcode INT,
  atm_lat double,
  atm_lon double,
  currency VARCHAR(3),
  card_type VARCHAR(20),
  service VARCHAR(50),
  message_code VARCHAR(20),
  message_text TEXT,
  weather_lat double,
  weather_lon double,
  weather_city_id INT,
  weather_city_name VARCHAR(100),
  temp double,
  pressure Int,
  humidity INT,
  wind_speed INT,
  wind_deg INT,
  rain_3h DECIMAL(5, 2),
  clouds_all INT,
  weather_id INT,
  weather_main VARCHAR(50),
  weather_description VARCHAR(100)
);

Select * from atm_database;
SELECT COUNT(*) FROM atm_database;

-- drop table atm_database;

-- LOAD DATA LOCAL INFILE 'D:\\Axar Degree\\2.PG. Programme IIIT &LJU university\\Class\\Course.4_Data Engineering_2\\5_ETL Project\\Dataset\\atm_data_part1.csv'
-- INTO TABLE atm_database
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 LINES;
