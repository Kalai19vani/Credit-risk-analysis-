​📊 Credit Risk Analytics Project

​Role: Data Analyst / BI Developer
Tools Used: Python (Pandas), MySQL, Power BI

​🏢 Project Overview

​When banks give out loans, they run the risk of people not paying them back. This project was built to help banks track that risk.
​I took raw loan data, cleaned it up using Python, saved it safely in a MySQL database, and then created a clean, interactive Power BI dashboard. This dashboard lets bank managers instantly see who is paying on time, who is defaulting (not paying back), and where the highest risks are.
​🛠️ Phase 1: Cleaning the Data (Python)
​The raw data was messy and needed fixing before we could use it.

​What I did:

​Fixed Data Errors: Checked all columns and made sure numbers (like loan amounts and ages) were in the right format.
​Removed Weird Data: Fixed impossible numbers, like incorrect age entries or extreme spikes in debt.
​Filled in Blank Spaces: Looked for missing information, like blank interest rates, and filled them in using averages so the final results wouldn't be ruined.
​Moved Data to SQL: Wrote code to automatically send the final, clean data straight into our MySQL database.

​🗄️ Phase 2: Managing the Data (MySQL)
​To store the data properly like a real company, I hosted it in a relational database using MySQL.
​What I did:

​Built Tables: Created organized tables with strict rules so that bad or broken records could not enter the system.
​Ran Tests: Wrote quick SQL queries to check numbers, such as finding the average loan size or counting total defaults, to ensure the data matched up perfectly.

​📈 Phase 3: Building the Dashboard (Power BI)
​I built a beautiful, dark-themed, single-page dashboard. I chose a single page because bank executives are busy—they need to see all major risks in one quick glance without clicking through multiple tabs.
​1. Core KPI Cards (The Big Numbers at the Top)
​Total Borrowers: Shows the total number of customers (10.77\text{K}).
​Total Loan Amount: Shows the total money the bank has lent out (92\text{M}).
​Avg Borrower Income: Shows how much money the average customer makes (66.56\text{K}).
​Avg Interest Rate: Shows the average interest rate of the loans (7.67\%).

​2. The 4 Main Charts
​Default vs Non-Default Rate (Donut Chart): Shows the big picture. It splits the bank's loans into healthy loans (90.04\%) versus defaulted loans (9.96\%).
​Loan Amount & Risk by Intent (Stacked Column Chart): Shows how much money is borrowed for different reasons (like Education, Medical, or Business) and highlights how much risk is inside each group.
​Avg Interest Rate by Age (Line Chart): A simple line that shows how interest rates change based on the borrower's age.
​Income vs Loan Risk (Scatter Chart): A chart filled with dots that compares a borrower’s income against their loan amount. It helps managers instantly spot dangerous trends, like low-income customers taking on massive loans.
​3. Dashboard Filters (Interactive Slicers)
​Home Ownership: Filter the entire page by people who Rent, Own, or Mortgage.
​Loan Grade: Filter data instantly by credit rating (Grade A through Grade G).
​Loan Intent: Filter the view by the purpose of the loan.
​💡 Why This Helps the Bank
​Everything in One Place: The bank manager can see the health of millions of dollars in loans in less than three seconds.
​Easy Filtering: By clicking on "Grade A" or "Rent," the entire dashboard instantly updates itself. A user can run hundreds of custom reports using just this one page.
​Stops Losses Early: The bank can easily spot high-risk groups and stop giving loans to dangerous profiles before losing money.
