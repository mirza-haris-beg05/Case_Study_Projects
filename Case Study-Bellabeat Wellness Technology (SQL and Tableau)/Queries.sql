Table: Daily_Activity

Table: Daily_Calories

Table: Daily_Intensities

Table: Daily_Steps

Table: Hourly_Calories

Table: Hourly_Intensities

Table: Hourly_Steps

Table: Sleep_Day

Table: Weight_Log_Info






Table: Daily_Activity
select count(*)
from (
select id, activitydate,totalsteps, totaldistance, TrackerDistance,LoggedActivitiesDistance,
VeryActiveDistance,ModeratelyActiveDistance,LightActiveDistance,SedentaryActiveDistance,
VeryActiveMinutes,FairlyActiveMinutes,LightlyActiveMinutes,SedentaryMinutes,Calories, count(*)
  from mirza.daily_activity
group by id, activitydate,totalsteps, totaldistance, TrackerDistance,LoggedActivitiesDistance,
VeryActiveDistance,ModeratelyActiveDistance,LightActiveDistance,SedentaryActiveDistance,
VeryActiveMinutes,FairlyActiveMinutes,LightlyActiveMinutes,SedentaryMinutes,Calories
having count(*)>1) a


Table: Daily_Calories
select count(*)
from (
select id, ActivityDay,Calories, count(*)
  from mirza.daily_calories
group by id, ActivityDay,Calories
having count(*)>1) a


Table: Daily_Intensities
select count(*)
from (
select id, ActivityDay,SedentaryMinutes,LightlyActiveMinutes,FairlyActiveMinutes,VeryActiveMinutes,
SedentaryActiveDistance,LightActiveDistance,ModeratelyActiveDistance,VeryActiveDistance, count(*)
  from mirza.daily_intensities
group by id, ActivityDay,SedentaryMinutes,LightlyActiveMinutes,FairlyActiveMinutes,VeryActiveMinutes,
SedentaryActiveDistance,LightActiveDistance,ModeratelyActiveDistance,VeryActiveDistance
having count(*)>1) a


Table: Daily_Steps
select count(*)
from (
select id, activityday,StepTotal, count(*) counts
  from mirza.daily_steps
group by id, activityday,StepTotal
having count(*)>1) a


Table: Hourly_Calories
select count(*)
from (
select id, ActivityHour,Calories, count(*) counts
  from mirza.hourly_calories
group by id, ActivityHour,Calories
having count(*)>1) a


Table: Hourly_Intensities
select count(*)
from (
select id, ActivityHour,TotalIntensity,AverageIntensity, count(*) counts
  from mirza.hourly_intensities
group by id, ActivityHour,TotalIntensity,AverageIntensity
having count(*)>1) a


Table: Hourly_Steps
select count(*)
from (
select id, ActivityHour,StepTotal, count(*) counts
  from mirza.hourly_steps
group by id, ActivityHour,StepTotal
having count(*)>1) a


Table: Sleep_Day
select count(*)
from (
select id, SleepDay,TotalSleepRecords,TotalMinutesAsleep,TotalTimeInBed, count(*) counts
  from mirza.sleep_day
group by id, SleepDay,TotalSleepRecords,TotalMinutesAsleep,TotalTimeInBed
having count(*)>1) a


Table: Weight_Log_Info
select count(*)
from (
select id, Date,WeightKg,Fat,BMI,IsManualReport,LogId, count(*) counts
  from mirza.weight_log_info
group by id, Date,WeightKg,Fat,BMI,IsManualReport,LogId
having count(*)>1) a




SELECT DISTINCT MDA.ID DAILY_ACTIVITY,MDC.ID DAILY_CALORIES, MDI.ID DAILY_INTENSITIES,MDS.ID DAILY_STEPS,
       MHC.ID HOURLY_CALORIES, MHI.ID HOURLY_INTENSITIES, MHS.ID HOURLY_STEPS, MSD.ID SLEEP_DAY_NEW,
       MWL.ID WEIGHT_LOG_INFO
	   
	   
	   
