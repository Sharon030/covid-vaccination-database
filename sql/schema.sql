

CREATE TABLE Source (
source_name TEXT PRIMARY KEY,
source_website TEXT
);



CREATE TABLE Country (
location TEXT PRIMARY KEY,
iso_code TEXT,
source_name TEXT,
FOREIGN KEY (source_name)
REFERENCES Source(source_name)
);




CREATE TABLE Vaccine (
vaccine_name TEXT PRIMARY KEY
);





CREATE TABLE AgeGroup (
age_group TEXT PRIMARY KEY
);




CREATE TABLE US_State (
location TEXT PRIMARY KEY
);




CREATE TABLE CountryVaccination (
location TEXT,
date TEXT,
total_vaccinations TEXT,
people_vaccinated TEXT,
people_fully_vaccinated TEXT,
total_boosters TEXT,
daily_vaccinations_raw TEXT,
daily_vaccinations TEXT,
total_vaccinations_per_hundred TEXT,
people_vaccinated_per_hundred TEXT,
people_fully_vaccinated_per_hundred TEXT,
total_boosters_per_hundred TEXT,
daily_vaccinations_per_million TEXT,
daily_people_vaccinated TEXT,
daily_people_vaccinated_per_hundred TEXT,

PRIMARY KEY (location, date),

FOREIGN KEY (location)
    REFERENCES Country(location)

);




CREATE TABLE ManufacturerVaccination (
location TEXT,
vaccine_name TEXT,
date TEXT,
total_vaccinations TEXT,
PRIMARY KEY (location, vaccine_name, date),

FOREIGN KEY (location)
    REFERENCES Country(location),

FOREIGN KEY (vaccine_name)
    REFERENCES Vaccine(vaccine_name)

);




CREATE TABLE VaccinationAgeGroup (
location TEXT,
age_group_name TEXT,
date TEXT,
people_vaccinated_per_hundred TEXT,
people_fully_vaccinated_per_hundred TEXT,
people_with_booster_per_hundred TEXT,

PRIMARY KEY (location, age_group_name, date),

FOREIGN KEY (location)
    REFERENCES Country(location),

FOREIGN KEY (age_group_name)
    REFERENCES AgeGroup(age_group)

);




CREATE TABLE StateVaccinations (
location TEXT,
date TEXT,
total_vaccinations TEXT,
total_distributed TEXT,
people_vaccinated TEXT,
people_fully_vaccinated TEXT,
people_vaccinated_per_hundred TEXT,
people_fully_vaccinated_per_hundred TEXT,
total_vaccinations_per_hundred TEXT,
distributed_per_hundred TEXT,
daily_vaccinations_raw TEXT,
daily_vaccinations TEXT,
daily_vaccinations_per_million TEXT,
share_doses_used TEXT,
total_boosters TEXT,
total_boosters_per_hundred TEXT,

PRIMARY KEY (location, date),

FOREIGN KEY (location)
    REFERENCES US_State(location)

);


