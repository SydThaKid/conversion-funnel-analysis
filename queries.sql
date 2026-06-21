-- Conversion Funnel Analysis — SQL queries
-- Database: funnel.db   |   Table: funnel

-- 1) The subscription funnel: users at each stage, as a % of all visitors
SELECT 'Visited'    AS stage, SUM(visited)    AS users, ROUND(100.0*SUM(visited)/SUM(visited),1)    AS pct_of_visitors FROM funnel
UNION ALL
SELECT 'Engaged',    SUM(engaged),    ROUND(100.0*SUM(engaged)/SUM(visited),1)    FROM funnel
UNION ALL
SELECT 'Registered', SUM(registered), ROUND(100.0*SUM(registered)/SUM(visited),1) FROM funnel
UNION ALL
SELECT 'Trial',      SUM(trial),      ROUND(100.0*SUM(trial)/SUM(visited),1)      FROM funnel
UNION ALL
SELECT 'Paid',       SUM(paid),       ROUND(100.0*SUM(paid)/SUM(visited),1)       FROM funnel;

-- 2) Conversion by acquisition channel (ranked best to worst)
SELECT channel,
       COUNT(*)   AS visitors,
       SUM(paid)  AS subscribers,
       ROUND(100.0*SUM(paid)/COUNT(*), 2) AS conversion_rate_pct
FROM funnel
GROUP BY channel
ORDER BY conversion_rate_pct DESC;
