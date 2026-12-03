# Week 1: SQL Basics
In the process of learning about the basics of SQL in this simulated database, I found that out of the 15234 rows of data from UrbanStyle LTD 5116 were duplicates, 1487 were missing customer information, and 302 were refunds.  
I utilized AI to guide me through my run-in with SupaBase's code 42601: syntax error, where it walked me through the steps of fixing a small mistake that cost me valuable time, but left me to figure out the rest successfully and on my own.  

# Week 1: SQL Basics - Exploring UrbanStyle's data

## What I did
- Investigated the Sales table with SQL queries
- Found that there are 5116 duplicate rows and 1487 rows missing customer IDs.
- Took part in building the team's data landscape

## Key takeaways
- The Sales table has many informative columns, that should give a clear overview of each transaction's data. This is sadly ruined by duplicates, which along with skewing the data toward any duplicated transactions, also de-sync the Supabase auto-assigned ID from the UrbanStyle assigned sale_ID.
- UrbanStyle has an issue with missing customer IDs. Whether that is from duplicated transactions or human/system error, is something I will be finding out in the upcoming weeks.

## Files
- ['week1_sales_exploration'](https://github.com/BrittenDortmans/daca-portfolio/blob/9a2187a8f1f965ad13b83d3c33390d43f05c4c99/portfolio/week-1/individual/week1_sales_exploration.sql)
- ['week1_results_screenshots.pdf'](https://github.com/BrittenDortmans/daca-portfolio/blob/6d041ea033dc3de419539dac208dfd535f4607e5/portfolio/week-1/individual/Week1_sales_exploration_SCREENSHOTS.pdf)

## Team's work
- ['week1_data_landscape'](https://github.com/BrittenDortmans/daca-portfolio/blob/9a2187a8f1f965ad13b83d3c33390d43f05c4c99/portfolio/week-1/team/week1_data_landscape.md)

### For the Week 1 presentation:
I will showcase the query for "How many duplicates are there?", because I believe that one to get straight to the root of Toomas's issues and open the way for finally starting the process of cleaning the data.
