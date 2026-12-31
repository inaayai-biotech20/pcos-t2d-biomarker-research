# PCOS and Type 2 Diabetes: Exploring Genetic and Metabolic Biomarkers for Early Detection

**Researcher:** Inaaya Fatima  
**Academic background:** B.Sc. Genetics and Biotechnology  
**Project type:** Undergraduate literature review  
**Research areas:** Human genetics · Metabolic disease · Biomarker research

---

## Project overview

Polycystic ovary syndrome (PCOS) and type 2 diabetes (T2D) are distinct conditions that can share biological pathways, particularly insulin resistance and altered insulin signalling. This literature-based project explores genetic, hormonal and metabolic biomarkers reported in research on these conditions, with an emphasis on how combined biomarker information may contribute to earlier risk assessment.

**Scope:** This is a literature review and conceptual research project. It does not present a clinically validated diagnostic test, a trained prediction model, or newly generated experimental data.

## Abstract

Insulin resistance is an important feature in the pathophysiology of both PCOS and T2D. Genetic variation in insulin-signalling pathways, together with changes in glucose regulation and reproductive hormones, may help explain part of the relationship between these conditions. This review examines selected genetic candidates, including **IRS1** and **INSR**, alongside metabolic and hormonal measures such as glucose, insulin and anti-Müllerian hormone (AMH). It also considers emerging saliva-based indicators while recognising that their clinical utility requires further validation. The aim is to map the available evidence and outline a possible framework for future personalised risk research.

## Research questions

1. Which insulin-signalling genes and genetic variants have been investigated in relation to PCOS and insulin resistance?
2. What metabolic and hormonal biomarkers are commonly studied in PCOS and T2D?
3. What evidence exists for saliva-based indicators, and what are their current limitations?
4. How might genetic and biochemical information be combined in future research?

## Objectives

- Review shared metabolic mechanisms reported in PCOS and T2D, especially insulin resistance.
- Examine selected genes and variants involved in insulin signalling.
- Summarise reported blood-based, hormonal and saliva-based biomarkers.
- Identify evidence gaps that future integrated risk-assessment research would need to address.

## Biomarker evidence map

| Area | Examples considered | Research relevance |
|---|---|---|
| Insulin signalling | **IRS1**, **INSR** | Genes involved in insulin signalling and metabolic regulation. |
| Genetic variation | **rs2059806** and variants reported in insulin-related pathways | Candidate variants investigated in published PCOS or metabolic research; associations need replication. |
| Glycaemic measures | Glucose, insulin and insulin-resistance indicators | Help characterise glucose regulation and metabolic status. |
| Reproductive hormones | AMH and related hormonal measures | May contribute to PCOS assessment, but are not standalone indicators of T2D. |
| Saliva-based candidates | Salivary glucose, amylase and reported oral microbial signatures | Emerging research area; methods and clinical relevance require further evaluation. |

**Interpretation note:** These markers do not have equivalent evidence or clinical roles. A candidate gene association is not a diagnosis, and a biomarker discussed in a paper is not automatically a validated screening test.

## Literature review methodology

- **Study design:** Narrative literature review.
- **Sources consulted:** PubMed, NCBI resources, ScienceDirect and Google Scholar.
- **Publication period considered:** 2016–2026.
- **Screening reported in the undergraduate project:** More than 60 records screened and more than 35 selected for closer review.
- **Selection focus:** PCOS, T2D, insulin resistance, insulin-signalling genetics, hormonal/metabolic biomarkers and saliva-based indicators.

This was a literature-based academic project, not a registered systematic review or meta-analysis. The screening figures are project-reported counts and should not be interpreted as a PRISMA-compliant study flow.

## Conceptual biological relationship

The diagram summarises a proposed relationship discussed in the literature. It is a simplified conceptual map, not proof that every pathway occurs in every individual.

```mermaid
flowchart TD
    A[Genetic and environmental influences] --> B[Altered insulin signalling]
    B --> C[Insulin resistance]
    C --> D[Compensatory changes in insulin]
    D --> E[Metabolic and hormonal changes]
    E --> F[PCOS-related features in some individuals]
    C --> G[Impaired glucose regulation]
    G --> H[Increased risk of developing T2D]
    I[Genetic, hormonal and biochemical biomarkers] -. may help characterise .-> C
```

## Key observations

- Insulin resistance is a biologically relevant point of overlap between PCOS and T2D.
- Genes involved in insulin signalling are candidates for studying inherited contributions, but associations can vary across populations and study designs.
- Glucose and insulin measurements provide information about metabolic regulation; interpretation depends on clinical context and testing method.
- AMH is relevant to aspects of PCOS assessment, but should not be treated as a standalone measure of diabetes risk.
- Saliva-based biomarkers are an interesting research direction, although standardisation and clinical validation remain important challenges.

## Limitations

- The project synthesises published literature; it does not include patient recruitment, sample collection or wet-lab experiments.
- No original genomic dataset was analysed.
- No machine-learning model, diagnostic algorithm or predictive performance evaluation was developed.
- Findings may differ across studies because of population characteristics, sample handling, assay methods and study design.
- The proposed combination of biomarkers requires prospective validation before any clinical application.

## Future computational research directions

A future extension could investigate how public, appropriately annotated datasets might be used to explore relationships among genetic variation and metabolic traits. Possible steps include:

1. Identify suitable public datasets and document inclusion criteria.
2. Review data quality, population characteristics and phenotype definitions.
3. Explore associations between selected insulin-signalling genes and relevant metabolic traits.
4. Compare candidate features using transparent statistical methods.
5. Validate findings in independent datasets and report limitations clearly.

These are proposed next steps; they have not yet been performed as part of this project.

## Selected references

1. Liu Q. et al. (2022). [PubMed record: PMID 35771237](https://pubmed.ncbi.nlm.nih.gov/35771237/).
2. Walford H. et al. (2024). *Clinical Endocrinology*. [PubMed record: PMID 39155620](https://pubmed.ncbi.nlm.nih.gov/39155620/).
3. *Associations of insulin receptor and insulin receptor substrates genetic polymorphisms with PCOS* (2016). [PubMed: PMID 27098445](https://pubmed.ncbi.nlm.nih.gov/27098445/).
4. *Pathophysiologic Mechanisms of Insulin Secretion and Signaling-Related Genes in Etiology of PCOS* (2021). [PubMed: PMID 34949963](https://pubmed.ncbi.nlm.nih.gov/34949963/).
5. *Biomarkers in PCOS* (2023). [Full text](https://pmc.ncbi.nlm.nih.gov/articles/PMC10569288/).

These are selected starting references, not an exhaustive bibliography. Please consult the linked records for full bibliographic details and interpretation.

## Computational biology extension

A proposed computational research plan and a reproducible analysis starter have been added as separate documents. The analysis starter uses public GEO expression data and clearly distinguishes the available PCOS-versus-control comparison from the insulin-resistance subgroup question.

- [Computational research plan](docs/computational-research-plan.md)
- [Biomarker research matrix](docs/biomarker-research-matrix.md)
- [Literature review methodology](docs/research-methodology.md)
- [Computational analysis guide](analysis/README.md)
- [R analysis script](analysis/pcos_insulin_resistance_analysis.R)

**Status:** The R script is prepared but has not yet been executed. No computational results are claimed.

## Researcher

**Inaaya Fatima**  
B.Sc. Genetics and Biotechnology

**Research interests:** Computational biology, human genetics, molecular mechanisms of metabolic disorders, biomarker discovery and personalised health research.

---

*Academic project portfolio. Literature synthesis and proposed future directions are distinguished from completed experimental or computational work.*
