# Reproducible computational analysis starter

## Dataset

This analysis starter uses **GSE34526**, a public human granulosa-cell gene-expression study available through NCBI GEO. The study concerns PCOS samples in an insulin-resistance context and uses expression profiling by microarray. See the [GEO accession page](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE34526).

## What this folder contains

- `pcos_insulin_resistance_analysis.R`: downloads the processed GEO expression matrix and sample metadata, then provides an exploratory PCA and limma differential-expression workflow.
- The script deliberately stops before statistical testing until sample groups are mapped from the actual GEO metadata. This prevents guessing group labels or misclassifying samples.

## How to run

1. Install R and RStudio.
2. Install the packages listed at the top of the R script.
3. From the repository root, run:

```r
source("analysis/pcos_insulin_resistance_analysis.R")
```

4. Inspect `analysis/results/GSE34526_sample_metadata.csv`.
5. Verify each sample's group using the GEO record and original study. Fill in the named `group_by_sample` vector in the script with the verified GSM accessions.
6. Run the script again. It will write a PCA plot and limma result table to `analysis/results/`.

## Important limitations

- This is an analysis starter, not a completed analysis report. No expression results are claimed in this repository until the script is run with verified sample labels.
- GSE34526 is a small study. Results are exploratory and should not be treated as definitive.
- The dataset is a microarray study. Do not apply RNA-seq count methods to its processed intensity values.
- Probe identifiers must be mapped to current gene annotations before making gene-level claims.
- This dataset is focused on PCOS / insulin-resistance-related granulosa cells; it is not a direct combined PCOS-and-T2D patient cohort.
- No machine-learning model or clinical prediction tool is developed here.

## Data citation

Kaur S. et al. (2012). *Differential gene expression in granulosa cells from polycystic ovary syndrome patients with and without insulin resistance: identification of susceptibility gene sets through network analysis.* NCBI GEO: [GSE34526](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE34526). PubMed: [PMID 22904171](https://pubmed.ncbi.nlm.nih.gov/22904171/).

*Prepared as a learning-oriented computational biology extension to the undergraduate literature review.*
