-- Query D.1

SELECT
mv.location AS Country,

SUBSTR(mv.date,7,4) AS "Year (OY)",
SUBSTR(mv.date,4,2) AS "Month (OM)",
SUBSTR(mv.date,1,2) AS "Day (OD)",

mv.vaccine_name AS "Vaccine Type",

mv.total_vaccinations AS "Daily Vaccinations"

FROM ManufacturerVaccination mv

WHERE SUBSTR(mv.date,7,4) <= '2021'

ORDER BY
mv.location,
mv.date,
mv.vaccine_name;








-- Query D.2

SELECT DISTINCT

SUBSTR(cv.date,7,4) AS "Year(OY)",

((SUBSTR(cv.date,4,2)-1)*4+
((SUBSTR(cv.date,1,2)-1)/7)+1)
AS "Week(OW)",

c.source_name AS "Source Name (URL)",


(
SELECT SUM(people_fully_vaccinated)
FROM CountryVaccination
WHERE location='China'
AND date=cv.date
) AS China,


(
SELECT SUM(people_fully_vaccinated)
FROM CountryVaccination
WHERE location='Chile'
AND date=cv.date
) AS Chile,


(
SELECT SUM(people_fully_vaccinated)
FROM CountryVaccination
WHERE location='United States'
AND date=cv.date
) AS US,


(
SELECT SUM(people_fully_vaccinated)
FROM CountryVaccination
WHERE location='New Zealand'
AND date=cv.date
) AS "New Zealand",


(
SELECT SUM(people_fully_vaccinated)
FROM CountryVaccination
WHERE location='Sweden'
AND date=cv.date
) AS Sweden,


(
SELECT SUM(people_fully_vaccinated)
FROM CountryVaccination
WHERE location='Sri Lanka'
AND date=cv.date
) AS "Sri Lanka"

FROM CountryVaccination cv
JOIN Country c
ON cv.location=c.location

WHERE
SUBSTR(cv.date,7,4)
IN ('2021','2022')

ORDER BY
"Year(OY)",
"Week(OW)";
