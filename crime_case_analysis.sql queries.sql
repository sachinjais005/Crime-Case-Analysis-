
--victim tabel 
create table victim (
victim_id varchar (10) primary key,
victim_name varchar (100),
age numeric,
gender varchar (20),
occupation varchar (100),
city varchar (100),
state varchar(50),
income_level varchar(20)
);

select*from victim;

--crime case table

create table crime_case(
case_id varchar(10),
incident_date date,
reported_date date,
crime_type varchar(50),
crime_category varchar (30),
case_status varchar(30),
severity varchar(20),
victim_id varchar(20),
location_id varchar(20),
officer_id varchar(10)
);

select* from crime_case;

--location table
create table location1(
location_id varchar(10) primary key,
area_name varchar(100),
city varchar(50),
state varchar (50),
location_type varchar(50),
pincode int,
latitude decimal(8,5),
longitude decimal(8,5),
risk_level varchar(20)
);

 select* from location1;

 -- officer1 table
 create table officer(
officer_id varchar(10),
officer_name varchar(50),
rank varchar(50),
station varchar (100),
experience_years decimal(8,5),
department varchar(50),
shift varchar(50)
 );

select * from  officer;

SELECT
    c.case_id,
    c.incident_date,
    c.crime_type,
    c.case_status,
    c.severity,
    v.victim_name,
    v.age,
    v.gender,
    v.occupation
FROM crime_case c
INNER JOIN victim v
    ON c.victim_id = v.victim_id;

-- crime case analysis

CREATE VIEW crime_analysis AS
SELECT
    c.case_id,
    c.incident_date,
    c.reported_date,
    c.crime_type,
    c.crime_category,
    c.case_status,
    c.severity,
    v.victim_id,
    v.victim_name,
    v.age AS victim_age,
    v.gender,
    v.occupation,
    v.city AS victim_city,
    v.state AS victim_state,
    v.income_level,
    l.location_id,
    l.area_name,
    l.city AS crime_city,
    l.state AS crime_state,
    l.location_type,
    l.pincode,
    l.latitude,
    l.longitude,
    l.risk_level,
    o.officer_id,
    o.officer_name,
    o.rank AS officer_rank,
    o.station,
    o.experience_years,
    o.department,
    o.shift
FROM crime_case AS c
LEFT JOIN victim AS v
    ON c.victim_id = v.victim_id
LEFT JOIN location1 AS l
    ON c.location_id = l.location_id
LEFT JOIN officer AS o
    ON c.officer_id = o.officer_id;

	SELECT *
FROM crime_analysis;

SELECT COUNT(*) AS total_rows
FROM crime_analysis;

select* from crime_analysis;
SELECT COUNT(*)
FROM information_schema.columns
WHERE table_name = 'crime_analysis';
-- total victiam
select count(distinct victim_id) as total_victims
from crime_analysis;
--null values
select * crime_analysis
where gender is null;
select * from crime_analysis
where incident_date <= reported_date;
--city null or not
select * from crime_analysis
where crime_city is null or trim (crime_city)='';
-- null value cheak
select * from crime_analysis
where crime_type is null or trim (crime_type)='';

--cheak error values which is not match in age
select* from crime_analysis where victim_age <0
or victim_age >100;
--total cases by crimr type
SELECT
LOWER(TRIM(crime_type)) AS cleaned_crime_type,
COUNT(*) AS total_cases
FROM crime_analysis GROUP BY LOWER(TRIM(crime_type)) ORDER BY total_cases DESC; select distinct crime_type
from crime_analysis;

--update the crime case table
UPDATE crime_case
SET crime_type = INITCAP(TRIM(crime_type));
-- higest severity case
select* from crime_analysis
where severity = 'High';


--every crime type total case
select crime_type, count(*) as total_case
from crime_analysis
group by crime_type
order by total_case desc;
-- count case status
select case_status, count(*) as total_case
from crime_analysis
group by case_status
order by total_case desc;
--filter case value
update crime_case set case_status= COALESCE(
initcap(trim(case_status)),
'Unknow'
);

-- total victim name
select victim_name, count(*) as total_case
from crime_analysis
group by victim_name
order by total_case desc;
--total gender
select gender, count(*) as total_case
from crime_analysis
group by gender
order by total_case desc;
-- filter gender
update victim set gender = case
when lower(trim(gender)) in ('m', 'male') then 'Male'
when lower (trim(gender)) in ('f', 'female') then 'Female'
when gender is null or trim(gender) = '' then 'Unknow'
else initcap(trim(gender))
end;

 -- count total occupation
select occupation, count(*) as total_case
from crime_analysis
group by occupation
order by total_case desc;

 -- count victim city
