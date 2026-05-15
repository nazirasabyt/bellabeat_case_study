# Bellabeat Case Study

A case study I worked on to practice SQL and data analysis. The goal was to look at Fitbit smart device data and find trends that could help Bellabeat's marketing team.

This is me learning, not a polished consulting deck — I made mistakes, fixed them, and tried to write down what I figured out along the way.

## Dashboard

![Bellabeat Dashboard](tableau/visuals/Dashboard.png)

## What I did

- Used **DuckDB** to query the raw CSVs directly (no setup, no loading scripts — pretty cool)
- Built cleaned views for daily activity, hourly steps, and sleep
- Joined them into one master table for analysis
- Exported to CSV and built the dashboard in **Tableau**

## The data

Two folders of Fitbit data covering March–May 2016, about 33 users. I focused on three tables that mattered most for a smartwatch product:

- `dailyActivity_merged` — steps, calories, active minutes
- `hourlySteps_merged` — to find time-of-day patterns
- `minuteSleep_merged` — minute-by-minute sleep logs

## Stuff I had to clean up

**Duplicate rows on April 12th.** The two folders overlapped on that date, so every user had two rows. I used `ROW_NUMBER()` partitioned by user + date to keep one. (Tried `DISTINCT` first, didn't work.)

**133 days with 0 steps.** The tracker wasn't being worn. I filtered them out so they wouldn't drag down the averages.

**Missing sleep summary for the first month.** Instead of throwing away 31 days of data, I rebuilt the daily sleep totals from the minute-level logs using `COUNT(CASE WHEN value = 1 THEN 1 END)`. Doubled my sample size for sleep analysis.

**Sleep sessions crossing midnight got split in two.** A night that started at 11:29 PM showed up as a 31-minute "nap" on day 1 and a normal sleep on day 2. Fixed by shifting the timestamp back 12 hours before bucketing into a date.

## What I found

**Sunday is the slump day.** Lowest steps (7,457 avg), lowest light activity, lowest intensity. Marketing idea: a "beat the slump" nudge.

**6 PM is peak movement.** Activity peaks at 6–7 PM with a smaller spike around lunch. 3 PM is dead. So push notifications should ride the wave, not fight it.

**More steps ≠ more sleep.** The most active users (10k+ steps) sleep 41 minutes less than sedentary users *and* have worse sleep quality (90.5% efficiency vs 92.6%). The 5k–10k group is the sweet spot. This was the most interesting finding — opposite of what I expected.

The takeaway for Bellabeat: stop pushing "more steps = better." Sell sleep recovery to the high-activity users who are clearly under-rested.


I was too excited to try the tools that ended up completing whole flow in few hours , but If i have more time will come back to explore and practive more

## Files

- [queries.sql](queries.sql) — all the SQL: cleaned views, master join, analysis queries, Tableau exports
- [PHASES.md](PHASES.md) — process notes following the Ask/Prepare/Process/Analyze/Share/Act framework
- [tableau/](tableau/) — exported CSVs and the dashboard

## Tools used

DuckDB · SQL · Tableau
