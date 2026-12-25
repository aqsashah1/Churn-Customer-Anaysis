USE new_schema;

SELECT *
FROM fact_subscriptions;

SELECT *
FROM fact_subscriptions
LIMIT 10;

SELECT
    COUNT(*) AS Total_Subscriptions
FROM fact_subscriptions;

SELECT
    COUNT(DISTINCT Customer_ID) AS Total_Customers
FROM fact_subscriptions;

SELECT
    Subscription_ID,
    COUNT(*) AS Duplicate_Count
FROM fact_subscriptions
GROUP BY Subscription_ID
HAVING COUNT(*) > 1;

SELECT
    Is_Churned,
    COUNT(*) AS Total_Subscriptions
FROM fact_subscriptions
GROUP BY Is_Churned;

SELECT
    COUNT(*) AS Total_Subscriptions,

    SUM(CASE
        WHEN Is_Churned = 'Yes' THEN 1
        ELSE 0
    END) AS Churned_Subscriptions,

    ROUND(
        100.0 * SUM(CASE
            WHEN Is_Churned = 'Yes' THEN 1
            ELSE 0
        END) / NULLIF(COUNT(*), 0),
        2
    ) AS Churn_Rate_Percentage

FROM fact_subscriptions;

SELECT
    Contract_Type,

    COUNT(*) AS Total_Subscriptions,

    SUM(CASE
        WHEN Is_Churned = 'Yes' THEN 1
        ELSE 0
    END) AS Churned_Subscriptions,

    SUM(CASE
        WHEN Is_Churned = 'No' THEN 1
        ELSE 0
    END) AS Retained_Subscriptions,

    ROUND(
        100.0 * SUM(CASE
            WHEN Is_Churned = 'Yes' THEN 1
            ELSE 0
        END) / NULLIF(COUNT(*), 0),
        2
    ) AS Churn_Rate_Percentage

FROM fact_subscriptions
GROUP BY Contract_Type
ORDER BY Churn_Rate_Percentage DESC;
