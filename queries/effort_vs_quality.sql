-- Effort vs. quality: call volume and average scores per rep.
-- Helps identify reps who call a lot but score low (coaching targets)
-- vs. reps who call less but score high (efficiency benchmarks).

SELECT
    agent_name                                         AS rep,
    COUNT(*)                                           AS total_calls,
    ROUND(AVG(call_duration_seconds) / 60, 1)         AS avg_call_minutes,
    ROUND(SUM(call_duration_seconds) / 3600, 1)       AS total_call_hours,
    ROUND(AVG(score_customer_satisfaction), 2)         AS avg_csat,
    ROUND(AVG(
        (score_clarity + score_empathy + score_persuasion
         + score_adherence + score_adaptability) / 5.0
    ), 2)                                              AS avg_composite_score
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
    agent_name
HAVING
    total_calls >= 10
ORDER BY
    avg_composite_score DESC;
