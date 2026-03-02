-- Genes
CREATE TABLE genes (
    gene_id TEXT PRIMARY KEY,
    gene_name TEXT
);

-- Samples
CREATE TABLE samples (
    sample_id INT PRIMARY KEY,
    cell_line TEXT,
    timepoint TEXT,
    treatment TEXT,
    replicate TEXT,
    original_column TEXT UNIQUE
);

-- Expression (long table)
CREATE TABLE expressions (
    gene_id TEXT REFERENCES genes(gene_id),
    sample_id INT REFERENCES samples(sample_id),
    count_value DOUBLE PRECISION,
    PRIMARY KEY (gene_id, sample_id)
);