select distinct mda.id daily_activity,mdc.id daily_calories, mdi.id daily_intensities,mds.id daily_steps,
       mhc.id hourly_calories, mhi.id hourly_intensities, mhs.id hourly_steps, msd.id sleep_day_new,
       mwl.id weight_log_info
  from mirza.daily_activity mda
	   LEFT JOIN (select distinct id from mirza.sleep_day_new) msd ON  mda.id = msd.id 
       LEFT JOIN (select distinct id from mirza.weight_log_info) mwl ON mda.id = mwl.id,
	   (select distinct id from mirza.daily_calories) mdc,(select distinct id from mirza.daily_intensities) mdi,
       (select distinct id from mirza.daily_steps) mds,(select distinct id from mirza.hourly_calories) mhc,
       (select distinct id from mirza.hourly_intensities) mhi,(select distinct id from mirza.hourly_steps) mhs
 where mda.id = mdc.id and mda.id = mdi.id
   and mda.id = mds.id and mda.id = mhc.id
   and mda.id = mhi.id and mda.id = mhs.id
order by mda.id, mdc.id,mdi.id,mds.id,mhc.id,mhi.id, mhs.id, msd.id, mwl.id	   






Select A.*, B.totalsleeprecords, B.totalminutesasleep, B.totaltimeinbed 
  From
      (Select Id, activitydate Date, dayname(ActivityDate) Day_Week, TotalSteps, veryactivedistance, 
			  moderatelyactivedistance, lightactivedistance, veryactiveminutes, fairlyactiveminutes, 
              LightlyActiveMinutes, sedentaryminutes, calories,
		      Case WHEN TotalSteps< 5000 THEN '1-Sedentary'
					WHEN TotalSteps BETWEEN 5000 AND 9999 THEN '2-LightActive'
					WHEN TotalSteps BETWEEN 10000 AND 12500 THEN '3-Moderate Active' ELSE'4-VeryActive'
			  END AS activitylevel 
		From mirza.daily_activity) A
	   Left Join
	   (Select id, SleepDate Date, totalsleeprecords, totalminutesasleep, totaltimeinbed From mirza.sleep_day_new) B
ON
A.id = B.id 
AND A.Date = B.Date;






SELECT A.ID,A.DATE,A.DAY_WEEK,C.TIME,A.DAILY_CALORIES,C.HOURLY_CALORIES,A.TOTALSTEPS, C.HOURLY_TOT_STEP,A.VERYACTIVEDISTANCE,
       A.MODERATELYACTIVEDISTANCE,A.LIGHTACTIVEDISTANCE,A.VERYACTIVEMINUTES,A.FAIRLYACTIVEMINUTES,A.LIGHTLYACTIVEMINUTES,
       A.SEDENTARYMINUTES,B.TOTALSLEEPRECORDS, B.TOTALMINUTESASLEEP,B.TOTALTIMEINBED,C.HOURLY_TOT_INTESITY,C.HOURLY_AVG_INTENSITY
  FROM
      (SELECT ID, ACTIVITYDATE DATE, DAYNAME(ACTIVITYDATE) DAY_WEEK, TOTALSTEPS, VERYACTIVEDISTANCE,MODERATELYACTIVEDISTANCE, 
              LIGHTACTIVEDISTANCE, VERYACTIVEMINUTES, FAIRLYACTIVEMINUTES,LIGHTLYACTIVEMINUTES, SEDENTARYMINUTES, 
              CALORIES DAILY_CALORIES, CASE WHEN TOTALSTEPS< 5000 THEN '1-SEDENTARY'
											WHEN TOTALSTEPS BETWEEN 5000 AND 9999 THEN '2-LIGHTACTIVE'
											WHEN TOTALSTEPS BETWEEN 10000 AND 12500 THEN '3-MODERATE ACTIVE' ELSE'4-VERYACTIVE'
											 END AS ACTIVITYLEVEL 
		 FROM MIRZA.DAILY_ACTIVITY) A
	  LEFT JOIN (SELECT ID, SLEEPDATE DATE, TOTALSLEEPRECORDS, TOTALMINUTESASLEEP, TOTALTIMEINBED 
                   FROM MIRZA.SLEEP_DAY_NEW) B ON A.ID = B.ID AND A.DATE = B.DATE,
      (SELECT MHC.ID, MHC.CALORIES HOURLY_CALORIES, MHC.ACTIVITYDATE DATE, MHC.ACTIVITYTIME TIME, 
              MHI.TOTALINTENSITY HOURLY_TOT_INTESITY, MHI.AVERAGEINTENSITY HOURLY_AVG_INTENSITY,
              MHS.STEPTOTAL HOURLY_TOT_STEP
         FROM MIRZA.HOURLY_CALORIES MHC,
              MIRZA.HOURLY_INTENSITIES MHI,
              MIRZA.HOURLY_STEPS MHS
        WHERE MHC.ID = MHI.ID
          AND MHC.ACTIVITYDATE = MHI.ACTIVITYDATE
		  AND MHC.ACTIVITYTIME = MHI.ACTIVITYTIME
          AND MHC.ID = MHS.ID
		  AND MHC.ACTIVITYDATE = MHS.ACTIVITYDATE
		  AND MHC.ACTIVITYTIME = MHS.ACTIVITYTIME)  C
  WHERE A.ID = C.ID
    AND A.DATE = C.DATE
  ORDER BY A.ID,A.DATE,C.TIME
  
  
  
  
  
