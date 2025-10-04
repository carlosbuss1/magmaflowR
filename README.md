# magmaflowR

R package for seamless integration between R/Bioconductor differential expression analysis and MagmaFlow volcano plot visualization.

## Overview

`magmaflowR` provides a simple interface to export differential expression results from R (DESeq2, edgeR, limma, Seurat) and automatically launch MagmaFlow for interactive volcano plot exploration.

## Features

- One-line export and visualization from R
- Automatic column detection with manual fallback
- Cross-platform support (Windows, macOS, Linux)
- Compatible with DESeq2, edgeR, limma, and Seurat outputs
- Preserves all statistical information

## Installation

### Prerequisites

**1. Java Runtime Environment (JRE) 8 or higher**

Check if Java is installed:
```r
library(magmaflowR)
check_java()
