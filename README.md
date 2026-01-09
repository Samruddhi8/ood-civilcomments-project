<<<<<<< HEAD
# OOD Detection on CivilComments (Group 3 Project)

## Overview
Fine-tunes BERT on WILDS CivilComments for toxicity classification and evaluates OOD detection with MSP, ODIN, and Mahalanobis.

## Requirements
- Python 3.12
- Libraries: wilds, transformers, torch, numpy, scikit-learn, matplotlib, seaborn, tqdm (pip install them).
- Cluster: TU-BS GPU with Slurm/Apptainer.

## Files
- finetune_civilcomments.py: Fine-tuning script (train/val subsets, max_steps=20000).
- finetune_batch.sh: Slurm for training (48G mem, 35 min).
- ood_detection.py: OOD evaluation (full data, Mahalanobis on train).
- ood_batch.sh: Slurm for OOD (64G mem, 35 min).
- civil_bert_finetuned/: Not included (420 MB large)—re-train using finetune scripts.
- roc_*.png & metrics_bar.png: Plots (ROC curves, metrics bar).
- *.out: Logs (e.g., ood_561.out with results).
- slurm_env.log: Environment example (optional).

## How to Run
1. Download data: WILDS get_dataset('civilcomments', download=True).
2. Fine-tune: sbatch finetune_batch.sh (generates model).
3. Evaluate: sbatch ood_batch.sh (generates metrics/plots).

## Results (From ood_561.out)
| Method      | AUROC (95% CI)         | FPR@95 (95% CI)        |
|-------------|------------------------|------------------------|
| MSP        | 0.5012 (0.4982-0.5043) | 0.9501 (0.9476-0.9523) |
| ODIN       | 0.5013 (0.4984-0.5042) | 0.9503 (0.9478-0.9527) |
| Mahalanobis| 0.5001 (0.4970-0.5031) | 0.9515 (0.9489-0.9539) |

Analysis: Near-random due to subtle shifts; full data tightens CIs
=======
# ood-civilcomments-project
OOD Detection on WILDS CivilComments
>>>>>>> 86137437dbf05ab9d5d532dc0637df76ff4e8b9a
