# magmaflowR

I'll help you create comprehensive documentation and set up the GitHub repository.
Step 1: Create README.md for GitHub
Create ~/Desktop/magmaflowR/README.md:
markdown# magmaflowR

R package for seamless integration between R/Bioconductor differential expression analysis and MagmaFlow volcano plot visualization.

## Overview

`magmaflowR` provides a simple interface to export differential expression results from R (DESeq2, edgeR, limma, Seurat) and automatically launch MagmaFlow for interactive volcano plot exploration.

## Features

- One-line export and visualization from R
- Automatic column detection
- Cross-platform support (Windows, macOS, Linux)
- Compatible with DESeq2, edgeR, limma, and Seurat outputs
- Preserves all statistical information

## Installation

### Prerequisites

1. **Java Runtime Environment (JRE) 8 or higher**
   
   Check if Java is installed:
```r
   library(magmaflowR)
   check_java()
Install Java if needed:

macOS: brew install openjdk
Windows: Download from Oracle
Linux: sudo apt-get install default-jre


MagmaFlow Application
Download from: MagmaFlow Releases

Install magmaflowR
r# Install from GitHub
install.packages("devtools")
devtools::install_github("carlosbuss1/magmaflowR")

# Or install from source
install.packages("path/to/magmaflowR", repos = NULL, type = "source")
Quick Start
rlibrary(magmaflowR)

# 1. Set MagmaFlow path (one-time setup)
set_magmaflow_path("/Applications/MagmaFlow.app")  # macOS
# set_magmaflow_path("C:/Program Files/MagmaFlow/MagmaFlow.jar")  # Windows

# 2. Run your differential expression analysis
library(DESeq2)
dds <- DESeq(dds)
results <- results(dds)

# 3. Visualize - that's it!
export_and_visualize(results)
MagmaFlow will launch automatically with your volcano plot ready to explore.
Detailed Usage
With DESeq2
rlibrary(DESeq2)
library(magmaflowR)

# Standard DESeq2 workflow
dds <- DESeqDataSetFromMatrix(countData = counts,
                               colData = colData,
                               design = ~ condition)
dds <- DESeq(dds)
res <- results(dds, contrast = c("condition", "treated", "control"))

# Export and visualize
export_and_visualize(res)
With Seurat (single-cell)
rlibrary(Seurat)
library(magmaflowR)

# Find markers
markers <- FindMarkers(seurat_obj, 
                       ident.1 = "cluster1", 
                       ident.2 = "cluster2")

# Format for MagmaFlow
markers_formatted <- data.frame(
  gene = rownames(markers),
  logFC = markers$avg_log2FC,
  pvalue = markers$p_val,
  padj = markers$p_val_adj
)

# Visualize
export_and_visualize(markers_formatted)
With edgeR
rlibrary(edgeR)
library(magmaflowR)

# EdgeR workflow
dge <- DGEList(counts = counts, group = group)
dge <- calcNormFactors(dge)
design <- model.matrix(~group)
dge <- estimateDisp(dge, design)
fit <- glmFit(dge, design)
lrt <- glmLRT(fit)

# Get results
results <- topTags(lrt, n = Inf)$table
results$gene <- rownames(results)

# Format for MagmaFlow
results_formatted <- data.frame(
  gene = results$gene,
  logFC = results$logFC,
  pvalue = results$PValue,
  padj = results$FDR
)

export_and_visualize(results_formatted)
Custom data frames
r# Any data frame with these columns works:
my_data <- data.frame(
  gene = c("TP53", "BRCA1", "EGFR"),
  logFC = c(2.5, -1.8, 3.2),
  pvalue = c(0.001, 0.01, 0.0001),
  padj = c(0.01, 0.05, 0.001)
)

export_and_visualize(my_data)
Specify custom output location
r# Save CSV to specific location
export_and_visualize(results, 
                     output_file = "~/Desktop/my_results.csv")
Platform-Specific Notes
macOS
If using a .app bundle:
rset_magmaflow_path("/Applications/MagmaFlow.app")
If using JAR file:
rset_magmaflow_path("/path/to/MagmaFlow.jar")
Windows
r# For JAR file
set_magmaflow_path("C:/Program Files/MagmaFlow/MagmaFlow.jar")

# For executable
set_magmaflow_path("C:/Program Files/MagmaFlow/MagmaFlow.exe")
Linux
rset_magmaflow_path("/usr/local/bin/MagmaFlow.jar")
Troubleshooting
Java not found
rcheck_java()
If Java is not installed, follow the installation instructions for your platform.
MagmaFlow doesn't launch

Verify the path is correct:

r   get_magmaflow_path()

Check file permissions (Unix-like systems):

bash   chmod +x /path/to/MagmaFlow.jar

Try launching manually:

bash   java -jar /path/to/MagmaFlow.jar --volcano /path/to/exported.csv
Column detection errors
The auto-detection looks for these patterns (case-insensitive):

Gene: "gene", "symbol", "name"
LogFC: "logfc", "log2fc", "fold", "lfc"
P-value: "pval", "pvalue", "p.value"
Adjusted P: "padj", "p.adj", "fdr", "qvalue"

If auto-detection fails, MagmaFlow will show a dialog to manually select columns.
Functions

set_magmaflow_path(path) - Set MagmaFlow installation path
get_magmaflow_path() - Get current MagmaFlow path
check_java() - Verify Java installation
export_and_visualize(results, magmaflow_path, output_file) - Main function

Citation
If you use magmaflowR in your research, please cite:
Buss, C.E. (2025). MagmaFlow: An Interactive Volcano Plot Application.
DOI: 10.5281/zenodo.17011629
License
GPL-3
Author
Carlos E. Buss
Signal Transduction and Metabolism Laboratory
Université libre de Bruxelles (ULB)
Email: carlos.eduardo.buss@ulb.be
Links

MagmaFlow GitHub
MagmaFlow Zenodo
Lab Website


## Step 2: Create Tutorial Vignette

Create `~/Desktop/magmaflowR/vignettes/tutorial.Rmd`:
```rmd
---
title: "Getting Started with magmaflowR"
author: "Carlos E. Buss"
date: "`r Sys.Date()`"
output: rmarkdown::html_vignette
vignette: >
  %\VignetteIndexEntry{Getting Started with magmaflowR}
  %\VignetteEngine{knitr::rmarkdown}
  %\VignetteEncoding{UTF-8}
