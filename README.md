# False perfection in exoplanet habitability classification

[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/YOUR-GITHUB-USERNAME/habitability-leakage-audit/blob/main/habitability_leakage_audit_colab.ipynb)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25290507.svg)](https://doi.org/10.5281/zenodo.25290507)

Code, results and paper for **"False Perfection in Exoplanet Habitability Classification: A Circularity Audit of Machine-Learning Studies on NASA Kepler and TESS Catalogs"** by Muhammad Haroon Habib (COMSATS University Islamabad, Wah Campus), 2026.

Paper: [`paper/False_perfection_exoplanet_habitability_Habib_2026.pdf`](paper/False_perfection_exoplanet_habitability_Habib_2026.pdf) · DOI: [10.5281/zenodo.25290507](https://doi.org/10.5281/zenodo.25290507)

## What the paper shows

Machine-learning classifiers of exoplanet habitability often report near-perfect scores. On NASA transit catalogues these scores largely come from *derivational leakage*: the habitable label is a threshold on quantities that the catalogue computes from other columns by fixed formulas, so dropping the label columns does not remove the label.

On 4,612 Kepler candidates from the NASA Exoplanet Archive (59 labelled habitable):

| Result | Value |
| --- | --- |
| Formula with no fitted parameters, given all other KOI columns | recovers all 59 positives, 0 false positives |
| Tuned LightGBM on the same columns | F1 0.71 |
| Formula with one fitted constant, on the published inputs | macro-F1 0.97 (equals the earlier published score) |
| LightGBM once transit depth and insolation are withheld | F1 0.33 |
| Agreement of the label with itself under catalogue uncertainties | F1 0.69 |
| Kepler-trained LightGBM on TESS candidates vs one-constant formula | F1 0.53 vs 0.95 |

## Repository structure

| Path | Contents |
| --- | --- |
| `habitability_leakage_audit_colab.ipynb` | Self-contained notebook: downloads the data and reproduces every number and figure |
| `scripts/common.py` | Sample, label and the physics formulas |
| `scripts/exp_ladder.py` | Proxy recoverability, physics rules vs LightGBM, information ladder |
| `scripts/exp_labels.py` | Label stability, cross-table comparison, Kepler to TESS transfer |
| `scripts/exp_extra.py` | SHAP rankings, one-constant formula on TESS |
| `results/` | Outputs of the run reported in the paper |
| `paper/` | The paper (PDF) |
| `fetch_data.sh` | Downloads the four NASA Exoplanet Archive tables into `data/` |

## How to reproduce

**Google Colab (easiest):** click the *Open in Colab* badge above and choose Runtime → Run all.

**Locally:**

```bash
pip install -r requirements.txt
bash fetch_data.sh          # downloads the NASA tables into data/
cd scripts
python exp_ladder.py
python exp_labels.py
python exp_extra.py
```

The NASA Exoplanet Archive updates its tables over time, so a fresh download can give slightly different counts. The exact data snapshot used in the paper (downloaded 2026-12-16, 11:37 UTC) is included in the paper's Zenodo record: https://doi.org/10.5281/zenodo.25290507

## Data

| Table | Archive name | DOI |
| --- | --- | --- |
| Kepler Objects of Interest, cumulative | `cumulative` | [10.26133/NEA4](https://doi.org/10.26133/NEA4) |
| Kepler Objects of Interest, Q1–Q17 DR25 | `q1_q17_dr25_koi` | [10.26133/NEA5](https://doi.org/10.26133/NEA5) |
| Planetary Systems Composite Parameters | `pscomppars` | [10.26133/NEA13](https://doi.org/10.26133/NEA13) |
| TESS Objects of Interest | `toi` | — |

This research has made use of the NASA Exoplanet Archive, which is operated by the California Institute of Technology, under contract with the National Aeronautics and Space Administration under the Exoplanet Exploration Program.

## How to cite

```bibtex
@misc{habib2026falseperfection,
  author    = {Habib, Muhammad Haroon},
  title     = {False Perfection in Exoplanet Habitability Classification: A Circularity Audit of Machine-Learning Studies on NASA Kepler and TESS Catalogs},
  year      = {2026},
  publisher = {Zenodo},
  note      = {Preprint},
  doi       = {10.5281/zenodo.25290507},
  url       = {https://doi.org/10.5281/zenodo.25290507}
}
```

## License

Code: MIT (see `LICENSE`). Paper and results: CC BY 4.0.
