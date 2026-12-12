# Toomas’s cleaning report
*What is wrong with the data? How big is each problem?*  
### Create a query that shows the amount of duplicates, email-less customers, and wrong dates in 1 row:  
SELECT (SELECT COUNT(\*) - COUNT(DISTINCT invoice_id) FROM sales) as duplicates,  
       (SELECT COUNT(\*) - COUNT(email) FROM customers) as missing_email,  
       (SELECT COUNT(\*) FROM sales WHERE sale_date > '2025-02-28') as bad_dates;  
### Present it to Toomas:  
There used to be 5116 duplicate sales in the database, with occasional variations from their original counterparts. These duplicate rows have now been removed, with only the oldest original row remaining.  
There are still 380 customers without an email address, meaning these customers will not receive any marketing emails.  
There are 54 variations from 12 actual cities in the database, with variations in spacing and capitalization. There were originally 50 wrong dates, but after cleaning the duplicates from the sales table, there are still 32 remaining.  
I suggest starting with the city spellings and dates, as the duplicates have been dealt with already.  
