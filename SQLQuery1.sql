select * from [Teen_Mental_Health_Dataset];

----Average screen time before sleep
select gender, avg(screen_time_before_sleep) as AvgSleepTime from [Teen_Mental_Health_Dataset] group by gender;

----Average sleep Hours
select gender,platform_usage, avg(sleep_hours) as AvgSleepHours 
from [Teen_Mental_Health_Dataset] 
group by gender, platform_usage
order by platform_usage;

----strees and anxiety level
select gender, social_interaction_level, avg(CAST(stress_level AS FLOAT)) as AvgStressLevel,
avg(CAST(anxiety_level AS FLOAT)) as AvgAnxietyLevel
from [Teen_Mental_Health_Dataset]
where social_interaction_level in ('high', 'low')
group by gender, social_interaction_level;

-----Level of Female
select social_interaction_level,platform_usage, avg(CAST(stress_level AS FLOAT)) as AvgStressLevel,
avg(CAST(anxiety_level AS FLOAT)) as AvgAnxietyLevel
from [Teen_Mental_Health_Dataset]
where social_interaction_level in ('high', 'low') and gender = 'Female'
group by gender, social_interaction_level, platform_usage
order by platform_usage;

-----Level of Male
select social_interaction_level,platform_usage, avg(CAST(stress_level AS FLOAT)) as AvgStressLevel,
avg(CAST(anxiety_level AS FLOAT)) as AvgAnxietyLevel
from [Teen_Mental_Health_Dataset]
where social_interaction_level in ('high', 'low') and gender = 'Male'
group by gender, social_interaction_level, platform_usage
order by platform_usage;