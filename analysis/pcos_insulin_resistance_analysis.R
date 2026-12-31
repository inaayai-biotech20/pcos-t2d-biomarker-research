# PCOS / insulin-resistance exploratory expression analysis
# Dataset: GSE34526 (NCBI Gene Expression Omnibus)
# This script is a reproducible analysis template. It downloads public GEO data,
# prints sample metadata, and requires explicit group labels before statistical testing.
#
# Run in R / RStudio. Install packages once:
# if (!requireNamespace("BiocManager", quietly=TRUE)) install.packages("BiocManager")
# BiocManager::install(c("GEOquery", "limma"))
# install.packages(c("ggplot2", "dplyr", "tibble"))

suppressPackageStartupMessages({
  library(GEOquery)
  library(limma)
  library(ggplot2)
  library(dplyr)
  library(tibble)
})

dir.create("analysis/results", recursive = TRUE, showWarnings = FALSE)

# 1. Download processed expression data and metadata from GEO.
gse_list <- getGEO("GSE34526", GSEMatrix = TRUE, getGPL = FALSE)
if (length(gse_list) < 1) stop("No GEO expression matrix was returned.")
eset <- gse_list[[1]]
expr <- exprs(eset)
pheno <- pData(eset)

write.csv(pheno, "analysis/results/GSE34526_sample_metadata.csv", row.names = TRUE)
cat("\nSample metadata saved. Review these columns before proceeding:\n")
print(pheno[, intersect(c("title", "source_name_ch1", "characteristics_ch1"), colnames(pheno)), drop = FALSE])

# 2. Define groups only after checking the metadata above.
# The study includes granulosa-cell samples in a PCOS / insulin-resistance context.
# Do NOT guess sample labels. Edit this named vector using the exact sample titles
# and group descriptions in the downloaded metadata.
#
# Example format only (replace placeholders with verified GSM accessions):
# group_by_sample <- c("GSMxxxxxx" = "PCOS_IR",
#                      "GSMyyyyyy" = "PCOS_no_IR")
#
# The analysis below is intentionally stopped until the mapping is supplied.
group_by_sample <- c()

if (length(group_by_sample) == 0) {
  message("\nSTOPPED SAFELY: inspect analysis/results/GSE34526_sample_metadata.csv,")
  message("then fill group_by_sample with verified sample accessions and groups.")
  message("No differential-expression test has been run.")
  quit(save = "no", status = 0)
}

if (!all(names(group_by_sample) %in% colnames(expr))) {
  stop("Every name in group_by_sample must match an expression-matrix sample column.")
}
if (!all(group_by_sample %in% c("PCOS_IR", "PCOS_no_IR"))) {
  stop("Group labels must be PCOS_IR or PCOS_no_IR.")
}
if (length(unique(group_by_sample)) != 2) {
  stop("Both comparison groups must be represented.")
}

# 3. Subset and align samples.
sample_ids <- names(group_by_sample)
expr_sub <- expr[, sample_ids, drop = FALSE]
group <- factor(group_by_sample[sample_ids], levels = c("PCOS_no_IR", "PCOS_IR"))
stopifnot(identical(colnames(expr_sub), names(group_by_sample)))

# 4. Exploratory PCA.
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
       subtitle = "Granulosa-cell expression profiles; group labels must be verified",
       colour = "Group") +
  theme_minimal()
ggsave("analysis/results/GSE34526_PCA.png", p, width = 7, height = 5, dpi = 300)

# 5. Differential expression with limma.
# GEO series matrices generally contain processed expression values. For an
# Affymetrix array, use the processed values as supplied; do not apply count-based
# RNA-seq methods to microarray intensity data.
design <- model.matrix(~ 0 + group)
colnames(design) <- levels(group)
fit <- lmFit(expr_sub, design)
contrast <- makeContrasts(PCOS_IR - PCOS_no_IR, levels = design)
fit2 <- eBayes(contrasts.fit(fit, contrast))
de <- topTable(fit2, number = Inf, adjust.method = "BH", sort.by = "P")
de <- rownames_to_column(de, var = "probe_id")
write.csv(de, "analysis/results/GSE34526_limma_results.csv", row.names = FALSE)

# 6. Candidate insulin-pathway probe review.
# Probe IDs must be mapped to gene symbols using the platform annotation.
# Do not assume probe IDs are gene symbols. Download/verify GPL570 annotation
# and document the mapping version before interpreting IRS1 or INSR.
candidate_probes <- de %>% filter(grepl("^(IRS1|INSR)$", probe_id, ignore.case = TRUE))
write.csv(candidate_probes, "analysis/results/candidate_probe_rows.csv", row.names = FALSE)

message("Analysis finished. Review metadata, annotation mapping, diagnostics and limitations.")
message("This is exploratory research, not a diagnostic model or clinical test.")
