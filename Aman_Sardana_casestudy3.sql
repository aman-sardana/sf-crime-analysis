USE case_study;


-- 1. Basic exploration 
SELECT * 
FROM sfcrime2025
LIMIT 100;

DESCRIBE sfcrime2025;

SELECT * 
FROM sfcrime2024
LIMIT 100;


SELECT DISTINCT(IncidentCategory), COUNT(IncidentNumber) AS num_crimes
FROM sfcrime2025
GROUP BY 1
ORDER BY 2 DESC; 

SELECT DISTINCT(PoliceDistrict), COUNT(IncidentNumber) AS num_crimes
FROM sfcrime2025
GROUP BY 1
ORDER BY 2 DESC;

-- 2. Perform EDA on at least 3 columns 
/* Fill in your code here */

/* Add in comments for anything you've found */ 

-- EDA of sfcrime2024

-- EDA 1 What's in the table? 

SELECT *
FROM sfcrime2024;

-- there are 22 columns:
-- RowID: bigint - A unique identifier for each row of data in the dataset
-- IncidentDatetime: String - The date and time when the incident occurred
-- IncidentDate: String - The date the incident occurred
-- IncidentTime: String - The time the incident occurred
-- IncidentYear: Int - The year the incident occurred
-- IncidentDayofWeek: String - The day of week the incident occurred
-- ReportDatetime: String - Distinct from Incident Datetime, Report Datetime is when the report was filed.
-- IncidentID: Int - This is the system generated identifier for incident reports. Incident IDs and Incident Numbers both uniquely identify reports, but Incident Numbers are used when referencing cases and report documents.
-- IncidentNumber: Int - The number issued on the report, sometimes interchangeably referred to as the Case Number. This number is used to reference cases and report documents.
-- ReportTypeCode: String - A system code for report types, these have corresponding descriptions within the dataset.
-- ReportTypeDescription: String - The description of the report type, can be one of: Initial; Initial Supplement; Vehicle Initial; Vehicle Supplement; Coplogic Initial; Coplogic Supplement
-- IncidentCode: Int - Incident Codes are the system codes to describe a type of incident. A single incident report can have one or more incident types associated. In those cases you will see multiple rows representing a unique combination of the Incident ID and Incident Code.
-- IncidentCategory: String - A category mapped on to the Incident Code used in statistics and reporting.
-- IncidentSubcategory: String - A subcategory mapped to the Incident Code that is used for statistics and reporting.
-- IncidentDescription: String - The description of the incident that corresponds with the Incident Code.
-- Resolution: String - The resolution of the incident at the time of the report.
-- PoliceDistrict: String - The Police District where the incident occurred.
-- AnalysisNeighborhood: String - This field is used to identify the neighborhood where each incident occurs.
-- Supervisor District: String - Current Supervisor District
-- SupervisorDistrict2012: String - Previous 2012-2022 Supervisor District
-- Latitude: String - latitude coordinates
-- Longitude: String - longitude coordinates

-- EDA 2 What does one row represent? 

SELECT 
	COUNT(*) AS totalrows
FROM sfcrime2024;
-- 109626 total rows

SELECT
	COUNT(DISTINCT(RowID)) AS distinct_rowid
FROM sfcrime2024;
-- 109626 total distinct rows meaning that there are 0 duplicate row ids
-- and every row is unique

SELECT 
	COUNT(*) AS null_total
FROM sfcrime2024
WHERE RowID IS NULL;
-- 0 null rowids

-- each row represents a single reported crime incident

-- after peforming EDA 4 my interpretation for the representation for each row changed 
-- each row represents a single reported record of an incident and not necessarily unique crime
-- because a single incident can have multiple rows because of the supplement reports 
-- which means i should use incidentnumber and incidentid when counting unique incidents

-- new interpretation of each row:
-- each row represents a single reported record of an incident not necessarily a unique incident

SELECT 
	COUNT(DISTINCT(IncidentID))
FROM sfcrime2024;
-- 89730 unique incidents
-- lesser than the total rows meaning it is basically confirmed that multiple 
-- rows are there per incident

-- EDA 3 What are table dimensions?

DESCRIBE sfcrime2024;
-- there are 22 columns:
-- RowID: bigint - A unique identifier for each row of data in the dataset
-- IncidentDatetime: String - The date and time when the incident occurred
-- IncidentDate: String - The date the incident occurred
-- IncidentTime: String - The time the incident occurred
-- IncidentYear: Int - The year the incident occurred
-- IncidentDayofWeek: String - The day of week the incident occurred
-- ReportDatetime: String - Distinct from Incident Datetime, Report Datetime is when the report was filed.
-- IncidentID: Int - This is the system generated identifier for incident reports. Incident IDs and Incident Numbers both uniquely identify reports, but Incident Numbers are used when referencing cases and report documents.
-- IncidentNumber: Int - The number issued on the report, sometimes interchangeably referred to as the Case Number. This number is used to reference cases and report documents.
-- ReportTypeCode: String - A system code for report types, these have corresponding descriptions within the dataset.
-- ReportTypeDescription: String - The description of the report type, can be one of: Initial; Initial Supplement; Vehicle Initial; Vehicle Supplement; Coplogic Initial; Coplogic Supplement
-- IncidentCode: Int - Incident Codes are the system codes to describe a type of incident. A single incident report can have one or more incident types associated. In those cases you will see multiple rows representing a unique combination of the Incident ID and Incident Code.
-- IncidentCategory: String - A category mapped on to the Incident Code used in statistics and reporting.
-- IncidentSubcategory: String - A subcategory mapped to the Incident Code that is used for statistics and reporting.
-- IncidentDescription: String - The description of the incident that corresponds with the Incident Code.
-- Resolution: String - The resolution of the incident at the time of the report.
-- PoliceDistrict: String - The Police District where the incident occurred.
-- AnalysisNeighborhood: String - This field is used to identify the neighborhood where each incident occurs.
-- Supervisor District: String - Current Supervisor District
-- SupervisorDistrict2012: String - Previous 2012-2022 Supervisor District
-- Latitude: String - latitude coordinates
-- Longitude: String - longitude coordinates

