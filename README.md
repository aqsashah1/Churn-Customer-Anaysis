**US Telecom Customer Churn Analysis**

**Project Overview**
This project analyzes a US telecom company's customer and subscription data to understand subscription churn, retention, customer characteristics, plan performance, support activity, and estimated subscription economics.

**The workflow uses:**
- Excel for data inspection, cleaning, and preparation.
- MySQL Workbench for beginner-level SQL exploration and summary queries.
- Power BI for data modeling, DAX calculations, and interactive analysis.
The project follows the source workbook's Data_Dictionary for column meanings and documented business rules. The final report design and selection of visuals are determined during the Power BI analysis.

**Dataset**
The original workbook, US_Customer_Churn_StarSchema.xlsx, contains five sheets:


Sheet	Original records / entries	Purpose
Fact_Subscriptions	1,010 rows	Subscription, billing, payment, tenure, support, and churn details
Dim_Customers	350 rows	Customer profile, segment, demographics, geography, and signup date
Dim_Plans	6 rows	Plan names, service categories, connection types, prices, and costs
Dim_Agents	15 rows	Agent details, region, hire date, and annual retention target
Data_Dictionary	35 field definitions	Data types, field meanings, and source data-quality notes


The subscription table contains 10 duplicate Subscription_ID rows. After removing these duplicates, the cleaned fact table contains 1,000 unique subscription records.


Tools
Tool	Use in this project
Microsoft Excel / Power Query	Inspecting, cleaning, standardizing, and validating source tables
MySQL Workbench	Basic SQL data exploration, filtering, grouping, sorting, and summary calculations
Microsoft Power BI	Connecting to MySQL, modeling tables, creating date relationships, writing DAX, and building visuals


Data Model
The project uses a Star Schema:
- fact_subscriptions is the central fact table.
- dimcustomer describes customers.
- dimplan describes subscription plans.
- dimagent describes assigned agents.
- Calendar_Lookup is a separate date table used for time-based analysis.
The dimension tables connect to the fact table through their IDs:



| Dimension key | Fact-table key |
|---|---|
| `dimcustomer[Customer_ID]` | `fact_subscriptions[Customer_ID]` |
| `dimplan[Plan_ID]` | `fact_subscriptions[Plan_ID]` |
| `dimagent[Agent_ID]` | `fact_subscriptions[Agent_ID]` |



The Calendar table supports billing, signup, and churn date analysis. The billing-date relationship is the default active date relationship; signup-date and churn-date analyses use their corresponding date relationships when required.
Business Questions
The analysis is designed to explore questions such as:
1. How many customers and subscription records are represented in the dataset?
2. What proportion of subscriptions are marked as churned or retained?
3. Which contract types have the highest observed subscription churn rate?
4. How does churn vary by plan, service category, payment method, and customer segment?
5. What churn reasons are recorded for cancelled subscriptions?
6. How do customer acquisition and subscription cancellations vary over time?
7. How do tenure and support-ticket patterns differ between churned and retained subscriptions?
8. How are customers distributed across regions, states, cities, and demographic groups?
9. What are the estimated monthly revenue and margin of retained subscriptions based on plan price, discount, and service cost?
10. How do agent-associated subscription outcomes compare, and how should annual retention targets be interpreted?
Initial SQL Findings


| Metric | Result |
|---|---:|
| Unique subscription records | 1,000 |
| Unique customers in the customer dimension | 350 |
| Churned subscriptions | 218 |
| Retained subscriptions | 782 |
| Subscription churn rate | 21.80% |
| Subscription retention rate | 78.20% |



Initial contract-type summary:
| Contract type | Subscriptions | Churned subscriptions | Observed churn rate |
|---|---:|---:|---:|
| Month-to-Month | 512 | 161 | 31.45% |
| Two Year | 231 | 28 | 12.12% |
| One Year | 257 | 29 | 11.28% |



These are subscription-level results, not customer-level churn rates. They describe the records in this dataset and should not be treated as evidence of causation.
Data Quality and Interpretation Notes
- Subscription_ID is the unique identifier for a subscription record. Duplicate rows are removed before analysis.
- Customer_ID, Plan_ID, and Agent_ID link the fact table to their respective dimension tables.
- Is_Churned is the churn indicator: Yes means churned and No means retained.
- Churn_Reason uses Active for subscriptions that have not churned. Exclude Active when summarizing cancellation reasons.
- Blank Churn_Date values for retained subscriptions are expected. Missing churn dates for records marked as churned should be flagged, not replaced with invented dates.
- Signup_Date is the customer acquisition date. It is different from Billing_Date and Churn_Date.
- Tenure_Months contains zero or negative values in the original source, as described by the Data Dictionary. In the Power BI tenure grouping, invalid or unresolved tenure values are kept separate from valid tenure bands; blank values appear as Unknown.
- Discount_Rate is a fractional discount (for example, 0.10 means 10%). The Data Dictionary specifies using 0 for missing discount values.
- Monthly_Fee is a standard monthly list price and Service_Cost is a monthly service delivery cost. Revenue and margin derived from these fields are estimates, not actual cash collected or accounting profit.
- The Retention_Target_Pct source values appear as whole-number percentages (for example, 85 means 85%). Confirm the scale before formatting or comparing the values in Power BI; divide by 100 if a decimal percentage is required.
- A customer's subscriptions can have different churn statuses. Subscription churn and customer churn must therefore be clearly distinguished.
Project Status
Excel cleaning and preparation, MySQL data exploration, Power BI data import/model setup, Calendar table work, and DAX measure development have been part of the workflow. The final Power BI visual design and report layout are being developed separately. Visuals and conclusions should only be marked complete after they have been built and validated in the .pbix report.
