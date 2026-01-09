#!/bin/bash
#SBATCH --job-name=OODCivil
#SBATCH --partition=iai
#SBATCH --account=student
#SBATCH --nodes=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=64G  # Increased for full data
#SBATCH --tasks=1
#SBATCH --threads=1
#SBATCH --time=00:35:00  # Increased for full run
#SBATCH --gres=shard:4
#SBATCH --verbose
#SBATCH --exclude=login
#SBATCH --output=ood_%j.out
#SBATCH --mail-user=s.bagalkot@tu-braunschweig.de
#SBATCH --mail-type=ALL

WORK=$HOME/AppT
BASE=/home/AppTainerImages
VENV=$WORK/myVenv

apptainer shell --nv --overlay ${WORK}/ubuntu_overlay12.img ${BASE}/ubuntu-cuda12.sif <<ENDE
source $VENV/bin/activate
python ~/code/ood_detection.py
ENDE
echo "OOD Job completed"