SELECT 
	COUNT(*)
FROM sfcrime2024;
-- 109626 total rows

-- 22 columns and 109626 rows 

-- EDA 4 What values can each column take? (Pick at least 3)

SELECT
	DISTINCT(IncidentCategory)
FROM sfcrime2024;
-- 49 distinct incident categories:
-- Larceny Theft, Burglary, Malicious Mischief, Fraud, Assault, etc

SELECT 
	DISTINCT(Resolution)
FROM sfcrime2024;
-- 4 different resolutions:
-- Open or Active, Cite or Arrest Adult, Unfounded, Exceptional Adult
-- did some research and this is the context for what each of the resolutions mean:
-- Open or Active: still being investigated, no final outcome yet, no arrest yet 
-- Cite or Arrest Adult: suspect was identified and police either gave a ticket or made an arrest 
-- Unfounded: investigation found that crime didnt actually occur or the report was false/mistaken
-- Exceptional Adult: identified suspect but could not proceed because
-- either suspect unavailable(left area, deceased) or victim refused to cooperate or not enough evidence to prosecute

SELECT
	DISTINCT(ReportTypeDescription)
FROM sfcrime2024;
-- 6 different report type descriptions:
-- Coplogic Supplement, Coplogic Initial, Vehicle Initial, Initial, 
-- Initial Supplement, Vehicle Supplement
-- did some digging and this is what they mean:
-- Initial: first official police report of the incident. created when the crime is first recorded
-- Initial Supplement: additional details after the initial report. same incident just more info
-- Coplogic Initial: initial report filed through online reporting system. usually used for non emergencies (theft,vandalism)
-- Coplogic Supplement: followup or update to a Coplogic report
-- Vehicle Initial: initial report related to vehicle incidents
-- Vehicle Supplement: followup or update to vehicle related cases

-- this means that there is a possibility that one crime can have 1 initial and then multiple follow up reports too
-- will need to take this into consideration

-- EDA 5 Check for anything off

SELECT
	DISTINCT(IncidentDayofWeek)
FROM sfcrime2024;
-- day names look fine

SELECT
	DISTINCT(IncidentYear)
FROM sfcrime2024;
-- 2024 looks good

SELECT
	MAX(IncidentDate) AS max_date,
    MIN(IncidentDate) AS min_date
FROM sfcrime2024;
-- max: 2024/12/31
-- min: 2024/01/02
-- looks fine

SELECT *
FROM sfcrime2024
WHERE Latitude IS NULL OR Longitude IS NULL;
-- 0 null looks fine 

-- EDA 6 Check for duplicates

SELECT
	COUNT(*) AS totalrow,
    COUNT(DISTINCT(RowID)) AS distinctrowid
FROM sfcrime2024;
-- total rows = distinct row id
-- no duplicate rows
-- one incident can still appear multiple times 

SELECT
	COUNT(DISTINCT(IncidentDate))
FROM sfcrime2024;
-- 365 looks good 

SELECT
	COUNT(DISTINCT(AnalysisNeighborhood))
FROM sfcrime2024;
-- 42 distinct neighborhoods looks good

-- EDA 7 Check for missing values

SELECT COUNT(*)
FROM sfcrime2024
WHERE Resolution IS NULL;
-- 0 null resolutions looks good

SELECT COUNT(*)
FROM sfcrime2024
WHERE AnalysisNeighborhood IS NULL;
-- 0 null neighboorhoods looks good

SELECT COUNT(*)
FROM sfcrime2024
WHERE IncidentCategory IS NULL;
-- 0 null incident category looks good

-- EDA of sfcrime2025:

-- EDA 1 What's in the table? 

SELECT *
FROM sfcrime2025;

-- same 22 columns as sfcrime2024

-- EDA 2 What does one row represent? 

SELECT 
	COUNT(*) AS totalrows
FROM sfcrime2025;
-- 115835 total rows
-- more than sfcrime2024

SELECT
	COUNT(DISTINCT(RowID)) AS distinct_rowid
FROM sfcrime2025;
-- 115835 total distinct rows meaning that there are 0 duplicate row ids
-- and every row is unique

SELECT 
	COUNT(*) AS null_total
FROM sfcrime2025
WHERE RowID IS NULL;
-- 0 null rowids

-- each row represents a single reported crime incident

-- after peforming EDA 4 my interpretation for the representation for each row changed 
-- each row represents a single reported record of an incident and not necessarily unique crime
-- because a single incident can have multiple rows because of the supplement reports 
-- which means i should use incidentnumber and incidentid when counting unique incidents

-- new interpretation of each row:
-- each row represents a single reported record of an incident not necessarily a unique incident

SELECT 
	COUNT(DISTINCT(IncidentID))
FROM sfcrime2025;
-- 90829 unique incidents
-- lesser than the total rows meaning it is basically confirmed that multiple 
-- rows are there per incident

-- EDA 3 What are table dimensions?

