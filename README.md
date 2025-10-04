<h1 align="center">magmaflowR</h1>

<p align="center">
  <strong>Seamless R Integration for MagmaFlow Volcano Plot Visualization</strong>
</p>

<p align="center">
  <a href="https://github.com/carlosbuss1/magmaflowR/releases">
    <img src="https://img.shields.io/github/v/release/carlosbuss1/magmaflowR?style=flat-square" alt="GitHub release">
  </a>
  <a href="https://github.com/carlosbuss1/magmaflowR/blob/main/LICENSE">
    <img src="https://img.shields.io/badge/license-GPL--3-blue.svg?style=flat-square" alt="License">
  </a>
  <a href="https://doi.org/10.5281/zenodo.17011629">
    <img src="https://img.shields.io/badge/DOI-10.5281%2Fzenodo.17011629-blue.svg?style=flat-square" alt="DOI">
  </a>
</p>

<p align="center">
  <img src="magmaflowR.jpg" alt="magmaflowR visualization" width="1000"/>
</p>

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Installation](#installation)
- [Quick Start](#quick-start)
- [Usage Examples](#usage-examples)
- [Platform Configuration](#platform-configuration)
- [Troubleshooting](#troubleshooting)
- [API Reference](#api-reference)
- [Citation](#citation)
- [Contributing](#contributing)
- [License](#license)
- [Author](#author)

---

## Overview

`magmaflowR` bridges the gap between R-based differential expression analysis and interactive volcano plot visualization. With a single function call, export your DESeq2, edgeR, limma, or Seurat results and launch MagmaFlow for rich, interactive exploration of your data.

**Why magmaflowR?**

- 🚀 **One-line visualization**: From R results to interactive plot in seconds
- 🎯 **Smart column detection**: Automatically recognizes common column patterns
- 🔄 **Fallback dialog**: Manual column mapping when auto-detection fails
- 🌍 **Cross-platform**: Windows, macOS, and Linux support
- 🧬 **Multi-tool compatible**: Works with DESeq2, edgeR, limma, Seurat, and custom data frames

---

## Features

| Feature | Description |
|---------|-------------|
| **Automatic Export** | Converts R objects to MagmaFlow-compatible CSV format |
| **Smart Detection** | Auto-detects gene, logFC, p-value, and adjusted p-value columns |
| **Auto-Launch** | Opens MagmaFlow automatically with your data loaded |
| **Column Mapping Dialog** | Manual selection interface when auto-detection fails |
| **Cross-Platform** | Supports .app bundles (macOS), .jar files, and executables |
| **DESeq2 Native** | Direct support for DESeqResults objects |
| **Seurat Compatible** | Works with FindMarkers output |
| **Custom Data Frames** | Use any data frame with appropriate columns |

---

## Installation

### Prerequisites

Before installing `magmaflowR`, ensure you have:

1. **R version 4.0 or higher**
2. **Java Runtime Environment (JRE 8+)** - Required to run MagmaFlow
3. **MagmaFlow Application** - Download from [MagmaFlow Releases](https://github.com/carlosbuss1/MagmaFlow/releases)

### Install from GitHub

**Step 1: Install remotes package**
```r
install.packages("remotes")

**Step 2: Install magmaflowR**
```r
rremotes::install_github("carlosbuss1/magmaflowR")

**Step 3: Load the package**
```r
rlibrary(magmaflowR)

**Step 4: Verify Java**
rcheck_java()

---

If Java is not installed:

Windows/Linux: https://www.oracle.com/java/technologies/downloads/
macOS: brew install openjdk

**Step 5: Configure MagmaFlow path**
r# Windows
set_magmaflow_path("C:/Program Files/MagmaFlow/MagmaFlow.exe")

# macOS
set_magmaflow_path("/Applications/MagmaFlow.app")

# Linux
set_magmaflow_path("/usr/local/bin/MagmaFlow.jar")

---

**Quick Start**
rlibrary(magmaflowR)
library(DESeq2)

# Configure MagmaFlow once
set_magmaflow_path("/Applications/MagmaFlow.app")

# Run DESeq2
dds <- DESeq(dds)
results <- results(dds)

# Launch MagmaFlow
mag_landragem(results)

**Usage Examples**
DESeq2 Complete Workflow
rlibrary(DESeq2)
library(magmaflowR)

# Create example dataset
dds <- makeExampleDESeqDataSet(n = 1000, m = 6)
dds$condition <- factor(rep(c("control", "treated"), each = 3))
design(dds) <- ~ condition

# Run DESeq2
dds <- DESeq(dds)
res <- results(dds)

# Visualize
mag_landragem(res)
Seurat Single-Cell
rlibrary(Seurat)
library(magmaflowR)

markers <- FindMarkers(seurat_obj, ident.1 = "cluster1", ident.2 = "cluster2")

markers_formatted <- data.frame(
  gene = rownames(markers),
  logFC = markers$avg_log2FC,
  pvalue = markers$p_val,
  padj = markers$p_val_adj
)

mag_landragem(markers_formatted)
edgeR Analysis
rlibrary(edgeR)
library(magmaflowR)

dge <- DGEList(counts = counts, group = group)
dge <- calcNormFactors(dge)
design <- model.matrix(~group)
dge <- estimateDisp(dge, design)
fit <- glmFit(dge, design)
lrt <- glmLRT(fit, coef = 2)

results <- topTags(lrt, n = Inf)$table
results_formatted <- data.frame(
  gene = rownames(results),
  logFC = results$logFC,
  pvalue = results$PValue,
  padj = results$FDR
)

mag_landragem(results_formatted)
Custom Data
rcustom_data <- data.frame(
  gene = c("TP53", "BRCA1", "EGFR"),
  logFC = c(2.5, -1.8, 3.2),
  pvalue = c(0.001, 0.01, 0.0001),
  padj = c(0.01, 0.05, 0.001)
)

mag_landragem(custom_data)

**Platform Configuration**
Windows
rset_magmaflow_path("C:/Program Files/MagmaFlow/MagmaFlow.jar")
macOS
rset_magmaflow_path("/Applications/MagmaFlow.app")
Linux
rset_magmaflow_path("/usr/local/bin/MagmaFlow.jar")

---

**Troubleshooting**
Java Not Found
rcheck_java()
# Install from: https://www.oracle.com/java/technologies/downloads/
MagmaFlow Won't Launch
r# Verify path
get_magmaflow_path()
file.exists(get_magmaflow_path())
Column Detection Fails
Use correct column names:
rdata <- data.frame(
  gene = ...,      # Gene names
  logFC = ...,     # Log2 fold change
  pvalue = ...,    # P-values (NOT "pval")
  padj = ...       # Adjusted p-values
)

**API Reference**
mag_landragem()
rmag_landragem(results, magmaflow_path, output_file)
Main function to export and launch MagmaFlow.
export_and_visualize()
Legacy alias for mag_landragem().
set_magmaflow_path()
rset_magmaflow_path(path)
Configure MagmaFlow location.
get_magmaflow_path()
rget_magmaflow_path()
Get current MagmaFlow path.
check_java()
rcheck_java()
Verify Java installation.

---

**Citation**
bibtex@software{buss2025magmaflow,
  author = {Buss, Carlos E.},
  title = {MagmaFlow: An Interactive Volcano Plot Application},
  year = {2025},
  doi = {10.5281/zenodo.17011629}
}

**Contributing**
Issues and pull requests welcome at https://github.com/carlosbuss1/magmaflowR

---

**License
GPL-3

---

**Author
Carlos E. Buss, PhD
Bioinformatics Researcher
Signal Transduction and Metabolism Laboratory
Université libre de Bruxelles (ULB)
Brussels, Belgium
Email: carlos.eduardo.buss@ulb.be
Web: www.stmlaboratory.com
GitHub: @carlosbuss1

---

**Links

MagmaFlow Application
MagmaFlow Zenodo
Lab Website
#
#
#

#
#
#

##
##
#
#
#
# magmaflowR

<p align="center">
  <strong>Seamless R Integration for MagmaFlow Volcano Plot Visualization</strong>
</p>

<p align="center">
  <a href="https://github.com/carlosbuss1/magmaflowR/releases">
    <img src="https://img.shields.io/github/v/release/carlosbuss1/magmaflowR?style=flat-square" alt="GitHub release">
  </a>
  <a href="https://github.com/carlosbuss1/magmaflowR/blob/main/LICENSE">
    <img src="https://img.shields.io/badge/license-GPL--3-blue.svg?style=flat-square" alt="License">
  </a>
  <a href="https://doi.org/10.5281/zenodo.17011629">
    <img src="https://img.shields.io/badge/DOI-10.5281%2Fzenodo.17011629-blue.svg?style=flat-square" alt="DOI">
  </a>
</p>

<p align="center">
  <img src="magmaflowR.jpg" alt="magmaflowR visualization" width="1000"/>
</p>

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Installation](#installation)
- [Quick Start](#quick-start)
- [Usage Examples](#usage-examples)
- [Platform Configuration](#platform-configuration)
- [Troubleshooting](#troubleshooting)
- [API Reference](#api-reference)
- [Citation](#citation)
- [Contributing](#contributing)
- [License](#license)
- [Author](#author)

---

## Overview

`magmaflowR` bridges the gap between R-based differential expression analysis and interactive volcano plot visualization. With a single function call, export your DESeq2, edgeR, limma, or Seurat results and launch MagmaFlow for rich, interactive exploration of your data.

**Why magmaflowR?**

- 🚀 **One-line visualization**: From R results to interactive plot in seconds
- 🎯 **Smart column detection**: Automatically recognizes common column patterns
- 🔄 **Fallback dialog**: Manual column mapping when auto-detection fails
- 🌍 **Cross-platform**: Windows, macOS, and Linux support
- 🧬 **Multi-tool compatible**: Works with DESeq2, edgeR, limma, Seurat, and custom data frames

---

## Features

| Feature | Description |
|---------|-------------|
| **Automatic Export** | Converts R objects to MagmaFlow-compatible CSV format |
| **Smart Detection** | Auto-detects gene, logFC, p-value, and adjusted p-value columns |
| **Auto-Launch** | Opens MagmaFlow automatically with your data loaded |
| **Column Mapping Dialog** | Manual selection interface when auto-detection fails |
| **Cross-Platform** | Supports .app bundles (macOS), .jar files, and executables |
| **DESeq2 Native** | Direct support for DESeqResults objects |
| **Seurat Compatible** | Works with FindMarkers output |
| **Custom Data Frames** | Use any data frame with appropriate columns |

---

## Installation

### Prerequisites

Before installing `magmaflowR`, ensure you have:

1. **R version 4.0 or higher**
2. **Java Runtime Environment (JRE 8+)** - Required to run MagmaFlow
3. **MagmaFlow Application** - Download from [MagmaFlow Releases](https://github.com/carlosbuss1/MagmaFlow/releases)

### Install from GitHub

**Step 1: Install remotes package**
```r
install.packages("remotes")
```

**Step 2: Install magmaflowR**
```r
remotes::install_github("carlosbuss1/magmaflowR")
```

**Step 3: Load the package**
```r
library(magmaflowR)
```

**Step 4: Verify Java**
```r
check_java()
```

If Java is not installed:
- **Windows/Linux**: https://www.oracle.com/java/technologies/downloads/
- **macOS**: `brew install openjdk`

**Step 5: Configure MagmaFlow path**
```r
# Windows
set_magmaflow_path("C:/Program Files/MagmaFlow/MagmaFlow.exe")

# macOS
set_magmaflow_path("/Applications/MagmaFlow.app")

# Linux
set_magmaflow_path("/usr/local/bin/MagmaFlow.jar")
```

---

## Quick Start

```r
library(magmaflowR)
library(DESeq2)

# Configure MagmaFlow once
set_magmaflow_path("/Applications/MagmaFlow.app")

# Run DESeq2
dds <- DESeq(dds)
results <- results(dds)

# Launch MagmaFlow
mag_landragem(results)
```

---

## Usage Examples

### DESeq2 Complete Workflow

```r
library(DESeq2)
library(magmaflowR)

# Create example dataset
dds <- makeExampleDESeqDataSet(n = 1000, m = 6)
dds$condition <- factor(rep(c("control", "treated"), each = 3))
design(dds) <- ~ condition

# Run DESeq2
dds <- DESeq(dds)
res <- results(dds)

# Visualize
mag_landragem(res)
```

### Seurat Single-Cell

```r
library(Seurat)
library(magmaflowR)

markers <- FindMarkers(seurat_obj, ident.1 = "cluster1", ident.2 = "cluster2")

markers_formatted <- data.frame(
  gene = rownames(markers),
  logFC = markers$avg_log2FC,
  pvalue = markers$p_val,
  padj = markers$p_val_adj
)

mag_landragem(markers_formatted)
```

### edgeR Analysis

```r
library(edgeR)
library(magmaflowR)

dge <- DGEList(counts = counts, group = group)
dge <- calcNormFactors(dge)
design <- model.matrix(~group)
dge <- estimateDisp(dge, design)
fit <- glmFit(dge, design)
lrt <- glmLRT(fit, coef = 2)

results <- topTags(lrt, n = Inf)$table
results_formatted <- data.frame(
  gene = rownames(results),
  logFC = results$logFC,
  pvalue = results$PValue,
  padj = results$FDR
)

mag_landragem(results_formatted)
```

### Custom Data

```r
custom_data <- data.frame(
  gene = c("TP53", "BRCA1", "EGFR"),
  logFC = c(2.5, -1.8, 3.2),
  pvalue = c(0.001, 0.01, 0.0001),
  padj = c(0.01, 0.05, 0.001)
)

mag_landragem(custom_data)
```

---

## Platform Configuration

### Windows
```r
set_magmaflow_path("C:/Program Files/MagmaFlow/MagmaFlow.jar")
```

### macOS
```r
set_magmaflow_path("/Applications/MagmaFlow.app")
```

### Linux
```r
set_magmaflow_path("/usr/local/bin/MagmaFlow.jar")
```

---

## Troubleshooting

### Java Not Found
```r
check_java()
# Install from: https://www.oracle.com/java/technologies/downloads/
```

### MagmaFlow Won't Launch
```r
# Verify path
get_magmaflow_path()
file.exists(get_magmaflow_path())
```

### Column Detection Fails
Use correct column names:
```r
data <- data.frame(
  gene = ...,      # Gene names
  logFC = ...,     # Log2 fold change
  pvalue = ...,    # P-values (NOT "pval")
  padj = ...       # Adjusted p-values
)
```

---

## API Reference

### `mag_landragem()`
```r
mag_landragem(results, magmaflow_path, output_file)
```
Main function to export and launch MagmaFlow.

### `export_and_visualize()`
Legacy alias for `mag_landragem()`.

### `set_magmaflow_path()`
```r
set_magmaflow_path(path)
```
Configure MagmaFlow location.

### `get_magmaflow_path()`
```r
get_magmaflow_path()
```
Get current MagmaFlow path.

### `check_java()`
```r
check_java()
```
Verify Java installation.

---

## Citation

```bibtex
@software{buss2025magmaflow,
  author = {Buss, Carlos E.},
  title = {MagmaFlow: An Interactive Volcano Plot Application},
  year = {2025},
  doi = {10.5281/zenodo.17011629}
}
```

---

## Contributing

Issues and pull requests welcome at https://github.com/carlosbuss1/magmaflowR

---

## License

GPL-3

---

## Author

**Carlos E. Buss, PhD**  
Bioinformatics Researcher  
Signal Transduction and Metabolism Laboratory  
Université libre de Bruxelles (ULB)  
Brussels, Belgium  

📧 Email: carlos.eduardo.buss@ulb.be  
🌐 Web: www.stmlaboratory.com  
💻 GitHub: @carlosbuss1  

---

## Links

- [MagmaFlow Application](https://github.com/carlosbuss1/MagmaFlow)
- [MagmaFlow Zenodo](https://doi.org/10.5281/zenodo.17011629)
- [Lab Website](https://www.stmlaboratory.com)
