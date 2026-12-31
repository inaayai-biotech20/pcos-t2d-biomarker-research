# Exploratory gene-expression analysis of PCOS granulosa cells
# Public dataset: GSE34526 (NCBI Gene Expression Omnibus)
#
# Important correction in scope:
# GEO lists 3 normal and 7 PCOS samples. The public sample labels do not,
# by themselves, provide a verified PCOS-with-insulin-resistance versus
# PCOS-without-insulin-resistance grouping. This script therefore compares
# PCOS samples with normal controls only. It must not be described as an
# insulin-resistance subgroup analysis.
#
# Install packages once:
# if (!requireNamespace("BiocManager", quietly=TRUE)) install.packages("BiocManager")
# BiocManager::install(c("GEOquery", "limma", "hgu133plus2.db", "AnnotationDbi"))
# install.packages(c("ggplot2", "dplyr", "tibble"))

suppressPackageStartupMessages({
  library(GEOquery)
  library(limma)
  library(hgu133plus2.db)
  library(AnnotationDbi)
  library(ggplot2)
  library(dplyr)
  library(tibble)
})

dir.create("analysis/results", recursive = TRUE, showWarnings = FALSE)

# 1. Download the processed GEO expression matrix and sample metadata.
gse_list <- getGEO("GSE34526", GSEMatrix = TRUE, getGPL = FALSE)
if (length(gse_list) < 1) stop("No GEO expression matrix was returned.")
eset <- gse_list[[1]]
expr <- exprs(eset)
pheno <- pData(eset)

write.csv(pheno, "analysis/results/GSE34526_sample_metadata.csv", row.names = TRUE)

# 2. Define groups from the GEO sample records:
# GSM850527-GSM850529: normal granulosa-cell samples (n=3)
# GSM850530-GSM850536: PCOS granulosa-cell samples (n=7)
# Confirm these accessions against the GEO series page before interpreting.
group_by_sample <- c(
  GSM850527 = "Normal",
  GSM850528 = "Normal",
  GSM850529 = "Normal",
  GSM850530 = "PCOS",
  GSM850531 = "PCOS",
  GSM850532 = "PCOS",
  GSM850533 = "PCOS",
  GSM850534 = "PCOS",
  GSM850535 = "PCOS",
  GSM850536 = "PCOS"
)

missing_samples <- setdiff(names(group_by_sample), colnames(expr))
if (length(missing_samples) > 0) {
  stop(paste("These expected GSM samples are missing from expression matrix:",
             paste(missing_samples, collapse = ", ")))
}

expr_sub <- expr[, names(group_by_sample), drop = FALSE]
group <- factor(group_by_sample[colnames(expr_sub)], levels = c("Normal", "PCOS"))
stopifnot(length(group) == ncol(expr_sub), !anyNA(group))

# Save the exact group mapping used.
sample_groups <- data.frame(
  sample = colnames(expr_sub),
  group = as.character(group)
)
write.csv(sample_groups, "analysis/results/sample_group_mapping.csv", row.names = FALSE)

# 3. Exploratory PCA. This is descriptive and not a hypothesis test.
pca <- prcomp(t(expr_sub), scale. = TRUE)
pca_df <- data.frame(
  sample = rownames(pca$x),
  PC1 = pca$x[, 1],
  PC2 = pca$x[, 2],
  group = group
)
p <- ggplot(pca_df, aes(PC1, PC2, colour = group, label = sample)) +
  geom_point(size = 3) +
  labs(title = "GSE34526: exploratory PCA",
       subtitle = "Normal (n=3) vs PCOS (n=7) granulosa-cell samples",
       colour = "Group") +
  theme_minimal()
ggsave("analysis/results/GSE34526_PCA.png", p, width = 7, height = 5, dpi = 300)

# 4. Differential expression using limma on the processed RMA expression matrix.
# The study provides processed Affymetrix microarray expression values.
design <- model.matrix(~ 0 + group)
colnames(design) <- levels(group)
fit <- lmFit(expr_sub, design)
contrast <- makeContrasts(PCOS - Normal, levels = design)
fit2 <- eBayes(contrasts.fit(fit, contrast))
de <- topTable(fit2, number = Inf, adjust.method = "BH", sort.by = "P")
de <- rownames_to_column(de, var = "probe_id")
write.csv(de, "analysis/results/GSE34526_limma_all_probes.csv", row.names = FALSE)

# 5. Map Affymetrix probe IDs to gene symbols before candidate-gene interpretation.
probe_map <- AnnotationDbi::select(
  hgu133plus2.db,
  keys = unique(de$probe_id),
  keytype = "PROBEID",
  columns = c("SYMBOL", "GENENAME")
)
de_annotated <- left_join(de, probe_map, by = c("probe_id" = "PROBEID"))
write.csv(de_annotated, "analysis/results/GSE34526_limma_annotated.csv", row.names = FALSE)

candidate_genes <- de_annotated %>%
  filter(SYMBOL %in% c("IRS1", "INSR")) %>%
  arrange(adj.P.Val)
write.csv(candidate_genes, "analysis/results/IRS1_INSR_candidate_results.csv", row.names = FALSE)

message("Analysis completed. Inspect all outputs and the original study before interpretation.")
message("Small sample size (3 controls, 7 PCOS) limits statistical power and generalisability.")
message("This is PCOS vs normal comparison, not a verified insulin-resistance subgroup comparison.")
message("No diagnostic model or clinical prediction is produced.")