DESCRIBE sfcrime2025;
-- there are 22 columns:
-- RowID: bigint - A unique identifier for each row of data in the dataset
-- IncidentDatetime: String - The date and time when the incident occurred
-- IncidentDate: String - The date the incident occurred
-- IncidentTime: String - The time the incident occurred
-- IncidentYear: Int - The year the incident occurred
-- IncidentDayofWeek: String - The day of week the incident occurred
-- ReportDatetime: String - Distinct from Incident Datetime, Report Datetime is when the report was filed.
-- IncidentID: Int - This is the system generated identifier for incident reports. Incident IDs and Incident Numbers both uniquely identify reports, but Incident Numbers are used when referencing cases and report documents.
-- IncidentNumber: Int - The number issued on the report, sometimes interchangeably referred to as the Case Number. This number is used to reference cases and report documents.
-- ReportTypeCode: String - A system code for report types, these have corresponding descriptions within the dataset.
-- ReportTypeDescription: String - The description of the report type, can be one of: Initial; Initial Supplement; Vehicle Initial; Vehicle Supplement; Coplogic Initial; Coplogic Supplement
-- IncidentCode: Int - Incident Codes are the system codes to describe a type of incident. A single incident report can have one or more incident types associated. In those cases you will see multiple rows representing a unique combination of the Incident ID and Incident Code.
-- IncidentCategory: String - A category mapped on to the Incident Code used in statistics and reporting.
-- IncidentSubcategory: String - A subcategory mapped to the Incident Code that is used for statistics and reporting.
-- IncidentDescription: String - The description of the incident that corresponds with the Incident Code.
-- Resolution: String - The resolution of the incident at the time of the report.
-- PoliceDistrict: String - The Police District where the incident occurred.
-- AnalysisNeighborhood: String - This field is used to identify the neighborhood where each incident occurs.
-- Supervisor District: String - Current Supervisor District
-- SupervisorDistrict2012: String - Previous 2012-2022 Supervisor District
-- Latitude: String - latitude coordinates
-- Longitude: String - longitude coordinates

SELECT 
	COUNT(*)
FROM sfcrime2025;
-- 115835 total rows

-- 22 columns and 115835 rows 

-- EDA 4 What values can each column take? (Pick at least 3)

SELECT
	DISTINCT(IncidentCategory)
FROM sfcrime2025;
-- 50 distinct incident categories:
-- Larceny Theft, Burglary, Malicious Mischief, Fraud, Assault, etc
-- more than 2024 distinct incident categories

SELECT 
	DISTINCT(Resolution)
FROM sfcrime2025;
-- 4 different resolutions:
-- Open or Active, Cite or Arrest Adult, Unfounded, Exceptional Adult
-- did some research and this is the context for what each of the resolutions mean:
-- Open or Active: still being investigated, no final outcome yet, no arrest yet 
-- Cite or Arrest Adult: suspect was identified and police either gave a ticket or made an arrest 
-- Unfounded: investigation found that crime didnt actually occur or the report was false/mistaken
-- Exceptional Adult: identified suspect but could not proceed because
-- either suspect unavailable(left area, deceased) or victim refused to cooperate or not enough evidence to prosecute

SELECT
	DISTINCT(ReportTypeDescription)
FROM sfcrime2025;
-- 6 different report type descriptions:
-- Coplogic Supplement, Coplogic Initial, Vehicle Initial, Initial, 
-- Initial Supplement, Vehicle Supplement
-- did some digging and this is what they mean:
-- Initial: first official police report of the incident. created when the crime is first recorded
-- Initial Supplement: additional details after the initial report. same incident just more info
-- Coplogic Initial: initial report filed through online reporting system. usually used for non emergencies (theft,vandalism)
-- Coplogic Supplement: followup or update to a Coplogic report
-- Vehicle Initial: initial report related to vehicle incidents
-- Vehicle Supplement: followup or update to vehicle related cases

-- this means that there is a possibility that one crime can have 1 initial and then multiple follow up reports too
-- will need to take this into consideration

-- EDA 5 Check for anything off

SELECT
	DISTINCT(IncidentDayofWeek)
FROM sfcrime2025;
-- day names look fine

SELECT
	DISTINCT(IncidentYear)
FROM sfcrime2025;
-- 2025 and 2026. 2026 should not be here 

SELECT
	MAX(IncidentDate) AS max_date,
    MIN(IncidentDate) AS min_date
FROM sfcrime2025;
-- max: 2026/04/25
-- min: 2025/01/02
-- really weird. should filter to 2025 when doing analysis 

SELECT *
FROM sfcrime2025
WHERE Latitude IS NULL OR Longitude IS NULL;
-- 0 null looks fine 

-- EDA 6 Check for duplicates

SELECT
	COUNT(*) AS totalrow,
    COUNT(DISTINCT(RowID)) AS distinctrowid
FROM sfcrime2025;
-- total rows = distinct row id
-- no duplicate rows but doesnt mean no duplocate incidents 
-- one incident can still appear multiple times 

SELECT
	COUNT(DISTINCT(IncidentDate))
FROM sfcrime2025;
-- 479 probably because of the 2026 dates also present

SELECT
	COUNT(DISTINCT(AnalysisNeighborhood))
FROM sfcrime2025;
-- 42 distinct neighborhoods looks good

-- EDA 7 Check for missing values

SELECT COUNT(*)
FROM sfcrime2025
WHERE Resolution IS NULL;
-- 0 null resolutions looks good

SELECT COUNT(*)
FROM sfcrime2025
WHERE AnalysisNeighborhood IS NULL;
-- 0 null neighboorhoods looks good

SELECT COUNT(*)
FROM sfcrime2025
WHERE IncidentCategory IS NULL;
-- 0 null incident category looks good

-- 3. Is crime overall going down from 2024 -> 2025?
/* Fill in your code here */

/* Use a union or a join */

SELECT
	IncidentYear,
    COUNT(DISTINCT(IncidentID)) AS unique_incident
FROM(
	SELECT *
    FROM sfcrime2024
    UNION ALL
    SELECT*
    FROM sfcrime2025
) AS temp
WHERE IncidentYear = 2024 OR IncidentYear = 2025
GROUP BY IncidentYear
ORDER BY IncidentYear;
-- 2024 had 89730 unique incidents and 2025 had 71224 unique incidents
-- i wonder what the difference is

WITH temp1 AS (
	SELECT
		IncidentYear,
		COUNT(DISTINCT(IncidentID)) AS unique_incident
	FROM(
		SELECT *
		FROM sfcrime2024
		UNION ALL
		SELECT*
		FROM sfcrime2025
	) AS temp
	WHERE IncidentYear = 2024 OR IncidentYear = 2025
	GROUP BY IncidentYear
	ORDER BY IncidentYear
)
SELECT
	(
		SELECT
			unique_incident
		FROM temp1
        WHERE IncidentYear = 2025
	)
    -
    (
		SELECT
			unique_incident
		FROM temp1
        WHERE IncidentYear = 2024
    )
    AS diff
