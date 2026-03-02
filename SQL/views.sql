-- View select relevant column and filter the data by expression 
CREATE VIEW full_experiment_data AS
SELECT
    gene_name   AS gene,
    time_point  AS timepoint,
    count_value AS expression_count,
    treatment
FROM expressions
LEFT JOIN genes
    USING (gene_id)
LEFT JOIN samples
    USING (sample_id)
WHERE count_value > 0
ORDER BY count_value DESC;