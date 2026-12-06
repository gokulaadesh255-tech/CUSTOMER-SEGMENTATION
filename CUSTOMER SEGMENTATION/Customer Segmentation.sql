USE `customer segmentation`;
SHOW TABLES;
DESCRIBE shopping_trends_dataset;
SELECT COUNT(*) AS Total_Records
FROM shopping_trends_dataset;
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT CustomerID) AS Unique_Customers
FROM shopping_trends_dataset;
SELECT
    COUNT(*) AS Total_Records,
    SUM(CustomerID IS NULL) AS Missing_CustomerID,
    SUM(Age IS NULL) AS Missing_Age,
    SUM(Gender IS NULL) AS Missing_Gender,
    SUM(Category IS NULL) AS Missing_Category,
    SUM(PurchaseAmountUSD IS NULL) AS Missing_PurchaseAmount,
    SUM(Season IS NULL) AS Missing_Season,
    SUM(Location IS NULL) AS Missing_Location,
    SUM(PaymentMethod IS NULL) AS Missing_PaymentMethod,
    SUM(ReviewRating IS NULL) AS Missing_ReviewRating
FROM shopping_trends_dataset;
SELECT
    CustomerID,
    COUNT(*) AS Record_Count
FROM shopping_trends_dataset
GROUP BY CustomerID
HAVING COUNT(*) > 1;
SELECT *
FROM shopping_trends_dataset
LIMIT 10;
SELECT
    Category,
    COUNT(*) AS Total_Records
