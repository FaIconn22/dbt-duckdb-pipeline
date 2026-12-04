-- models/monthly_summary.sql: monthly totals + remote share from two refs
WITH totals AS (
    SELECT month, SUM(postings) AS total_postings   -- Skips (diff roles postings) in order to collapse/sum total postings to 1 row per month
    FROM {{ ref('jobs_per_month') }}
    GROUP BY month
),
remote AS ( 
    SELECT DATE_TRUNC('month', search_date) AS month, COUNT(*) AS remote_postings       -- Counts + Collapses the total rows racked up from a month of job postings, into a single row for single month
    FROM {{ ref('job_postings') }}
    WHERE job_work_from_home    -- This is same as WHERE ... = true | This filters if the JOB is a remote job
    GROUP BY month              -- 1 row per month
)
SELECT month, total_postings, remote_postings,
       ROUND(100.0 * remote_postings / total_postings, 1) AS pct_remote
FROM totals
JOIN remote USING (month)
ORDER BY month
