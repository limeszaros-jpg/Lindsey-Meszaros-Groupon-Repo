-- Step 4: Average AI call scores per rep for the last 90 days.
-- Filter: Voice, Outbound, minimum 10 calls.
-- Replace the rep names in the IN() list with your team's names exactly as
-- they appear in Salesforce (these match the agent_name field in BigQuery).

SELECT
    agent_name                                          AS rep,
    COUNT(*)                                            AS call_count,
    ROUND(AVG(score_clarity),        2)                AS avg_clarity,
    ROUND(AVG(score_empathy),        2)                AS avg_empathy,
    ROUND(AVG(score_persuasion),     2)                AS avg_persuasion,
    ROUND(AVG(score_adherence),      2)                AS avg_adherence,
    ROUND(AVG(score_adaptability),   2)                AS avg_adaptability,
    ROUND(AVG(score_customer_satisfaction), 2)         AS avg_customer_satisfaction
FROM
    `prj-grp-dataview-prod-1ff9.ingestion_saltedcx.raw_saltedcx_b2b_engagement`
WHERE
    channel_type  = 'Voice'
    AND direction = 'Outbound'
    AND call_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 90 DAY)
    -- Replace with your team's rep names (one per line, comma-separated):
    AND agent_name IN (
        'First Last',
        'First Last'
    )
GROUP BY
    agent_name
HAVING
    call_count >= 10
ORDER BY
    avg_customer_satisfaction DESC;
