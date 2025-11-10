create table addiction(
Student_ID	int,
Age int,
Gender	varchar(100),
Academic_Level	varchar(200),
Country varchar(200),
Avg_Daily_Usage_Hours numeric(10,5),  	
Most_Used_Platform	varchar(200),
Affects_Academic_Performance	varchar(100),
Sleep_Hours_Per_Night	numeric(10,2),
Mental_Health_Score	int,
Relationship_Status	varchar(100),
Conflicts_Over_Social_Media	int,
Addicted_Score int
);

select * from addiction;

-- 📊 Basic Questions
----------------------

-- What is the average age of all students?

select round(avg(Age),2) as AVG_Age_OF_Students from addiction;

-- How many students are there in total?

select count(Student_ID) as Total_Students from addiction;

-- What is the gender distribution of students?

select Gender, count(Student_ID) as Total_Students from addiction
group by Gender;

-- Which academic level has the highest number of students?

select Academic_Level, count(Student_ID) as Total_Students from addiction
group by Academic_Level
order by count(Student_ID) desc;

-- What are the unique countries represented in the dataset?

select distinct(Country) as unique_Country from addiction;


-- 📱 Social Media Usage Analysis
----------------------------------

-- What is the average daily usage (in hours) across all students?

select round(avg(Avg_Daily_Usage_Hours),2) as AVG_Daily_Usage_Hours_OF_All_Students from addiction;

-- Which platform is used most frequently overall?

select Most_Used_Platform, count(Most_Used_Platform) as Most_Used_Platform from addiction
group by Most_Used_Platform
order by count(Most_Used_Platform) desc;

-- What is the average daily usage by gender?

select Gender, round(avg(Avg_Daily_Usage_Hours),2) as Avg_Daily_Usage_Hours_By_Gender from addiction
group by Gender
order by round(avg(Avg_Daily_Usage_Hours),2) desc;

-- Which are the top 5 countries with the highest average daily usage?

select Country, round(avg(Avg_Daily_Usage_Hours),2) as Avg_Daily_Usage_Hours_By_Gender from addiction
group by Country
order by round(avg(Avg_Daily_Usage_Hours),2) desc;

-- How does average daily usage differ between students who say social media affects academic performance and those who say it doesn’t?

select Affects_Academic_Performance, round(avg(Avg_Daily_Usage_Hours),2) as Avg_Daily_Usage_Hours_By_Gender from addiction
group by Affects_Academic_Performance
order by round(avg(Avg_Daily_Usage_Hours),2) desc;


-- 😴 Health & Lifestyle Insights
----------------------------------

-- What is the average sleep duration per night by academic level?

select Academic_Level, round(avg(Sleep_Hours_Per_Night),2) as AVG_Sleep_Hours_By_Academic_Level from addiction
group by Academic_Level
order by round(avg(Sleep_Hours_Per_Night),2) desc;

-- What is the correlation between sleep hours and mental health score?

select corr(Sleep_Hours_Per_Night, Mental_Health_Score) as Corr_Sleep_Hours_VS_Mental_Health_Score
from addiction;

-- Which students sleep less than 5 hours per night on average?

select Student_ID, Sleep_Hours_Per_Night from addiction
where Sleep_Hours_Per_Night<5
order by Sleep_Hours_Per_Night desc;

-- What is the average mental health score by social media addiction level?

select Addicted_Score, round(avg(Mental_Health_Score),2) as AVG_Mental_Health_Score_by_Addicted_Score from addiction
group by Addicted_Score
order by round(avg(Mental_Health_Score),2) desc;

-- How does relationship status affect mental health?

select Relationship_Status, round(avg(Mental_Health_Score),2) as Relationship_Status_Affect_Mental_Health from addiction
group by Relationship_Status
order by round(avg(Mental_Health_Score),2) desc;



-- ⚖️ Academic & Social Impact
-------------------------------

-- What is the relationship between academic performance and addiction score?

select Affects_Academic_Performance, round(avg(Addicted_Score),2) as Relationship_Academic_Perfo_VS_Addiction_Score from addiction
group by Affects_Academic_Performance
order by round(avg(Addicted_Score),2) desc;

-- Which platform’s users report the most conflicts over social media?

select Most_Used_Platform, round(avg(Conflicts_Over_Social_Media),2) as Platform_With_Most_Conflicts from addiction
group by Most_Used_Platform
order by round(avg(Conflicts_Over_Social_Media),2) desc;

-- What is the average mental health score for each country?

select Country, round(avg(Mental_Health_Score),2) as AVG_Mental_Health_By_Country from addiction
group by Country
order by round(avg(Mental_Health_Score)) desc;

-- Is there a relationship between average daily usage and number of conflicts over social media?

select corr(Conflicts_Over_Social_Media, Avg_Daily_Usage_Hours) as Relation_Between_AVG_Daily_Usage_VS_Conflicts from addiction;

-- Which students have both high addiction scores and low mental health scores?

select Student_ID, Addicted_Score, Mental_Health_Score from addiction
where Addicted_Score>5 and Mental_Health_Score<5
order by Addicted_Score desc;