FROM temp1;
-- difference is -18506 incidents 
-- like expected a negative change meaning that crime went down
-- i feel like calculating the % change would be helpful too
-- because it is a clean and useful metric which can show a clear comparison
-- % change formula : ((2025 - 2024) / 2024 ) *100

WITH temp1 AS (
	SELECT
		IncidentYear,
		COUNT(DISTINCT(IncidentID)) AS unique_incident
	FROM(
		SELECT *
		FROM sfcrime2024
		UNION ALL
		SELECT*
		FROM sfcrime2025
	) AS temp
	WHERE IncidentYear = 2024 OR IncidentYear = 2025
	GROUP BY IncidentYear
	ORDER BY IncidentYear
)
SELECT
	(
		SELECT
			unique_incident
		FROM temp1
        WHERE IncidentYear = 2025
	)
    -
    (
		SELECT
			unique_incident
		FROM temp1
        WHERE IncidentYear = 2024
    )
    AS diff,
    (((
		SELECT
			unique_incident
		FROM temp1
        WHERE IncidentYear = 2025
	)
    -
    (
		SELECT
			unique_incident
		FROM temp1
        WHERE IncidentYear = 2024
    ))
    /
    (
		SELECT
			unique_incident
		FROM temp1
        WHERE IncidentYear = 2024
    )
    )
    *100 AS percentchange
FROM temp1;

-- amazing a 20.6241% decrease in the unique incidents

-- in terms of unique incidents percent change from 2024 to 2025
-- i think it is safe to say that crime has gone down by 20.6241%

-- 4. What breakdowns might be important to investigate? 
-- Pick at least 3 breakdowns
-- Think type of crime, think geographic, think resolution, etc... 
/* Fill in your code here */

-- breakdown by crime type

SELECT
	IncidentYear,
    IncidentCategory,
    COUNT(DISTINCT(IncidentID)) AS unique_incident
FROM(
	SELECT *
    FROM sfcrime2024
    UNION ALL
    SELECT*
    FROM sfcrime2025
) AS temp
WHERE IncidentYear = 2024 OR IncidentYear = 2025
GROUP BY IncidentYear,IncidentCategory
ORDER BY IncidentYear,IncidentCategory;
-- top crime ranked?

WITH temp1 AS (
	SELECT
		IncidentYear,
		IncidentCategory,
		COUNT(DISTINCT(IncidentID)) AS unique_incident
	FROM(
		SELECT *
		FROM sfcrime2024
		UNION ALL
		SELECT*
		FROM sfcrime2025
	) AS temp
	WHERE IncidentYear = 2024 OR IncidentYear = 2025
	GROUP BY IncidentYear,IncidentCategory
	ORDER BY IncidentYear,IncidentCategory
)
SELECT
	*,
    RANK() OVER(
		PARTITION BY IncidentYear
        ORDER BY unique_incident DESC
	) AS crime_rank
FROM temp1
WHERE IncidentYear = 2024 OR IncidentYear = 2025
ORDER BY IncidentYear,crime_rank;
-- seems that Larceny Theft and Assault are the top 2 in both years

-- would be a good idea to look at the lag to see how each category changed 
WITH temp1 AS (
	SELECT
		IncidentYear,
		IncidentCategory,
		COUNT(DISTINCT(IncidentID)) AS unique_incident
	FROM(
		SELECT *
		FROM sfcrime2024
		UNION ALL
		SELECT*
		FROM sfcrime2025
	) AS temp
	WHERE IncidentYear = 2024 OR IncidentYear = 2025
	GROUP BY IncidentYear,IncidentCategory
	ORDER BY IncidentYear,IncidentCategory
)
SELECT
	IncidentYear,
    IncidentCategory,
    unique_incident - 
    LAG(unique_incident) OVER(
		PARTITION BY IncidentCategory
        ORDER BY IncidentYear
	) AS diff
FROM temp1
WHERE IncidentYear = 2024 OR IncidentYear = 2025
ORDER BY IncidentYear,diff;
-- 2024 is null because there is no prev year to compare with
-- drug offence increased the most from 2024 to 2025 followed by warrant

-- breakdown by neighborhood

SELECT
	IncidentYear,
    AnalysisNeighborhood,
    COUNT(DISTINCT(IncidentID)) AS unique_incident
FROM(
	SELECT *
    FROM sfcrime2024
    UNION ALL
    SELECT*
    FROM sfcrime2025
) AS temp
WHERE IncidentYear = 2024 OR IncidentYear = 2025
GROUP BY IncidentYear,AnalysisNeighborhood
ORDER BY IncidentYear,AnalysisNeighborhood;
-- top neighborhood ranked?

WITH temp1 AS (
	SELECT
		IncidentYear,
		AnalysisNeighborhood,
		COUNT(DISTINCT(IncidentID)) AS unique_incident
	FROM(
		SELECT *
		FROM sfcrime2024
		UNION ALL
		SELECT*
		FROM sfcrime2025
	) AS temp
	WHERE IncidentYear = 2024 OR IncidentYear = 2025
	GROUP BY IncidentYear,AnalysisNeighborhood
	ORDER BY IncidentYear,AnalysisNeighborhood
)
SELECT
	*,
    RANK() OVER(
		PARTITION BY IncidentYear
        ORDER BY unique_incident DESC
	) AS neighborhood_rank
FROM temp1
WHERE IncidentYear = 2024 OR IncidentYear = 2025
ORDER BY IncidentYear,neighborhood_rank;
-- Tenderloin, Mission, South of Market are all top 3 in both years

-- breakdown by resolution

SELECT
	IncidentYear,
    Resolution,
    COUNT(DISTINCT(IncidentID)) AS unique_incident