Daily-level (must-have)

active_minutes_total = VeryActiveMinutes + FairlyActiveMinutes + LightlyActiveMinutes
— overall activity minutes.

activity_minutes_share = active_minutes_total / (active_minutes_total + SedentaryMinutes)
— proportion active vs sedentary.

steps_per_active_min = CASE WHEN active_minutes_total>0 THEN TotalSteps/active_minutes_total ELSE NULL END
— activity intensity.

calories_per_step = CASE WHEN TotalSteps>0 THEN Calories/TotalSteps ELSE NULL END
— efficiency/effort.

sleep_efficiency = CASE WHEN TotalTimeInBed>0 THEN TotalMinutesAsleep/TotalTimeInBed ELSE NULL END
— sleep quality proxy.

activity_level_bucket — you already have but standardize labels and ranges.

is_weekend = CASE WHEN DAYOFWEEK(date) IN (1,7) THEN 1 ELSE 0 END (MySQL: 1=Sunday)
— weekday/weekend comparisons.



Hourly-level (must-have)
8. hour_of_day = HOUR(ActivityTime)
— to compute hourly peaks.
9. is_work_hour = CASE WHEN hour_of_day BETWEEN 7 AND 18 THEN 'workday' ELSE 'offhours' END
— compare day vs evening patterns.



Rolling / trend (nice-to-have)
10. steps_7day_avg, calories_7day_avg, sleep_7day_avg — using window functions for user trend analysis.



User-level (for segmentation)
11. user_daily_active_streak — count consecutive days above a threshold (e.g., >5k steps). Useful for retention/engagement.











