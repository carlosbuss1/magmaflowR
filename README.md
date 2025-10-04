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
  <img src="magmaflowR.jpg" alt="magmaflowR visualization" width="800"/>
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

#### Step 1: Install the `remotes` package

Open RStudio console and run:
```r
install.packages("remotes")