FROM(
	SELECT *
    FROM sfcrime2024
    UNION ALL
    SELECT*
    FROM sfcrime2025
) AS temp
WHERE IncidentYear = 2024 OR IncidentYear = 2025
GROUP BY IncidentYear,Resolution
ORDER BY IncidentYear,Resolution;
-- most of the incidents resolution is Cite or Arrest Adult 
-- followed by Exceptional Adult

-- 5. What other time-based factors might be important to investigae?
-- Pick at least 2 and investigate (day of week, seasonality, major events, etc) 
/* Fill in your code here */

-- month

SELECT
	IncidentYear,
    MONTH(IncidentDate) AS month_date,
    COUNT(DISTINCT(IncidentID)) AS unique_incident
FROM(
	SELECT *
    FROM sfcrime2024
    UNION ALL
    SELECT*
    FROM sfcrime2025
) AS temp
WHERE IncidentYear = 2024 OR IncidentYear = 2025
GROUP BY IncidentYear,month_date
ORDER BY IncidentYear,month_date;	
-- would be good idea to use lag

-- month with lag

WITH temp1 AS (
	SELECT
		IncidentYear,
		MONTH(IncidentDate) AS month_date,
		COUNT(DISTINCT(IncidentID)) AS unique_incident
	FROM(
		SELECT *
		FROM sfcrime2024
		UNION ALL
		SELECT*
		FROM sfcrime2025
	) AS temp
	WHERE IncidentYear = 2024 OR IncidentYear = 2025
	GROUP BY IncidentYear,MONTH(IncidentDate)
	ORDER BY IncidentYear,MONTH(IncidentDate)
)
SELECT
	IncidentYear,
    month_date,
    unique_incident,
    unique_incident
    -
    LAG(unique_incident) OVER(
		PARTITION BY month_date
        ORDER BY IncidentYear
    ) AS diff
FROM temp1
ORDER BY month_date,unique_incident;
-- overall crime decreased from 2024 to 2025
-- the largest difference was in july where unique incidents went down
-- by 2133

-- day of week

SELECT
	IncidentYear,
    IncidentDayofWeek,
    COUNT(DISTINCT(IncidentID)) AS unique_incident
FROM(
	SELECT *
    FROM sfcrime2024
    UNION ALL
    SELECT*
    FROM sfcrime2025
) AS temp
WHERE IncidentYear = 2024 OR IncidentYear = 2025
GROUP BY IncidentYear,IncidentDayofWeek
ORDER BY COUNT(DISTINCT(IncidentID)) DESC;
-- overall the crime varied a lot across different days of the week
-- Friday had the most unique incidents in 2024 (13554) and 2025 (10944)
-- this was so unexpected why does tuesday have the second most number of 
-- crime in 2024 with 13288 incidents
-- in 2025 wednesday had the second most unique incidents with 10798

-- lets look at the top 3 crime categories on these days

WITH temp1 AS (
	SELECT
		IncidentYear,
        IncidentDayofWeek,
        IncidentCategory,
		COUNT(DISTINCT(IncidentID)) AS unique_incident
	FROM(
		SELECT *
		FROM sfcrime2024
		UNION ALL
		SELECT*
		FROM sfcrime2025
	) AS temp
	WHERE (IncidentYear = 2024 OR IncidentYear = 2025)
	GROUP BY IncidentYear,IncidentDayofWeek,IncidentCategory
	ORDER BY IncidentYear,IncidentDayofWeek,IncidentCategory
), temp2 AS(
	SELECT
		*,
        RANK() OVER(
			PARTITION BY IncidentYear,IncidentDayofWeek
            ORDER BY unique_incident DESC
		) AS rn
	FROM temp1
)
SELECT *
FROM temp2
WHERE rn <=3
ORDER BY IncidentYear,IncidentDayofWeek,rn;
-- Larceny Theft consistently ranked #1 everyday
-- rest of the crime is varying by day.


-- impoortant dates

WITH temp1 AS (
	SELECT
		IncidentYear,
		(IncidentDate),
		COUNT(DISTINCT(IncidentID)) AS unique_incident
	FROM(
		SELECT *
		FROM sfcrime2024
		UNION ALL
		SELECT*
		FROM sfcrime2025
	) AS temp
	WHERE IncidentYear = 2024 OR IncidentYear = 2025
	GROUP BY IncidentYear,IncidentDate
	ORDER BY IncidentYear,IncidentDate
)
SELECT
	IncidentYear,
    IncidentDate,
    unique_incident
FROM temp1
WHERE DATE_FORMAT(IncidentDate,'%m-%d') = '01-01' OR
	DATE_FORMAT(IncidentDate,'%m-%d') = '07-04' OR
	DATE_FORMAT(IncidentDate,'%m-%d') = '10-31'OR 
    DATE_FORMAT(IncidentDate,'%m-%d') = '12-25'
ORDER BY IncidentYear,IncidentDate;
-- looks like 4th of july and halloween have the most number of incidents 
-- why is 1st jan not showing up?

SELECT *
FROM sfcrime2025
ORDER BY IncidentDate ASC;
-- seems like the data in the table starts on 2nd jan 
-- maybe using 31st december might allude to what incidents are looking like on those days.
-- also would be easier to read results if i add labels

WITH temp1 AS (
	SELECT
		IncidentYear,
		(IncidentDate),
		COUNT(DISTINCT(IncidentID)) AS unique_incident
	FROM(
		SELECT *
		FROM sfcrime2024
		UNION ALL
		SELECT*
		FROM sfcrime2025
	) AS temp
	WHERE IncidentYear = 2024 OR IncidentYear = 2025
	GROUP BY IncidentYear,IncidentDate
	ORDER BY IncidentYear,IncidentDate
)
SELECT
	IncidentYear,
    IncidentDate,
    unique_incident,
    CASE
		WHEN DATE_FORMAT(IncidentDate,'%m-%d') = '12-31'
			THEN 'new year eve'
		WHEN DATE_FORMAT(IncidentDate,'%m-%d') = '07-04'
			THEN '4th of july'
		WHEN DATE_FORMAT(IncidentDate,'%m-%d') = '10-31'
			THEN 'halloween'
		WHEN DATE_FORMAT(IncidentDate,'%m-%d') = '12-25'
			THEN 'christmas'
		ELSE IncidentDate
	END AS day_name
