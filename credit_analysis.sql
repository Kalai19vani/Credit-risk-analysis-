USE creditDB;
SELECT COUNT(*)FROM cleaned_credit_risk;

# 1. Get total customer count, average income, and average loan amount to understand the overall audience.
SELECT 
    COUNT(*) AS total_customers, 
    ROUND(AVG(person_income), 2) AS average_income,
    ROUND(AVG(loan_amnt), 2) AS average_loan_amount
FROM cleaned_credit_risk;


# 2. Calculate the percentage of defaulters (loan_status = 1) to find the bank's overall risk rate.
SELECT 
    loan_status, 
    COUNT(*) AS total_count,
    ROUND((COUNT(*) / (SELECT COUNT(*) FROM cleaned_credit_risk)) * 100, 2) AS percentage
FROM cleaned_credit_risk
GROUP BY loan_status;


# 3. Analyze loan distribution and average loan amounts across different home ownership categories.
SELECT 
    person_home_ownership, 
    COUNT(*) AS customer_count,
    ROUND(AVG(loan_amnt), 2) AS avg_loan_amount
FROM cleaned_credit_risk
GROUP BY person_home_ownership
ORDER BY customer_count DESC;


# 4. Identify which loan grade carries the highest risk by calculating default percentages.
SELECT 
    loan_grade, 
    COUNT(*) AS total_loans,
    SUM(loan_status) AS total_defaulters,
    ROUND((SUM(loan_status) / COUNT(*)) * 100, 2) AS default_percentage
FROM cleaned_credit_risk
GROUP BY loan_grade
ORDER BY default_percentage DESC;

# 5. Which loan intent (purpose of the loan) has the highest total loan amount and the worst default rate?
SELECT 
    loan_intent, 
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amnt), 2) AS total_borrowed_amount,
    ROUND((SUM(loan_status) / COUNT(*)) * 100, 2) AS default_percentage
FROM cleaned_credit_risk
GROUP BY loan_intent
ORDER BY default_percentage DESC;


# 6. Does a borrower's employment length affect their likelihood of defaulting? (Grouped into brackets)
SELECT 
    CASE 
        WHEN person_emp_length <= 2 THEN '0-2 Years (Freshers)'
        WHEN person_emp_length <= 5 THEN '3-5 Years (Mid-level)'
        WHEN person_emp_length <= 10 THEN '6-10 Years (Senior)'
        ELSE '10+ Years (Highly Experienced)'
    END AS experience_bucket,
    COUNT(*) AS total_borrowers,
    ROUND((SUM(loan_status) / COUNT(*)) * 100, 2) AS default_percentage
FROM cleaned_credit_risk
GROUP BY 1
ORDER BY default_percentage DESC;


# 7. Analyze the average interest rate across different loan grades to see how risk impacts pricing.
SELECT 
    loan_grade, 
    ROUND(AVG(loan_int_rate), 2) AS average_interest_rate,
    ROUND((SUM(loan_status) / COUNT(*)) * 100, 2) AS default_percentage
FROM cleaned_credit_risk
GROUP BY loan_grade
ORDER BY loan_grade ASC;


# 8. Find the high-risk segment: Borrowers whose loan-to-income ratio is higher than 30% (0.30).
SELECT 
    COUNT(*) AS high_ratio_borrowers,
    ROUND((SUM(loan_status) / COUNT(*)) * 100, 2) AS default_percentage_in_this_bucket
FROM cleaned_credit_risk
WHERE loan_percent_income > 0.30;