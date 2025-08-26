CREATE TABLE `transaction_fact` (
  `trans_id` int PRIMARY KEY,
  `atm_id` int,
  `location_id` int,
  `date_id` int,
  `card_type_id` int
);

CREATE TABLE `date_dim` (
  `date_id` int PRIMARY KEY,
  `full_date_time` datetime,
  `year` int,
  `month` int,
  `day` int
);

CREATE TABLE `location_dim` (
  `location_id` int PRIMARY KEY,
  `location` varchar(255),
  `streetname` varchar(255),
  `street_number` varchar(255),
  `latitude` float,
  `longitude` float
);

CREATE TABLE `atm_dim` (
  `atm_id` int PRIMARY KEY,
  `atm_number` varchar(255),
  `atm_manufacturer` varchar(255),
  `atm_location` varchar(255)
);

CREATE TABLE `card_type_dim` (
  `card_type_id` int PRIMARY KEY,
  `card_type` varchar(255)
);

ALTER TABLE `transaction_fact` ADD FOREIGN KEY (`atm_id`) REFERENCES `atm_dim` (`atm_id`);

ALTER TABLE `transaction_fact` ADD FOREIGN KEY (`location_id`) REFERENCES `location_dim` (`location_id`);

ALTER TABLE `transaction_fact` ADD FOREIGN KEY (`date_id`) REFERENCES `date_dim` (`date_id`);

ALTER TABLE `transaction_fact` ADD FOREIGN KEY (`card_type_id`) REFERENCES `card_type_dim` (`card_type_id`);

ALTER TABLE `card_type_dim` ADD FOREIGN KEY (`card_type_id`) REFERENCES `transaction_fact` (`location_id`);
