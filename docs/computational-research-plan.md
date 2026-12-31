# Computational Research Plan: Integrating Biological Data for PCOS and Type 2 Diabetes Research

**Researcher:** Inaaya Fatima  
**Academic background:** B.Sc. Genetics and Biotechnology  
**Current project stage:** Proposed future work  
**Research interests:** Computational biology · Human genetics · Gene expression · Biomarker discovery

> **Status and integrity note:** This document describes a proposed learning and research plan. The analyses below have not yet been performed as part of the undergraduate literature review. No original dataset, computational result, trained model or validated biomarker panel is claimed.

## 1. Motivation

The literature review explored insulin resistance and selected genetic and metabolic biomarkers discussed in relation to PCOS and type 2 diabetes (T2D). A natural next step is to learn how computational methods can be used to investigate biological datasets and evaluate whether molecular patterns are associated with relevant phenotypes.

The longer-term goal is to develop the skills needed to move from reading biomarker literature to reproducible, data-driven biological research.

## 2. Proposed research question

**Can publicly available gene-expression or other molecular datasets help identify reproducible biological patterns associated with PCOS, T2D or insulin-resistance-related phenotypes?**

This question would need to be narrowed according to the datasets available, their sample types and their phenotype annotations.

## 3. Proposed objectives

1. Identify suitable public datasets relevant to PCOS, T2D or insulin resistance.
2. Understand the biological and clinical metadata accompanying each dataset.
3. Learn quality control and exploratory analysis for biological data.
4. Explore differential expression or other suitable statistical comparisons when the dataset design supports them.
5. Investigate relevant biological pathways and gene sets.
6. Assess reproducibility and limitations using independent data where possible.

## 4. Potential public data resources

The following are starting points for dataset discovery, not datasets already selected or analysed.

| Resource | Potential use | Important checks |
|---|---|---|
| [NCBI Gene Expression Omnibus (GEO)](https://www.ncbi.nlm.nih.gov/geo/) | Public gene-expression and functional genomics studies. | Tissue, platform, sample size, phenotype labels and study design. |
| [NCBI Sequence Read Archive (SRA)](https://www.ncbi.nlm.nih.gov/sra) | Public sequencing data. | Data format, metadata, access conditions and processing requirements. |
| [Ensembl](https://www.ensembl.org/) | Gene and genome annotation. | Genome build, transcript identifiers and annotation version. |
| [NCBI Gene](https://www.ncbi.nlm.nih.gov/gene/) | Gene information and reference links. | Organism, gene identifiers and evidence sources. |
| [Reactome](https://reactome.org/) | Biological pathway information. | Organism, pathway version and gene identifier mapping. |

Dataset suitability would be evaluated before analysis. PCOS, T2D and insulin resistance are not interchangeable phenotypes, and different tissue types cannot automatically be combined.

## 5. Proposed computational workflow

```mermaid
flowchart TD
    A[Define a focused biological question] --> B[Discover public datasets]
    B --> C[Review metadata and access conditions]
    C --> D{Is the dataset suitable?}
    D -- No --> B
    D -- Yes --> E[Import data and document provenance]
    E --> F[Quality control and preprocessing]
    F --> G[Exploratory data analysis]
    G --> H[Appropriate statistical comparison]
    H --> I[Gene and pathway interpretation]
    I --> J[Independent validation where possible]
    J --> K[Reproducible report and limitations]
```

## 6. Skills and tools to develop

| Skill area | Tools or concepts | Learning objective |
|---|---|---|
| Programming | Python, Jupyter Notebook | Work with tables, variables, functions and reproducible notebooks. |
| Data handling | pandas, NumPy | Read, clean and inspect biological datasets. |
| Visualisation | Matplotlib, seaborn | Create clear plots for exploratory analysis. |
| Statistics | Descriptive statistics, hypothesis testing, multiple-testing correction | Understand uncertainty and avoid over-interpreting results. |
| Biological data analysis | Gene identifiers, expression matrices, metadata | Understand the structure and limitations of molecular datasets. |
| Functional interpretation | Gene Ontology, Reactome | Relate gene lists to biological processes and pathways. |
| Reproducibility | Git, GitHub, documented workflows | Track changes and explain each analysis step. |

These are planned learning areas, not a claim of proficiency in every listed tool.

## 7. Example analysis plan

If a suitable gene-expression dataset is identified, a carefully scoped exploratory study could follow these stages:

1. **Dataset review:** Read the original study, sample descriptions and data-processing documentation.
2. **Metadata inspection:** Confirm sample groups, tissue source, phenotype definitions and potential confounders.
3. **Quality assessment:** Inspect missing values, sample distributions and technical variation.
4. **Exploratory analysis:** Visualise sample-level patterns and check whether grouping variables explain major variation.
5. **Statistical analysis:** Use a method appropriate to the platform and study design; account for multiple comparisons.
6. **Biological interpretation:** Review candidate genes and pathways in the context of published evidence.
7. **Validation:** Where possible, compare the direction and consistency of findings in an independent dataset.

The exact methods would depend on whether the data are microarray, RNA-sequencing, genotype or another data type.

## 8. Responsible interpretation

- Association does not establish causation.
- Gene-expression changes depend on tissue, cell composition, disease stage and other factors.
- Batch effects and confounding can produce misleading patterns.
- Small sample sizes can lead to unstable findings.
- A machine-learning model should only be considered after suitable data, labels and validation strategies are established.
- Any predictive performance must be assessed on data not used for model training or feature selection.
- No result should be presented as a clinical diagnostic tool without appropriate clinical validation.

## 9. Expected learning outcomes

By completing a future project based on this plan, I aim to:

- Gain practical experience with Python-based biological data analysis.
- Understand how molecular datasets are structured and annotated.
- Learn to interpret statistical findings in a biological context.
- Build reproducible workflows using Git and GitHub.
- Develop a stronger foundation for graduate-level computational biology research.

## 10. Current status

| Component | Status |
|---|---|
| Undergraduate literature review on PCOS and T2D biomarkers | Completed |
| Public dataset selection for this proposed study | Not yet started |
| Python-based dataset analysis | Not yet performed |
| Differential expression / pathway analysis | Proposed future work |
| Machine-learning model development | Not yet performed |
| Independent validation | Not yet performed |

## 11. Researcher

**Inaaya Fatima**  
B.Sc. Genetics and Biotechnology

My academic interests lie at the intersection of genetics, molecular biology and computational approaches to understanding complex metabolic conditions. This plan outlines the next skills and research steps I hope to develop through advanced study in computational biology.

---

*This plan is a proposal for future learning and research. It should not be interpreted as a report of completed computational experiments.*
