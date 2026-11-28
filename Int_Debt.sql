CREATE DATABASE international_debt__db;

USE international_debt__db;

SHOW DATABASES;

SELECT DATABASE();


CREATE TABLE debt_data (
    `Country Name` VARCHAR(100),
    `Country Code` VARCHAR(20),
    `Counterpart-Area Name` VARCHAR(100),
    `Counterpart-Area Code` VARCHAR(20),
    `Series Name` VARCHAR(255),
    `Series Code` VARCHAR(50),
    `Year` INT,
    `Debt Value` DOUBLE
);

CREATE TABLE country_data (
    Code VARCHAR(20),
    `Short Name` VARCHAR(100),
    `Table Name` VARCHAR(100),
    `Long Name` VARCHAR(255),
    `Region` VARCHAR(100),
    `Income Group` VARCHAR(100)
);

CREATE TABLE footnote_data (
    `Country Code` VARCHAR(20),
    `Series Code` VARCHAR(50),
    `Year` INT,
    `Description` TEXT
);

CREATE TABLE series_data (
    Code VARCHAR(50),
    `Topic` VARCHAR(255),
    `Indicator Name` VARCHAR(255),
    `Long Definition` TEXT
);

CREATE TABLE country_series_data (
    `Country Code` VARCHAR(20),
    `Series Code` VARCHAR(50)
);


SHOW TABLES;

DESCRIBE debt_data;
DESCRIBE country_data;
DESCRIBE footnote_data;
DESCRIBE series_data;
DESCRIBE country_series_data;


SELECT COUNT(*) AS total_debt_records
FROM debt_data;

SELECT COUNT(*) AS total_country_records
FROM country_data;

SELECT COUNT(*) AS total_footnote_records
FROM footnote_data;

SELECT COUNT(*) AS total_series_records
FROM series_data;

SELECT COUNT(*) AS total_country_series_records
FROM country_series_data;


SELECT * FROM debt_data LIMIT 10;

SELECT * FROM country_data LIMIT 10;

SELECT * FROM footnote_data LIMIT 10;

SELECT * FROM series_data LIMIT 10;

SELECT * FROM country_series_data LIMIT 10;


SELECT COUNT(*) AS missing_country_names
FROM debt_data
WHERE `Country Name` IS NULL;

SELECT COUNT(*) AS missing_country_codes
FROM debt_data
WHERE `Country Code` IS NULL;

SELECT COUNT(*) AS missing_series_codes
FROM debt_data
WHERE `Series Code` IS NULL;

SELECT COUNT(*) AS missing_years
FROM debt_data
WHERE `Year` IS NULL;

SELECT COUNT(*) AS missing_debt_values
FROM debt_data
WHERE `Debt Value` IS NULL;


SELECT
    `Country Code`,
    `Counterpart-Area Code`,
    `Series Code`,
    `Year`,
    COUNT(*) AS duplicate_count
FROM debt_data
GROUP BY
    `Country Code`,
    `Counterpart-Area Code`,
    `Series Code`,
    `Year`
HAVING COUNT(*) > 1;


SELECT COUNT(*) AS country_codes_with_spaces
FROM debt_data
WHERE `Country Code` <> TRIM(`Country Code`);

SELECT COUNT(*) AS series_codes_with_spaces
FROM debt_data
WHERE `Series Code` <> TRIM(`Series Code`);


UPDATE debt_data
SET `Country Code` = TRIM(`Country Code`);

UPDATE debt_data
SET `Series Code` = TRIM(`Series Code`);

UPDATE country_data
SET Code = TRIM(Code);

UPDATE series_data
SET Code = TRIM(Code);

UPDATE country_series_data
SET `Country Code` = TRIM(`Country Code`);

UPDATE country_series_data
SET `Series Code` = TRIM(`Series Code`);


SELECT *
FROM country_series_data
WHERE `Country Code` = 'excluding';

DELETE FROM country_series_data
WHERE `Country Code` = 'excluding';

SELECT *
FROM country_series_data
WHERE `Country Code` = 'excluding';


SELECT COUNT(*) AS total_records
FROM debt_data;

SELECT COUNT(DISTINCT `Country Code`) AS distinct_country_codes
FROM debt_data;

SELECT COUNT(DISTINCT `Series Code`) AS distinct_series_codes
FROM debt_data;

SELECT
    MIN(`Year`) AS earliest_year,
    MAX(`Year`) AS latest_year
FROM debt_data;

SELECT
    MIN(`Debt Value`) AS minimum_debt,
    MAX(`Debt Value`) AS maximum_debt
FROM debt_data;


SELECT
    `Year`,
    SUM(`Debt Value`) AS total_debt
