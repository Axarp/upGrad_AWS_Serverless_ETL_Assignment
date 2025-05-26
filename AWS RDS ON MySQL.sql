create database atm_project;
use atm_project;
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
SHOW VARIABLES LIKE 'local_infile';
Select * from atm_database;
SELECT COUNT(*) FROM atm_data;


SHOW GLOBAL VARIABLES LIKE 'local_infile';
drop table atm_data_part;

SET GLOBAL local_infile=ON;
LOAD DATA LOCAL INFILE 'C:/your/full/path/to/atm_data_part1.csv'
INTO TABLE atm_database
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SHOW GRANTS FOR CURRENT_USER;