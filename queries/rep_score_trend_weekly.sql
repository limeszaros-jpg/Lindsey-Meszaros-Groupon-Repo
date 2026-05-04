-- Weekly trend of AI scores per rep — useful for coaching progress tracking.
-- Adjust the INTERVAL and agent_name list as needed.

SELECT
    agent_name                                         AS rep,
    DATE_TRUNC(call_date, WEEK)                        AS week_start,
    COUNT(*)                                           AS call_count,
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
    AND agent_name IN (
        'First Last',
        'First Last'
    )
GROUP BY
    rep,
    week_start
HAVING
    call_count >= 3
ORDER BY
    rep,
    week_start;