select victim_city , count(*) as total_case
from crime_analysis
group by victim_city
order by total_case desc;
--filter
update victim set city = COALESCE(
initcap(trim(city)),
'Unknow'
);
--count victim state
select victim_state , count(*) as total_case
from crime_analysis
group by victim_state
order by total_case desc;
--filter
update victim set state = COALESCE(
initcap(trim(state)),
'Unknow'
);
--count area name
select area_name , count(*) as total_case
from crime_analysis
group by area_name
order by total_case desc;
--filter 
update location1 set area_name = COALESCE(
initcap(trim(area_name)),
'Unknow'
);
-- count crime city
select crime_city , count(*) as total_case
from crime_analysis
group by crime_city
order by total_case desc;
--filter 
update location1 set city = COALESCE(
initcap(trim(city)),
'Unknow'
);
--
select officer_rank, count(*) as total_case
from crime_analysis
group by officer_rank
order by total_case desc;
--filter 
update officer set rank = COALESCE(
initcap(trim(rank)),
'Unknow'
);
--count department
select department , count(*) as total_case
from crime_analysis
group by department
order by total_case desc;
--filter 
update officer set department = COALESCE(
initcap(trim(department)),
'Unknow'
);
--count risk level cases
select risk_level , count(*) as total_case
from crime_analysis
group by risk_level
order by total_case desc;
--filter 
update location1 set risk_level = COALESCE(
initcap(trim(risk_level)),
'Unknow'
);
-- top 5 crime
select crime_type, count(*) as total_cases
from crime_analysis group by crime_type order by total_cases desc limit 5;

--crime type aur severity
select crime_type,severity, count(*) as total_cases
from crime_analysis
group by crime_type, severity order by crime_type, total_cases desc;
--crime type case status
select crime_type,case_status, count(*) as total_cases
from crime_analysis
group by crime_type, case_status order by crime_type, total_cases desc;

--crime type city
select crime_type, crime_city, count(*) as total_cases
from crime_analysis group by crime_type, crime_city order by total_cases desc;
--high severity case
select crime_type, count(*) as high_severity_cases
from crime_analysis where severity = 'High'
group by crime_type order by high_severity_cases desc;


--crime type percentage
select crime_type, count(*) as total_cases, round(
count(*) * 100.0/ sum(count(*)) over (), 2
) as percentage from crime_analysis group by crime_type
order by percentage desc;

--crime type vicitm gender
select crime_type, gender,
count(*) as total_cases
from crime_analysis
group by crime_type, gender order by crime_type, total_cases desc;

---Crime type vs shift
select crime_type, shift,
count(*) as total_cases
from crime_analysis
group by crime_type, shift order by crime_type, total_cases desc;
-- replace null value severity to unkonw
update crime_case
set severity = 'Unknown'
where severity is null;
select severity, count(*) from crime_case group by severity;

select* from crime_analysis;
--crime type vs occupation

select crime_type, occupation, 
count(*) as total_cases
from crime_analysis
group by crime_type, occupation order by crime_type, total_cases desc;

--crime type vs occupation vs gender
select crime_type, occupation, gender,
count(*) as total_cases
from crime_analysis
group by crime_type, occupation, gender order by crime_type, total_cases desc;
--crime type vs station
select crime_type, station,
count(*) as total_cases
from crime_analysis
group by crime_type,  station order by crime_type, total_cases desc;

--crime type leading officer name
select crime_type, officer_name,
count(*) as total_cases
from crime_analysis
group by crime_type, officer_name  order by crime_type, total_cases desc;
--crime type leading officer rank
select crime_type, officer_rank,
count(*) as total_cases
from crime_analysis
group by crime_type, officer_rank order by crime_type, total_cases desc;

--crime type location type
select crime_type, location_type,
count(*) as total_cases
from crime_analysis
group by crime_type, location_type order by crime_type, total_cases desc;

select*  from crime_analysis;
-- count crime_category
select  crime_category,
count(*) as total_cases
from crime_analysis group by crime_category order by total_cases desc;

-- age group by category
select crime_category, case
when victim_age <18 then 'Below 18'
when victim_age between 18 and 30 then '18 to 30'
when victim_age between 31 and 45 then '31 to 45'
when victim_age between 46 and 60 then '46 to 60'
else 'Above 60'
end as age_group, count(*) as total_cases from crime_analysis group by crime_category, age_group order by crime_category, total_cases desc;
--crime_category vs gender
select crime_category, gender, count(*) as total_cases
from crime_analysis group by crime_category, gender
order by crime_category, total_cases desc;