FROM temp1
WHERE DATE_FORMAT(IncidentDate,'%m-%d') = '12-31' OR
	DATE_FORMAT(IncidentDate,'%m-%d') = '07-04' OR
	DATE_FORMAT(IncidentDate,'%m-%d') = '10-31'OR 
    DATE_FORMAT(IncidentDate,'%m-%d') = '12-25'
ORDER BY IncidentYear,IncidentDate;
-- christmas has the lowest crime out of the 4 major dates
-- with 142 unique incidents in 2024 and 98 in 2025
-- 4th of july has the most crime in 2024 compared to the rest of the major dates
-- with 259 unique incidents followed by halloween by 236 unique incidents 
-- followed by 231 on new years eve
-- in 2025 halloween had the most crime with 241 incidents followed by 
-- 4th of july with 202 incidents followed by new years eve with 195.

-- would be nice to look at the top 3 crime on these dates 

WITH temp1 AS (
	SELECT
		IncidentYear,
		(IncidentDate),
        CASE
			WHEN DATE_FORMAT(IncidentDate,'%m-%d') = '12-31'
				THEN 'new year eve'
			WHEN DATE_FORMAT(IncidentDate,'%m-%d') = '07-04'
				THEN '4th of july'
			WHEN DATE_FORMAT(IncidentDate,'%m-%d') = '10-31'
				THEN 'halloween'
			WHEN DATE_FORMAT(IncidentDate,'%m-%d') = '12-25'
				THEN 'christmas'
		END AS day_name,
		COUNT(DISTINCT(IncidentID)) AS unique_incident,
        IncidentCategory
	FROM(
		SELECT *
		FROM sfcrime2024
		UNION ALL
		SELECT*
		FROM sfcrime2025
	) AS temp
	WHERE (IncidentYear = 2024 OR IncidentYear = 2025)
		AND (
        DATE_FORMAT(IncidentDate,'%m-%d') = '12-31' OR
		DATE_FORMAT(IncidentDate,'%m-%d') = '07-04' OR
		DATE_FORMAT(IncidentDate,'%m-%d') = '10-31'OR 
		DATE_FORMAT(IncidentDate,'%m-%d') = '12-25'
        )
	GROUP BY IncidentYear,IncidentDate,day_name,IncidentCategory
	ORDER BY IncidentYear,IncidentDate,day_name,IncidentCategory
), temp2 AS(
	SELECT
		*,
        RANK() OVER(
			PARTITION BY IncidentYear,day_name
            ORDER BY unique_incident DESC
		) AS rn
	FROM temp1
)
SELECT *
FROM temp2
WHERE rn <=3
ORDER BY IncidentYear,day_name,rn;

-- Larceny Theft consistently ranked #1 across all major days except 
-- halloween in 2025 where assault was ranked #1

-- 6. What plots might be useful to make here? 
-- Select and create at least 4 different plots showing crime trends, outliers, etc

-- Extra credit for extra-nice maps or otherwise extra-wonderful plots

/* Fill in your code here */
/* Attach any other code you are using, as well as pdf of any plots */

-- plot 2: crime by month

CREATE VIEW query2 AS
SELECT
	IncidentYear,
    MONTH(IncidentDate) AS month_date,
    COUNT(DISTINCT(IncidentID)) AS unique_incident
FROM(
	SELECT *
    FROM sfcrime2024
    UNION ALL
    SELECT*
    FROM sfcrime2025
) AS temp
WHERE IncidentYear = 2024 OR IncidentYear = 2025
GROUP BY IncidentYear,MONTH(IncidentDate);

-- plot 3: incident category lag 

CREATE VIEW query3 AS
WITH temp1 AS (
	SELECT
		IncidentYear,
		IncidentCategory,
		COUNT(DISTINCT(IncidentID)) AS unique_incident
	FROM(
		SELECT *
		FROM sfcrime2024
		UNION ALL
		SELECT *
		FROM sfcrime2025
	) AS temp
	WHERE IncidentYear = 2024 OR IncidentYear = 2025
	GROUP BY IncidentYear,IncidentCategory
	ORDER BY IncidentYear,IncidentCategory
)
SELECT
	IncidentYear,
    IncidentCategory,
    unique_incident,
    unique_incident - 
    LAG(unique_incident) OVER(
		PARTITION BY IncidentCategory
        ORDER BY IncidentYear
	) AS diff
FROM temp1
WHERE IncidentYear = 2024 OR IncidentYear = 2025;

-- plot 4: neighborhoods with highest crime

CREATE VIEW query4 AS
SELECT
	IncidentYear,
    AnalysisNeighborhood,
    COUNT(DISTINCT(IncidentID)) AS unique_incident
FROM(
	SELECT *
    FROM sfcrime2024
    UNION ALL
    SELECT*
    FROM sfcrime2025
) AS temp
WHERE IncidentYear = 2024 OR IncidentYear = 2025
GROUP BY IncidentYear,AnalysisNeighborhood;

-- plot 5: top 10 crime categories

CREATE VIEW query5 AS
SELECT
	IncidentYear,
    IncidentCategory,
    COUNT(DISTINCT(IncidentID)) AS unique_incident
FROM(
	SELECT *
    FROM sfcrime2024
    UNION ALL
    SELECT*
    FROM sfcrime2025
) AS temp
WHERE IncidentYear = 2024 OR IncidentYear = 2025
GROUP BY IncidentYear,IncidentCategory;

-- plot 6: cases solved vs not solved