SELECT A.ID,A.DATE,A.DAY_WEEK,C.TIME,A.DAILY_CALORIES,C.HOURLY_CALORIES,A.TOTALSTEPS, C.HOURLY_TOT_STEP,
       A.VERYACTIVEDISTANCE,A.MODERATELYACTIVEDISTANCE,A.LIGHTACTIVEDISTANCE,A.VERYACTIVEMINUTES,
       A.FAIRLYACTIVEMINUTES,A.LIGHTLYACTIVEMINUTES,A.SEDENTARYMINUTES,A.ACTIVITYLEVEL,
       A.ACTIVITY_MINUTES_SHARE,A.STEPS_PER_ACTIVE_MIN,A.CALORIES_PER_STEP,A.IS_WEEKEND,B.SLEEP_EFFICIENCY,
       B.TOTALSLEEPRECORDS, B.TOTALMINUTESASLEEP,B.TOTALTIMEINBED,C.HOURLY_TOT_INTESITY,
       C.HOURLY_AVG_INTENSITY
  FROM
      (SELECT ID, ACTIVITYDATE DATE, DAYNAME(ACTIVITYDATE) DAY_WEEK, TOTALSTEPS, VERYACTIVEDISTANCE,MODERATELYACTIVEDISTANCE, 
              LIGHTACTIVEDISTANCE, VERYACTIVEMINUTES, FAIRLYACTIVEMINUTES,LIGHTLYACTIVEMINUTES, SEDENTARYMINUTES, 
              CALORIES DAILY_CALORIES, CASE WHEN TOTALSTEPS< 5000 THEN '1-SEDENTARY'
											WHEN TOTALSTEPS BETWEEN 5000 AND 9999 THEN '2-LIGHTACTIVE'
											WHEN TOTALSTEPS BETWEEN 10000 AND 12500 THEN '3-MODERATE ACTIVE' ELSE'4-VERYACTIVE'
											 END AS ACTIVITYLEVEL,
			  CASE WHEN (VERYACTIVEMINUTES + FAIRLYACTIVEMINUTES + LIGHTLYACTIVEMINUTES + SEDENTARYMINUTES) > 0
			       THEN (VERYACTIVEMINUTES + FAIRLYACTIVEMINUTES + LIGHTLYACTIVEMINUTES) /
                         (VERYACTIVEMINUTES + FAIRLYACTIVEMINUTES + LIGHTLYACTIVEMINUTES + SEDENTARYMINUTES)
                   ELSE NULL 
			   END AS ACTIVITY_MINUTES_SHARE,
			  CASE WHEN (VERYACTIVEMINUTES + FAIRLYACTIVEMINUTES + LIGHTLYACTIVEMINUTES) > 0
                   THEN TOTALSTEPS / (VERYACTIVEMINUTES + FAIRLYACTIVEMINUTES + LIGHTLYACTIVEMINUTES)
				   ELSE NULL 
			   END AS STEPS_PER_ACTIVE_MIN,
			  CASE WHEN TOTALSTEPS > 0 THEN CALORIES / TOTALSTEPS 
                   ELSE NULL 
			   END AS CALORIES_PER_STEP,
              CASE WHEN DAYOFWEEK(ACTIVITYDATE) IN (1,7) THEN 1 
                   ELSE 0 
			   END AS IS_WEEKEND
		 FROM MIRZA.DAILY_ACTIVITY) A
	  LEFT JOIN (SELECT ID, SLEEPDATE DATE, TOTALSLEEPRECORDS, TOTALMINUTESASLEEP, TOTALTIMEINBED,
						CASE WHEN TOTALTIMEINBED > 0 THEN TOTALMINUTESASLEEP / TOTALTIMEINBED 
							 ELSE NULL 
						 END AS SLEEP_EFFICIENCY
                   FROM MIRZA.SLEEP_DAY_NEW) B ON A.ID = B.ID AND A.DATE = B.DATE,
      (SELECT MHC.ID, MHC.CALORIES HOURLY_CALORIES, MHC.ACTIVITYDATE DATE, MHC.ACTIVITYTIME TIME, 
              MHI.TOTALINTENSITY HOURLY_TOT_INTESITY, MHI.AVERAGEINTENSITY HOURLY_AVG_INTENSITY,
              MHS.STEPTOTAL HOURLY_TOT_STEP
         FROM MIRZA.HOURLY_CALORIES MHC,
              MIRZA.HOURLY_INTENSITIES MHI,
              MIRZA.HOURLY_STEPS MHS
        WHERE MHC.ID = MHI.ID
          AND MHC.ACTIVITYDATE = MHI.ACTIVITYDATE
		  AND MHC.ACTIVITYTIME = MHI.ACTIVITYTIME
          AND MHC.ID = MHS.ID
		  AND MHC.ACTIVITYDATE = MHS.ACTIVITYDATE
		  AND MHC.ACTIVITYTIME = MHS.ACTIVITYTIME)  C
  WHERE A.ID = C.ID
    AND A.DATE = C.DATE
  ORDER BY A.ID,A.DATE,C.TIME
  
  



