#!/bin/bash
#SBATCH --job-name=scenicplus-modeldselection
#SBATCH --output=logs/scenicplus-modeldselection_%j.out
#SBATCH --error=logs/scenicplus-modeldselection_%j.err
#SBATCH --time=24:00:00
#SBATCH --cpus-per-task=8
#SBATCH --mem=128G
#SBATCH --partition=main
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=hc1063@rutgers.edu


# Load your environment
source ~/.bashrc
conda activate scenic_clean_rebuild_v2

# Move to your working directory
cd /scratch/hc1063/TP_data_scenicplus/

# Run the script
python  model_selection.py