FROM shopping_trends_dataset
GROUP BY Category
ORDER BY Total_Records DESC;
SELECT
    Category,
    COUNT(*) AS Total_Purchases,

    SUM(CASE
        WHEN DiscountApplied = 'Yes' THEN 1
        ELSE 0
    END) AS Discounted_Purchases,

    SUM(CASE
        WHEN DiscountApplied = 'No' THEN 1
        ELSE 0
    END) AS Non_Discounted_Purchases,

    ROUND(
        SUM(CASE
            WHEN DiscountApplied = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Discount_Percentage,

    ROUND(AVG(PurchaseAmountUSD), 2)
        AS Average_Purchase_Amount

FROM shopping_trends_dataset

GROUP BY Category

ORDER BY Discount_Percentage DESC;
SELECT
    Category,
    COUNT(*) AS Total_Purchases,

    ROUND(
        AVG(CASE
            WHEN DiscountApplied = 'Yes'
            THEN PurchaseAmountUSD
        END), 2
    ) AS Avg_Discounted_Amount,

    ROUND(
        AVG(CASE
            WHEN DiscountApplied = 'No'
            THEN PurchaseAmountUSD
        END), 2
    ) AS Avg_Non_Discounted_Amount,

    ROUND(
        AVG(CASE
            WHEN DiscountApplied = 'Yes'
            THEN PurchaseAmountUSD
        END)
        -
        AVG(CASE
            WHEN DiscountApplied = 'No'
            THEN PurchaseAmountUSD
        END), 2
    ) AS Amount_Difference

FROM shopping_trends_dataset

GROUP BY Category

ORDER BY Amount_Difference DESC;
SELECT
    Category,
    Gender,

    COUNT(*) AS Total_Purchases,

    SUM(CASE
        WHEN DiscountApplied = 'Yes' THEN 1
        ELSE 0
    END) AS Discounted_Purchases,

    ROUND(
        SUM(CASE
            WHEN DiscountApplied = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Discount_Percentage,

    ROUND(AVG(PurchaseAmountUSD), 2)
        AS Average_Purchase_Amount

FROM shopping_trends_dataset

GROUP BY Category, Gender

ORDER BY Category, Gender;
SELECT
    Category,
    DiscountApplied,

    COUNT(*) AS Total_Purchases,

    ROUND(AVG(PurchaseAmountUSD), 2)
        AS Average_Purchase_Amount,

    ROUND(SUM(PurchaseAmountUSD), 2)
        AS Total_Purchase_Amount

FROM shopping_trends_dataset

GROUP BY Category, DiscountApplied

ORDER BY Category, DiscountApplied;
SELECT
    Category,
    DiscountApplied,

    COUNT(*) AS Total_Purchases,

    ROUND(AVG(ReviewRating), 2)
        AS Average_Review_Rating

FROM shopping_trends_dataset

GROUP BY Category, DiscountApplied

ORDER BY Category, DiscountApplied;
SELECT
    Category,
    DiscountApplied,

    COUNT(*) AS Total_Purchases,

    ROUND(AVG(PreviousPurchases), 2)
        AS Average_Previous_Purchases

FROM shopping_trends_dataset

GROUP BY Category, DiscountApplied

ORDER BY Category, DiscountApplied;
SELECT
    t.Category,
    t.DiscountApplied,
    t.FrequencyOfPurchases,

    COUNT(*) AS Total_Purchases,

    ROUND(
        COUNT(*) * 100.0 / totals.Group_Total,
        2
    ) AS Frequency_Percentage

FROM shopping_trends_dataset t

JOIN (
    SELECT
        Category,
        DiscountApplied,
        COUNT(*) AS Group_Total
    FROM shopping_trends_dataset
    GROUP BY Category, DiscountApplied
) totals

ON t.Category = totals.Category
AND t.DiscountApplied = totals.DiscountApplied

GROUP BY
    t.Category,
    t.DiscountApplied,
    t.FrequencyOfPurchases,
    totals.Group_Total

ORDER BY
    t.Category,
    t.DiscountApplied,
    t.FrequencyOfPurchases;
    SELECT
    DiscountApplied,
    PromoCodeUsed,

    COUNT(*) AS Total_Purchases,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM shopping_trends_dataset),
        2
    ) AS Percentage_of_Total

FROM shopping_trends_dataset

GROUP BY
    DiscountApplied,
    PromoCodeUsed

ORDER BY
    DiscountApplied,
    PromoCodeUsed;
SELECT
    PaymentMethod,

    COUNT(*) AS Total_Transactions,

    ROUND(SUM(PurchaseAmountUSD), 2)
        AS Total_Spending,

    ROUND(AVG(PurchaseAmountUSD), 2)
        AS Average_Spending

FROM shopping_trends_dataset

GROUP BY PaymentMethod

ORDER BY Total_Spending DESC;
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age >= 56 THEN '56+'
        ELSE 'Unknown'
    END AS Age_Group,

    PaymentMethod,

    COUNT(*) AS Total_Transactions,

    ROUND(SUM(PurchaseAmountUSD), 2)
        AS Total_Spending,

    ROUND(AVG(PurchaseAmountUSD), 2)
        AS Average_Spending

FROM shopping_trends_dataset

WHERE PaymentMethod IN ('Credit Card', 'Debit Card')

GROUP BY Age_Group, PaymentMethod

ORDER BY MIN(Age), PaymentMethod;
SELECT
    Season,
    PaymentMethod,

    COUNT(*) AS Total_Transactions,

    ROUND(SUM(PurchaseAmountUSD), 2)
        AS Total_Spending,

    ROUND(AVG(PurchaseAmountUSD), 2)
        AS Average_Spending

FROM shopping_trends_dataset

WHERE PaymentMethod IN ('Credit Card', 'Debit Card')

GROUP BY Season, PaymentMethod

ORDER BY
    FIELD(Season, 'Spring', 'Summer', 'Fall', 'Winter'),
    PaymentMethod;
SELECT
    Location,

    COUNT(*) AS Total_Card_Records,

    SUM(CASE
        WHEN PaymentMethod = 'Credit Card'
        THEN 1 ELSE 0
    END) AS Credit_Card_Transactions,

    ROUND(
        SUM(CASE
            WHEN PaymentMethod = 'Credit Card'
            THEN PurchaseAmountUSD ELSE 0
        END), 2
    ) AS Credit_Card_Spending,

    SUM(CASE
        WHEN PaymentMethod = 'Debit Card'
        THEN 1 ELSE 0
    END) AS Debit_Card_Transactions,

    ROUND(
        SUM(CASE
            WHEN PaymentMethod = 'Debit Card'
            THEN PurchaseAmountUSD ELSE 0
        END), 2
    ) AS Debit_Card_Spending,

    ROUND(SUM(PurchaseAmountUSD), 2)
        AS Total_Card_Spending

FROM shopping_trends_dataset

WHERE PaymentMethod IN ('Credit Card', 'Debit Card')

GROUP BY Location

ORDER BY Total_Card_Spending DESC;
SELECT
    Location,
    PaymentMethod,

    COUNT(*) AS Total_Records,

    ROUND(AVG(PurchaseAmountUSD), 2)
        AS Average_Spending,

    ROUND(SUM(PurchaseAmountUSD), 2)
        AS Total_Spending

FROM shopping_trends_dataset

WHERE PaymentMethod IN ('Credit Card', 'Debit Card')

GROUP BY Location, PaymentMethod

ORDER BY Location, PaymentMethod;
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age >= 56 THEN '56+'
        ELSE 'Unknown'
    END AS Age_Group,

    COUNT(*) AS Total_Records,

    ROUND(SUM(PurchaseAmountUSD), 2)
        AS Total_Card_Spending,

    ROUND(AVG(PurchaseAmountUSD), 2)
        AS Average_Card_Spending

FROM shopping_trends_dataset

WHERE PaymentMethod IN ('Credit Card', 'Debit Card')

GROUP BY Age_Group

ORDER BY MIN(Age);
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age >= 56 THEN '56+'
        ELSE 'Unknown'
    END AS Age_Group,

    Season,

    COUNT(*) AS Total_Records,

    ROUND(SUM(PurchaseAmountUSD), 2)
        AS Total_Card_Spending,

    ROUND(AVG(PurchaseAmountUSD), 2)
        AS Average_Card_Spending

FROM shopping_trends_dataset

WHERE PaymentMethod IN ('Credit Card', 'Debit Card')

GROUP BY Age_Group, Season

ORDER BY
    MIN(Age),
    FIELD(Season, 'Spring', 'Summer', 'Fall', 'Winter');
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age >= 56 THEN '56+'
        ELSE 'Unknown'
    END AS Age_Group,

    Location,

    COUNT(*) AS Total_Records,

    ROUND(SUM(PurchaseAmountUSD), 2)
        AS Total_Card_Spending,

    ROUND(AVG(PurchaseAmountUSD), 2)
        AS Average_Card_Spending

FROM shopping_trends_dataset

WHERE PaymentMethod IN ('Credit Card', 'Debit Card')

GROUP BY Age_Group, Location

ORDER BY MIN(Age), Location;
SELECT
    Season,
    Location,

    COUNT(*) AS Total_Records,

    ROUND(SUM(PurchaseAmountUSD), 2)
        AS Total_Card_Spending,

    ROUND(AVG(PurchaseAmountUSD), 2)
        AS Average_Card_Spending

FROM shopping_trends_dataset

WHERE PaymentMethod IN ('Credit Card', 'Debit Card')

GROUP BY Season, Location

ORDER BY
    FIELD(Season, 'Spring', 'Summer', 'Fall', 'Winter'),
    Location;
SELECT *
FROM shopping_trends_dataset;