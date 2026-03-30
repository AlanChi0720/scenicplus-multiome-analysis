# SCENIC+ Multiome Analysis Pipeline

This repository contains my SCENIC+ multiomic analysis workflow for studying motor neuron development across multiple timepoints.

## Overview

This project integrates scRNA-seq and scATAC-seq data using SCENIC+ to investigate transcriptional regulation and chromatin accessibility dynamics during development.

The analysis was performed on the Rutgers Amarel High-Performance Computing (HPC) cluster.

## Workflow

The pipeline includes:

- RNA preprocessing
- cisTarget analysis
- SCENIC+ regulatory network inference
- Downstream analysis and visualization

## Structure

- `scplus_pipeline/` — Snakemake workflow for SCENIC+
- `run_scenicplus.sbatch` — SLURM job script for HPC execution
- `model_selection.py` — model selection and analysis scripts
- `*.ipynb` — exploratory and downstream analysis notebooks
- `scenic_clean_rebuild_v2.yml` — conda environment

## Notes

- Large datasets and intermediate outputs are not included in this repository.
- The pipeline is designed to run on an HPC environment (SLURM-based).

## Author

Hsuan-Ming Chi
