-- Marketing Conversion Analysis — SQL exploration
-- Run against the campaign table (e.g. via pandasql, SQLite, or any RDBMS)

-- Q1. Which campaign TYPE converts best? (strongest signal in the data)
SELECT CampaignType,
       COUNT(*)                       AS customers,
       ROUND(AVG(Conversion)*100, 1)  AS conv_rate_pct,
       ROUND(AVG(ClickThroughRate),3) AS avg_ctr
FROM   campaign
GROUP  BY CampaignType
ORDER  BY conv_rate_pct DESC;

-- Q2. Channel performance and spend efficiency
SELECT CampaignChannel,
       COUNT(*)                          AS customers,
       ROUND(AVG(Conversion)*100, 1)     AS conv_rate_pct,
       ROUND(SUM(AdSpend)/SUM(Conversion),0) AS cost_per_conversion
FROM   campaign
GROUP  BY CampaignChannel
ORDER  BY conv_rate_pct DESC;

-- Q3. Does age matter? (a useful negative finding)
SELECT CASE WHEN Age<30 THEN '18-29'
            WHEN Age<45 THEN '30-44'
            WHEN Age<60 THEN '45-59'
            ELSE '60-69' END            AS age_group,
       COUNT(*)                          AS customers,
       ROUND(AVG(Conversion)*100, 1)     AS conv_rate_pct
FROM   campaign
GROUP  BY age_group
ORDER  BY age_group;

-- Q4. Does prior loyalty predict conversion?
SELECT CASE WHEN LoyaltyPoints>2490 THEN 'High loyalty' ELSE 'Low loyalty' END AS tier,
       COUNT(*)                          AS customers,
       ROUND(AVG(Conversion)*100, 1)     AS conv_rate_pct,
       ROUND(AVG(PreviousPurchases),1)   AS avg_prev_purchases
FROM   campaign
GROUP  BY tier
ORDER  BY conv_rate_pct DESC;
