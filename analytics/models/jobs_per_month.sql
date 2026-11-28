SELECT 
    DATE_TRUNC('month',search_date) AS month, -- rounds down to FIRST day of month. Eg 2026-11-25 -> 2026-11-**01**
    search_term AS role,
    COUNT(*) AS postings
FROM {{ ref("job_postings")}} -- Hardcoded
GROUP by month, role
ORDER by month, role