---

# Introduction

This tutorial demonstrates how to use `magmaflowR` to visualize differential expression results in MagmaFlow directly from R.

## Installation
```{r, eval=FALSE}
# Check Java
library(magmaflowR)
check_java()

# Set MagmaFlow path
set_magmaflow_path("/Applications/MagmaFlow.app")
Example 1: DESeq2 Workflow
library(DESeq2)
library(magmaflowR)

# Load example data
dds <- makeExampleDESeqDataSet(n=1000, m=6)
dds$condition <- factor(rep(c("A", "B"), each=3))

# Run DESeq2
dds <- DESeq(dds)
res <- results(dds)

# Visualize in MagmaFlow
export_and_visualize(res)
Example 2: Single-cell with Seurat
library(Seurat)
library(magmaflowR)

# Find markers between clusters
markers <- FindMarkers(pbmc, ident.1 = "CD4 T", ident.2 = "CD8 T")

# Format
markers_df <- data.frame(
  gene = rownames(markers),
  logFC = markers$avg_log2FC,
  pvalue = markers$p_val,
  padj = markers$p_val_adj
)

# Visualize
export_and_visualize(markers_df)
Example 3: Custom threshold exploration
# Export data
csv_file <- export_and_visualize(results, 
                                 output_file = "~/Desktop/my_results.csv")

# The CSV is saved - you can reload MagmaFlow anytime:
# File > Load CSV > my_results.csv
# Then adjust thresholds interactively in MagmaFlow
Troubleshooting
See README.md for common issues and solutions.

## Step 3: Set up GitHub Repository

In Terminal:
```bash
cd ~/Desktop/magmaflowR

# Initialize git
git init

# Create .gitignore
cat > .gitignore << 'EOF'
.Rproj.user
.Rhistory
.RData
.Ruserdata
*.o
*.so
*.dll
EOF

# Add files
git add .
git commit -m "Initial commit: magmaflowR package"

# Create repository on GitHub (you'll need to do this via web interface)
# Then connect:
git remote add origin https://github.com/carlosbuss1/magmaflowR.git
git branch -M main
git push -u origin main
Step 4: Create GitHub repository (web interface)

Go to https://github.com/new
Repository name: magmaflowR
Description: "R interface for MagmaFlow volcano plot visualization"
Public repository
Do NOT initialize with README (we already have one)
Click "Create repository"

Then push your code:
bashcd ~/Desktop/magmaflowR
git remote add origin https://github.com/carlosbuss1/magmaflowR.git
git branch -M main
git push -u origin main
The repository is now live and documented. Users can install with:
rdevtools::install_github("carlosbuss1/magmaflowR")
