
-- Pivot the table and select the genes in interest 
WITH pivoted AS (
    SELECT * FROM crosstab(
        $$
        SELECT 
            CONCAT(treatment, '_', time, '_', sample_id) as row_id,
            gene,
            value
        FROM full_experiment_data
        ORDER BY 1, 2
        $$,
        $$
        SELECT DISTINCT gene 
        FROM full_experiment_data 
        WHERE gene IN ('SESN2', 'SOD3', 'HMOX1', 'SREBF1', 'PPARG', 'HMGCR', 'FASN', 'ACACA')
        ORDER BY 1
        $$
    ) AS ct(
        row_id text,
        SESN2 numeric,
        SOD3 numeric,
        HMOX1 numeric,
        SREBF1 numeric,
        PPARG numeric,
        HMGCR numeric,
        FASN numeric,
        ACACA numeric
    )
)
SELECT 
    SPLIT_PART(row_id, '_', 1) as treatment,
    SPLIT_PART(row_id, '_', 2) as time,
    SPLIT_PART(row_id, '_', 3) as sample_id,
    SESN2, SOD3, HMOX1, SREBF1, PPARG, HMGCR, FASN, ACACA
FROM pivoted;