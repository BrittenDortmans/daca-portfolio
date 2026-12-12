# Team Cleaning report
**Sales data cleaning** by Liu Zifang  
**Customer data cleaning** by Britten Dortmans  
**Product data cleaning** by Nazma Sheraz  
**Cross-Validation** by Boris Kum  
## Sales Data Cleaning
### TOTAL: 6603 issues  
+ 15 234 total rows -> 10 118 unique invoices (5116 duplicate rows removed)
+ 1487 sales rows missing customer ID
+ 0 impossible future dates
## Customer Data Cleaning
### TOTAL: 564 issues
+ 130 duplicate email addresses
+ 380 customers missing email addresses
+ 54 inconsistent city spellings -> 12 distinct cities (42 incorrectly formatted spellings removed)
## Products Data Cleaning
### TOTAL: 12 issues
+ 362 total rows -> 350 unique products (12 duplicate product names removed)
+ 0 NULL values, 0 unrealistic prices, and 5 clean categories
## Cross-Validation
### TOTAL: 604 issues
+ 0 orphan customers & 0 orphan product (all transactional links are valid)
+ 592 dormant customers (0 purchases)
+ 12 unsold products (matching the 12 duplicate catalog entries)
## Overall Verdict for Kristi's Board Meeting
**There are 7783 total issues identified across all tables. 5116 duplicate sales rows and 12 unsold duplicate product entries removed. We strongly advise drop-down validation for cities and required emails at sign-up.**