-- category wise percentage
select crime_category, count(*) as total_cases, round( count(*) * 100.0/ sum(count(*)) over (), 2)
as percentage
from crime_analysis
group by crime_category
order by percentage desc;

--case  status count  
select case_status, count(*) as total_cases
from crime_analysis
group by case_status order by total_cases desc;
-- open, cases count
select * from crime_analysis where case_status='open';

select * from crime_analysis 
where case_status='Closed';

select * from crime_analysis where case_status='Transferred';

select * from crime_analysis where case_status='o';

--case status percentage
select case_status, count(*) as total_cases, round(
count(*) * 100.0 / sum ( count(*)) over (), 2)  as percentages
from crime_analysis group by case_status order by total_cases desc;

select* from crime_analysis;
--case ststus by gender
select case_status, gender, count(*) as total_cases
from crime_analysis group by case_status, gender
order by case_status, total_cases desc;

-- case oficer name wise status
select officer_name, case_status, count( case_id) as total_cases
from crime_analysis
group by officer_name, case_status
order by officer_name, total_cases desc;
--case status wise state
select case_status, crime_state, count(*) as total_cases
from crime_analysis group by case_status, crime_state
order by case_status, total_cases desc;
-- crime city wise status
select crime_city, case_status, count(*) as total_cases
from crime_analysis group by crime_city, case_status
order by crime_city, total_cases desc;


select* from crime_analysis;
--area all type location case status
select crime_city, area_name, crime_state, location_type, case_status, count(*) as total_cases
from crime_analysis group by crime_city, case_status, area_name, crime_state, location_type
order by crime_city, total_cases desc;
--station wise case ststus
select station, case_status, count(*) as total_cases
from crime_analysis group by station, case_status
order by station, total_cases desc;
-- station and officer_name wise case status
select station, case_status, officer_name, count(*) as total_cases
from crime_analysis group by station, case_status, officer_name
order by station, total_cases desc;
--victim gender
select gender, count(*) as total_cases
from crime_analysis group by gender
order by gender, total_cases desc;
--
select  crime_category,
count(*) as total_cases
from crime_analysis group by crime_category order by total_cases desc;


select* from crime_analysis 
order by  case_id asc;

--age count total case
select victim_age, count(*) as total_cases
from crime_analysis group by victim_age order by victim_age;
--group waise age case count
select 
case 
when victim_age < 18 then 'Below 18'
when victim_age between 18 and 30 then '18-30'
when victim_age between 31 and  45 then '31-45'
when victim_age between 46 and 60 then '46-60'
else 'Above 60'
end as age_group, count(*) as total_cases from crime_analysis group by age_group order by total_cases desc;

--null values in age
select count(*) as null_age
from crime_analysis where victim_age is null;

--cheak invalid age
select * from crime_analysis
where victim_age < 0 or victim_age > 100;
-- average age
select round(avg(victim_age),2) as average_age
from crime_analysis;
select* from crime_analysis;

--gender ke according average age
select gender, round (avg(victim_age),2) as average_age
from crime_analysis
group by gender;

--crimetype wise average age
select crime_type, round(avg(victim_age),2) as average_age
from crime_analysis
group by crime_type
order by average_age desc;

--
select crime_type,
count(*) as total_cases
from crime_analysis
where victim_age < 18
group by crime_type
order by total_cases desc;
--
select crime_type,
count(*) as total_cases
from crime_analysis
where victim_age >= 60
group by crime_type
order by total_cases desc;

--
select 
gender, crime_type,
count(*) as total_cases
from crime_analysis
group by gender, crime_type
order by total_cases desc;
-- gender wise crime type
select gender, crime_type, count(*) as total_cases
from crime_analysis group by gender, crime_type
order by total_cases desc;
--gender wise crime category
select gender, crime_category, count(*) as total_cases
from crime_analysis
group by gender, crime_category
order by total_cases desc;
-- gender wise case status
select gender, case_status,
count(*) as total_cases from crime_analysis
group by gender, case_status
order by total_cases desc;
-- every gender percentages
select gender, count(*) as total_cases, round(count(*)*100.0/ sum(count(*)) over (),2) as percentage
from crime_analysis
group by gender 
order by total_cases desc;

--occupation waise percentages by gender

select gender,occupation, count(*) as total_cases, round(count(*)*100.0/ sum(count(*)) over (),2) as percentage
from crime_analysis
group by gender , occupati
order by total_cases desc;

--every gender ka sabse common type
with gender_crime as (
select gender, crime_type, count(*) as total_cases, rank() over( partition by gender order by count(*) desc) as rnk
from crime_analysis group by gender, crime_type )
select gender, crime_type, total_cases
from gender_crime
where rnk =1;
--gender wise closed case percentage
select gender, count(*) as total_cases, 
count(*) filter (where case_status='Closed') as closed_cases,
round ( count(*) filter (where case_status='Closed')*100.0/count(*),2)
as closed_percentage
from crime_analysis
group by gender
order by closed_percentage desc;