SELECT A.ID,A.DATE,A.DAY_WEEK,A.DAILY_CALORIES,A.TOTALSTEPS,
       A.VERYACTIVEDISTANCE,A.MODERATELYACTIVEDISTANCE,A.LIGHTACTIVEDISTANCE,A.VERYACTIVEMINUTES,
       A.FAIRLYACTIVEMINUTES,A.LIGHTLYACTIVEMINUTES,A.SEDENTARYMINUTES,A.ACTIVITYLEVEL,
       A.ACTIVITY_MINUTES_SHARE,A.STEPS_PER_ACTIVE_MIN,A.CALORIES_PER_STEP,A.IS_WEEKEND,B.SLEEP_EFFICIENCY,
       B.TOTALSLEEPRECORDS, B.TOTALMINUTESASLEEP,B.TOTALTIMEINBED
  FROM
      (SELECT ID, ACTIVITYDATE DATE, DAYNAME(ACTIVITYDATE) DAY_WEEK, TOTALSTEPS, VERYACTIVEDISTANCE,MODERATELYACTIVEDISTANCE, 
              LIGHTACTIVEDISTANCE, VERYACTIVEMINUTES, FAIRLYACTIVEMINUTES,LIGHTLYACTIVEMINUTES, SEDENTARYMINUTES, 
              CALORIES DAILY_CALORIES, CASE WHEN TOTALSTEPS< 5000 THEN '1-SEDENTARY'
											WHEN TOTALSTEPS BETWEEN 5000 AND 9999 THEN '2-LIGHTACTIVE'
											WHEN TOTALSTEPS BETWEEN 10000 AND 12500 THEN '3-MODERATE ACTIVE' ELSE'4-VERYACTIVE'
											 END AS ACTIVITYLEVEL,
			  CASE WHEN (VERYACTIVEMINUTES + FAIRLYACTIVEMINUTES + LIGHTLYACTIVEMINUTES + SEDENTARYMINUTES) > 0
			       THEN (VERYACTIVEMINUTES + FAIRLYACTIVEMINUTES + LIGHTLYACTIVEMINUTES) /
                         (VERYACTIVEMINUTES + FAIRLYACTIVEMINUTES + LIGHTLYACTIVEMINUTES + SEDENTARYMINUTES)
                   ELSE NULL 
			   END AS ACTIVITY_MINUTES_SHARE,
			  CASE WHEN (VERYACTIVEMINUTES + FAIRLYACTIVEMINUTES + LIGHTLYACTIVEMINUTES) > 0
                   THEN TOTALSTEPS / (VERYACTIVEMINUTES + FAIRLYACTIVEMINUTES + LIGHTLYACTIVEMINUTES)
				   ELSE NULL 
			   END AS STEPS_PER_ACTIVE_MIN,
			  CASE WHEN TOTALSTEPS > 0 THEN CALORIES / TOTALSTEPS 
                   ELSE NULL 
			   END AS CALORIES_PER_STEP,
              CASE WHEN DAYOFWEEK(ACTIVITYDATE) IN (1,7) THEN 1 
                   ELSE 0 
			   END AS IS_WEEKEND
		 FROM MIRZA.DAILY_ACTIVITY) A
	  LEFT JOIN (SELECT ID, SLEEPDATE DATE, TOTALSLEEPRECORDS, TOTALMINUTESASLEEP, TOTALTIMEINBED,
						CASE WHEN TOTALTIMEINBED > 0 THEN TOTALMINUTESASLEEP / TOTALTIMEINBED 
							 ELSE NULL 
						 END AS SLEEP_EFFICIENCY
                   FROM MIRZA.SLEEP_DAY_NEW) B ON A.ID = B.ID AND A.DATE = B.DATE
  ORDER BY A.ID,A.DATE



SELECT MHC.ID, MHC.CALORIES HOURLY_CALORIES, MHC.ACTIVITYDATE DATE, MHC.ACTIVITYTIME TIME, 
              MHI.TOTALINTENSITY HOURLY_TOT_INTESITY, MHI.AVERAGEINTENSITY HOURLY_AVG_INTENSITY,
              MHS.STEPTOTAL HOURLY_TOT_STEP
         FROM MIRZA.HOURLY_CALORIES MHC,
              MIRZA.HOURLY_INTENSITIES MHI,
              MIRZA.HOURLY_STEPS MHS
        WHERE MHC.ID = MHI.ID
          AND MHC.ACTIVITYDATE = MHI.ACTIVITYDATE
		  AND MHC.ACTIVITYTIME = MHI.ACTIVITYTIME
          AND MHC.ID = MHS.ID
		  AND MHC.ACTIVITYDATE = MHS.ACTIVITYDATE
		  AND MHC.ACTIVITYTIME = MHS.ACTIVITYTIME
  ORDER BY MHC.ID,MHC.ACTIVITYDATE,MHC.ACTIVITYTIME  