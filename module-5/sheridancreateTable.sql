CREATE DATABASE IF NOT EXISTS CSD430;

USE CSD430;

CREATE TABLE sheridanstatesdata (
    state_id INT AUTO_INCREMENT PRIMARY KEY,
    state_name VARCHAR(50) NOT NULL,
    capital VARCHAR(50),
    abbreviation CHAR(2),
    population BIGINT,
    region VARCHAR(20)
);