--gender wise location risk analysis
select gender, risk_level,
count(*) as total_cases
from crime_analysis 
group by gender, risk_level
order by gender, total_cases desc;
-- Occupation wise total cases
select occupation, count(*) as total_cases
from crime_analysis
group by occupation
order by total_cases desc;

update victim set occupation = COALESCE(
initcap(trim(occupation)),
'Unknow'
);
-- top 5 occupation with most cases
select occupation, count(*) as total_cases
from crime_analysis
group by occupation order by total_cases
desc limit 5;
--occupation wise crime type
select occupation, crime_type,
count(*) as total_cases
from crime_analysis
group by occupation, crime_type
order by total_cases desc;

--occupation wise average age
select occupation,
round(avg(victim_age),2) as average_age,
count(*) as total_cases
from crime_analysis
group by occupation
order by average_age desc;

--
select occupation, severity,
round(avg(victim_age),2) as average_age,
count(*) as total_cases
from crime_analysis
group by occupation, severity
order by average_age desc;

-- occupation wise crime_type 
with occupation_crime as (
select occupation, crime_type, count(*) as total_cases,
rank() over( partition by occupation order by count (*) desc)
as rank_no
from crime_analysis
group  by occupation, crime_type
)
select occupation, crime_type, total_cases
from occupation_crime
where rank_no = 1
order by total_cases desc;
--top cities with most victim
select victim_city, count(*) as total_cases
from crime_analysis
group by victim_city
order by total_cases desc limit 10;

--victim city wise case status
select victim_city, case_status,
count(*) as total_cases
from crime_analysis
group by victim_city, case_status
order by total_cases desc;
--
select victim_city, gender, count(*) as total_cases
from crime_analysis
group  by victim_city, gender order by total_cases desc;
--every city most cooman crime
with city_crime as (select victim_city, crime_type,  count(*) as total_cases, rank() over(
partition by victim_city
order by count(*) desc
 ) as rank_no
 from crime_analysis
 group by victim_city, crime_type)
 select victim_city, crime_type, total_cases
 from city_crime where rank_no = 1
 order by total_cases desc;

--every type location which is very common crime
WITH location_crime AS (
    SELECT
        location_type,
        crime_type,
        COUNT(*) AS total_cases,
        RANK() OVER (
            PARTITION BY location_type
            ORDER BY COUNT(*) DESC
        ) AS rank_no
    FROM crime_analysis
    GROUP BY location_type, crime_type
)
SELECT
    location_type,
    crime_type,
    total_cases
FROM location_crime
WHERE rank_no = 1
ORDER BY total_cases DESC;


--case status by locatiob type count
SELECT
    location_type,
    case_status,
    COUNT(*) AS total_cases
FROM crime_analysis
GROUP BY location_type, case_status
ORDER BY total_cases DESC;
--crime type by locatiob type count
SELECT
    location_type,
    crime_type,
    COUNT(*) AS total_cases
FROM crime_analysis
GROUP BY location_type, crime_type
ORDER BY total_cases DESC;
--crime state total case
SELECT crime_state,COUNT(*) AS total_cases
FROM crime_analysis GROUP BY crime_state ORDER BY total_cases DESC;
--crime state wise crime type count
SELECT crime_state,crime_type,
COUNT(*) AS total_cases FROM crime_analysis GROUP BY crime_state, crime_type
ORDER BY total_cases DESC;

--sate wise status count
SELECT crime_state,case_status,COUNT(*) AS total_cases
FROM crime_analysis GROUP BY crime_state, case_status
ORDER BY total_cases DESC;

--which area are high rishky
select l.area_name, l.city,l.risk_level, count(c.case_id) as total_cases
from crime_case c join location1 l on c.location_id=l.location_id
group by l.area_name, l.city, l.risk_level
order by total_cases desc;

--crime case pattern analyze
select crime_type, crime_category, severity, risk_level, location_type,
count(*) as total_cases from crime_analysis group by crime_type,
crime_category, severity, risk_level, location_type
order by  total_cases desc;

--officer workload analysis
select officer_name, department, experience_years,
count(*) as total_cases, count(*) filter ( where case_status='Pending') as pending_cases
from crime_analysis group by officer_name, department, experiece_years
order by total_cases desc;

--monthly crime trend
select date_trunc('month', incident_date) as month, count(*) as total_cases,
count(*) filter (where case_status='Pending') as pending_cases
from crime_analysis
group by month order by month;