CREATE VIEW query6 AS
SELECT
	IncidentYear,
    CASE
		WHEN Resolution = 'Cite or Arrest Adult'
			THEN 'solved'
		WHEN Resolution = 'Open or Active'
			THEN 'unresolved'
		ELSE
			'other'
	END AS temp1,
    COUNT(DISTINCT(IncidentID)) AS unique_incident
FROM(
	SELECT *
    FROM sfcrime2024
    UNION ALL
    SELECT*
    FROM sfcrime2025
) AS temp
WHERE IncidentYear = 2024 OR IncidentYear = 2025
GROUP BY IncidentYear,temp1;

-- plot 7: average crime report per incident by year

CREATE VIEW query7 AS
WITH temp1 AS (
	SELECT
		IncidentYear,
		IncidentID,
		COUNT(*) AS total
	FROM(
		SELECT *
		FROM sfcrime2024
		UNION ALL
		SELECT*
		FROM sfcrime2025
	) AS temp
	WHERE IncidentYear = 2024 OR IncidentYear = 2025
	GROUP BY IncidentYear,IncidentID
	ORDER BY IncidentYear
)
SELECT
	IncidentYear,
    AVG(total) AS avgreportperincident
FROM temp1
GROUP BY IncidentYear;

-- plot 8: heatmap

CREATE VIEW query8 AS
SELECT
	IncidentYear,
    IncidentID,
    IncidentCategory,
    AnalysisNeighborhood,
    Latitude,
    Longitude
FROM(
	SELECT *
    FROM sfcrime2024
    UNION ALL
    SELECT*
    FROM sfcrime2025
) AS temp
WHERE IncidentYear = 2024 OR IncidentYear = 2025;

-- 7. WHere are the most safe / least safe neighborhoods? 
-- Include comments on how you would define safety, based on this data

-- lets define saftey
-- i can define saftey as having less crime incidents in a neighborhoods
-- to avoid bias from one year i decided to combine the 2 years and taken a average

SELECT
	AnalysisNeighborhood,
    COUNT(DISTINCT(IncidentID)) / 2 AS avgunique_incident
FROM(
	SELECT *
    FROM sfcrime2024
    UNION ALL
    SELECT*
    FROM sfcrime2025
) AS temp
GROUP BY AnalysisNeighborhood
ORDER BY avgunique_incident DESC;

-- neighborhoods like Tenderloin,Mission,South of Market have the most
-- avgerage number of incidents so therefore are not relatively safe as compared
-- to the other neighborhoods

SELECT
	AnalysisNeighborhood,
    COUNT(DISTINCT(IncidentID)) / 2 AS avgunique_incident
FROM(
	SELECT *
    FROM sfcrime2024
    UNION ALL
    SELECT*
    FROM sfcrime2025
) AS temp
GROUP BY AnalysisNeighborhood
ORDER BY avgunique_incident;

-- neighborhoods like Presidio,Lincoln Park,Seacliff have the lowest
-- average number of incidents so there are safe

-- but i cant consider this as a complete analysis because it doesnt 
-- account for population size and/or difference in crime severity

-- 8. Write 1/2 page to 1 page summary of what you've found for crime trends. 
-- Did crime drop? If so by how much? What nuances/caveats are there? What data is missing?
-- Pay attention to narrative structure and clarity
-- If there are any lingering questions, investigate further and/or note them in your summary.



-- 9. Extra credit for extra analysis
-- Can you compare to other cities? Other time periods? Find other trends? 

-- how did covid 19 affect crime in sf?

-- for this i would need to analyze data from 2018,2020,2022,then current
-- i queried the 2018-present table on the website to filter it only to the years 
-- 2018, 2020, 2022, 2024

SELECT *
FROM sfcrime_multiple_years;

SELECT 
	DISTINCT IncidentYear
FROM sfcrime_multiple_years
ORDER BY IncidentYear;

-- looks like export was correct

DESCRIBE sfcrime_multiple_years;
-- there are 22 columns:
-- RowID: bigint - A unique identifier for each row of data in the dataset
-- IncidentDatetime: String - The date and time when the incident occurred
-- IncidentDate: String - The date the incident occurred
-- IncidentTime: String - The time the incident occurred
-- IncidentYear: Int - The year the incident occurred
-- IncidentDayofWeek: String - The day of week the incident occurred
-- ReportDatetime: String - Distinct from Incident Datetime, Report Datetime is when the report was filed.
-- IncidentID: Int - This is the system generated identifier for incident reports. Incident IDs and Incident Numbers both uniquely identify reports, but Incident Numbers are used when referencing cases and report documents.
-- IncidentNumber: Int - The number issued on the report, sometimes interchangeably referred to as the Case Number. This number is used to reference cases and report documents.
-- ReportTypeCode: String - A system code for report types, these have corresponding descriptions within the dataset.
-- ReportTypeDescription: String - The description of the report type, can be one of: Initial; Initial Supplement; Vehicle Initial; Vehicle Supplement; Coplogic Initial; Coplogic Supplement
-- IncidentCode: Int - Incident Codes are the system codes to describe a type of incident. A single incident report can have one or more incident types associated. In those cases you will see multiple rows representing a unique combination of the Incident ID and Incident Code.
-- IncidentCategory: String - A category mapped on to the Incident Code used in statistics and reporting.
-- IncidentSubcategory: String - A subcategory mapped to the Incident Code that is used for statistics and reporting.
-- IncidentDescription: String - The description of the incident that corresponds with the Incident Code.
-- Resolution: String - The resolution of the incident at the time of the report.
-- PoliceDistrict: String - The Police District where the incident occurred.
-- AnalysisNeighborhood: String - This field is used to identify the neighborhood where each incident occurs.
-- Supervisor District: String - Current Supervisor District
-- SupervisorDistrict2012: String - Previous 2012-2022 Supervisor District
-- Latitude: String - latitude coordinates
-- Longitude: String - longitude coordinates


