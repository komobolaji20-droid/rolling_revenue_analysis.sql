# Rolling Revenue Analysis — SQL Server

## Business Problem
Sales tables only record days where transactions occur.
Missing days silently break rolling averages and trend analysis.
This query solves that problem at the foundation level.

## What This Query Does
- Builds a recursive date spine from the first to last order date
- Fills missing days with zero revenue using LEFT JOIN + ISNULL
- Calculates a 7-day rolling average using window functions
- Computes week-over-week % change using LAG
- Surfaces day-of-week patterns for behavioural analysis

## Key Findings
- December 28 recorded the highest WoW jump at 31.56%
- Thursday consistently outperformed Monday in revenue
- Sunday showed the steepest week-on-week declines

## Tools Used
- SQL Server (SSMS)
- CTEs (Common Table Expressions)
- Window Functions (AVG OVER, LAG OVER)
- Recursive CTE for date spine generation

## Dataset
Messy e-commerce retail dataset — cleaned and analysed
as part of an end-to-end BI project.
