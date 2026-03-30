#!/bin/bash
#SBATCH --job-name=scenicplus_TP_dada
#SBATCH --output=logs/scenicplus_%j.out
#SBATCH --error=logs/scenicplus_%j.err
#SBATCH --time=24:00:00
#SBATCH --cpus-per-task=8
#SBATCH --mem=128G
#SBATCH --partition=main
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=hc1063@rutgers.edu

source ~/.bashrc
conda activate scenic_clean_rebuild_v2

cd /scratch/hc1063/TP_data_scenicplus/
mkdir -p logs

# unlock just in case
snakemake --unlock -s scplus_pipeline/Snakemake/workflow/Snakefile \
  --configfile scplus_pipeline/Snakemake/config/config.yaml || true

# run pipeline
snakemake -s scplus_pipeline/Snakemake/workflow/Snakefile \
  --configfile scplus_pipeline/Snakemake/config/config.yaml \
  --cores 8 \
  --latency-wait 60 \
  --rerun-incomplete