FROM debt_data
WHERE `Series Code` = 'DT.DOD.DECT.CD'
GROUP BY `Year`
ORDER BY `Year`;


SELECT
    `Country Name`,
    `Country Code`,
    SUM(`Debt Value`) AS total_debt
FROM debt_data
WHERE `Series Code` = 'DT.DOD.DECT.CD'
GROUP BY
    `Country Name`,
    `Country Code`
ORDER BY total_debt DESC;


SELECT
    `Country Name`,
    `Country Code`,
    SUM(`Debt Value`) AS total_debt
FROM debt_data
WHERE `Series Code` = 'DT.DOD.DECT.CD'
GROUP BY
    `Country Name`,
    `Country Code`
ORDER BY total_debt DESC
LIMIT 10;


SELECT
    `Counterpart-Area Name`,
    SUM(`Debt Value`) AS total_debt
FROM debt_data
WHERE `Series Code` = 'DT.DOD.DECT.CD'
GROUP BY `Counterpart-Area Name`
ORDER BY total_debt DESC;


SELECT
    d.`Country Name`,
    d.`Country Code`,
    d.`Year`,
    d.`Debt Value`,
    c.`Region`,
    c.`Income Group`
FROM debt_data d
LEFT JOIN country_data c
    ON d.`Country Code` = c.Code;


SELECT
    d.`Country Name`,
    d.`Country Code`,
    d.`Series Code`,
    d.`Series Name`,
    s.`Indicator Name`,
    d.`Year`,
    d.`Debt Value`
FROM debt_data d
LEFT JOIN series_data s
    ON d.`Series Code` = s.Code;


SELECT
    d.`Country Name`,
    d.`Country Code`,
    c.`Region`,
    c.`Income Group`,
    d.`Series Name`,
    d.`Series Code`,
    d.`Year`,
    d.`Debt Value`
FROM debt_data d
LEFT JOIN country_data c
    ON d.`Country Code` = c.Code
LEFT JOIN series_data s
    ON d.`Series Code` = s.Code;


SELECT DISTINCT
    d.`Country Code`
FROM debt_data d
LEFT JOIN country_data c
    ON d.`Country Code` = c.Code
WHERE c.Code IS NULL;


SELECT DISTINCT
    d.`Series Code`
FROM debt_data d
LEFT JOIN series_data s
    ON d.`Series Code` = s.Code
WHERE s.Code IS NULL;


SELECT
    c.Region,
    SUM(d.`Debt Value`) AS total_external_debt
FROM debt_data d
LEFT JOIN country_data c
    ON d.`Country Code` = c.Code
WHERE d.`Series Code` = 'DT.DOD.DECT.CD'
GROUP BY c.Region
ORDER BY total_external_debt DESC;


SELECT
    c.`Income Group`,
    SUM(d.`Debt Value`) AS total_external_debt
FROM debt_data d
LEFT JOIN country_data c
    ON d.`Country Code` = c.Code
WHERE d.`Series Code` = 'DT.DOD.DECT.CD'
GROUP BY c.`Income Group`
ORDER BY total_external_debt DESC;


SELECT
    c.`Short Name`,
    c.Region,
    c.`Income Group`,
    SUM(d.`Debt Value`) AS total_external_debt
FROM debt_data d
LEFT JOIN country_data c
    ON d.`Country Code` = c.Code
WHERE d.`Series Code` = 'DT.DOD.DECT.CD'
GROUP BY
    c.`Short Name`,
    c.Region,
    c.`Income Group`
ORDER BY total_external_debt DESC;


SELECT
    `Country Name`,
    `Year`,
    SUM(`Debt Value`) AS total_external_debt
FROM debt_data
WHERE `Series Code` = 'DT.DOD.DECT.CD'
  AND `Country Code` = 'IND'
GROUP BY
    `Country Name`,
    `Year`
ORDER BY `Year`;


SELECT
    `Country Name`,
    `Year`,
    `Debt Value`
FROM debt_data
WHERE `Series Code` = 'DT.DOD.DECT.CD'
ORDER BY `Debt Value` DESC
LIMIT 10;


SELECT
    `Year`,
    SUM(`Debt Value`) AS total_debt,
    LAG(SUM(`Debt Value`)) OVER (ORDER BY `Year`) AS previous_year_debt
FROM debt_data
WHERE `Series Code` = 'DT.DOD.DECT.CD'
GROUP BY `Year`
ORDER BY `Year`;


SHOW TABLES;

SELECT COUNT(*) FROM debt_data;
SELECT COUNT(*) FROM country_data;
SELECT COUNT(*) FROM footnote_data;
SELECT COUNT(*) FROM series_data;
SELECT COUNT(*) FROM country_series_data;