SELECT
	IncidentYear,
    COUNT(DISTINCT(IncidentID)) AS unique_incident
FROM sfcrime_multiple_years
GROUP BY IncidentYear
ORDER BY IncidentYear;

-- now in order to actually see the change i will use lag
-- across the years in the dataset

WITH temp1 AS (
	SELECT
		IncidentYear,
		COUNT(DISTINCT IncidentID) AS unique_incident
	FROM sfcrime_multiple_years
	GROUP BY IncidentYear
)
SELECT
	IncidentYear,
	unique_incident,
	unique_incident -
		LAG(unique_incident) OVER (
			ORDER BY IncidentYear
		) AS diff
FROM temp1
ORDER BY IncidentYear;

-- looks like 2020 had the biggest change in crime compared to the rest 
-- 2020 is compared with 2018 , 2022 is compared with 2020 , 2024 is compared to 2022
-- with a 24574 decrease in unique incidents in crime from 2018
-- this could mean covid 19 restrictions could have lowered incidents
-- because the difference between 2022 to 2020 is 14180 increase
-- since it is positive that means the crime increased 

-- crime categories per year?

SELECT
	IncidentYear,
	IncidentCategory,
	COUNT(DISTINCT IncidentID) AS unique_incident
FROM sfcrime_multiple_years
GROUP BY IncidentYear, IncidentCategory
ORDER BY IncidentYear, unique_incident DESC;

-- top 5 crime categories per year?

WITH temp1 AS (
	SELECT
		IncidentYear,
		IncidentCategory,
		COUNT(DISTINCT IncidentID) AS unique_incident
	FROM sfcrime_multiple_years
	GROUP BY IncidentYear, IncidentCategory
),
temp2 AS (
	SELECT
		*,
		RANK() OVER (
			PARTITION BY IncidentYear
			ORDER BY unique_incident DESC
		) AS rn
	FROM temp1
)
SELECT *
FROM temp2
WHERE rn <= 5
ORDER BY IncidentYear, rn;
-- Larceny Theft is consistently ranked #1 in this set of years

-- extra credit plot 1: time series of crime over the years

CREATE VIEW extracredit1 AS
SELECT
	IncidentYear,
	COUNT(DISTINCT IncidentID) AS unique_incident
FROM sfcrime_multiple_years
GROUP BY IncidentYear
ORDER BY IncidentYear;

-- extra credit plot 2: crime by month

CREATE VIEW extracredit2 AS
SELECT
	IncidentYear,
	MONTH(IncidentDate) AS month_date,
	COUNT(DISTINCT IncidentID) AS unique_incident
FROM sfcrime_multiple_years
GROUP BY IncidentYear, month_date
ORDER BY IncidentYear, month_date;

-- extra credit plot 3: top crime by year

CREATE VIEW extracredit3 AS
WITH temp1 AS (
	SELECT
		IncidentYear,
		IncidentCategory,
		COUNT(DISTINCT IncidentID) AS unique_incident
	FROM sfcrime_multiple_years
	WHERE IncidentYear IN (2018, 2020, 2022, 2024)
	GROUP BY IncidentYear, IncidentCategory
),
temp2 AS (
	SELECT
		*,
		RANK() OVER(
			PARTITION BY IncidentYear
			ORDER BY unique_incident DESC
		) AS rn
	FROM temp1
)
SELECT *
FROM temp2
WHERE rn <= 5;

-- more extra credit:
-- SF vs LA

-- la crime data:
-- https://data.lacity.org/Public-Safety/Crime-Data-from-2020-to-2024/2nrs-mtv8/about_data

SELECT *
FROM lacrime2024;

DESCRIBE lacrime2024;

-- DATE OCC: String - Date when crme occured
-- Area Name: String -- geographic area or police division in la where the crime took place
-- Crm Cd Desc: String - Description of crime type
-- Status: String - code representing the status of case
-- Status Desc: String - description of case status
-- LAT - Double: latitude of crime
-- LON - Double: longitude of crime

-- each row represents a single reported crime incident in LA

-- lets start by looking at the top 10 categories of crime

SELECT
	`Crm Cd Desc`,
	COUNT(*) AS total_incidents
FROM lacrime2024
GROUP BY `Crm Cd Desc`
ORDER BY total_incidents DESC
LIMIT 10;

-- what about sf?

SELECT
	IncidentCategory,
	COUNT(DISTINCT IncidentID) AS unique_incidents
FROM sfcrime2024
WHERE IncidentYear = 2024
GROUP BY IncidentCategory
ORDER BY unique_incidents DESC
LIMIT 10;

-- since the columns of both tables are really different i think it would just
-- be better to look at the total count of crime in both cities

-- total count of crime in la
SELECT
	COUNT(*) AS total_incidents
FROM lacrime2024;

-- total count of crime in sf

SELECT 
	COUNT(DISTINCT IncidentID) AS unique_incidents
FROM sfcrime2024;

-- seems like sf has lower crime than la in 2024
-- but this could also be because la has a larger population than
-- sf. in 2024 la had 3.88 million residents and sf had 827,526
-- also sf and la have different reporting practices so comparision might 
-- not be accurate

-- would be nice to make a bar plot showing the difference

CREATE VIEW sflaplot AS
SELECT
	'SF' AS city,
	COUNT(DISTINCT IncidentID) AS total_incidents
FROM sfcrime2024
UNION ALL
SELECT
	'LA' AS city,
	COUNT(*) AS total_incidents
FROM lacrime2024;

-- lets make a heatmap for LA

CREATE VIEW laheatmap AS
SELECT
	`Crm Cd Desc`,
	`AREA NAME`,
	LAT,
	LON
FROM lacrime2024
WHERE LAT IS NOT NULL AND LON IS NOT NULL;

-- most crime looks to be in downtown LA


-- was going to compare sf to nyc too but it would not be accurate because
-- there is a big population difference between the 2 so crime would
-- automatically be higher in nyc.


