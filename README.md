# Learning Minimal Volume Uncertainty Ellipsoids

Itai Alon, David Arnon, [Ami Wiesel](https://www.cs.huji.ac.il/~amiw/)

The Hebrew University of Jerusalem

**[Paper (arXiv)](https://arxiv.org/abs/2405.02441)** | **[Published version](https://doi.org/10.1109/LSP.2024.3398532)**

Official implementation of *Learning Minimal Volume Uncertainty Ellipsoids*
(IEEE Signal Processing Letters, 2024), which introduces LMVE.

## Abstract

We consider the problem of learning uncertainty regions for parameter estimation
problems. The regions are ellipsoids that minimize the average volumes subject to
a prescribed coverage probability. As expected, under the assumption of jointly
Gaussian data, we prove that the optimal ellipsoid is centered around the
conditional mean and shaped as the conditional covariance matrix. In more
practical cases, we propose a differentiable optimization approach for
approximately computing the optimal ellipsoids using a neural network with
proper calibration. Compared to existing methods, our network requires less
storage and less computations in inference time, leading to accurate yet smaller
ellipsoids. We demonstrate these advantages on four real-world localization
datasets.

## The method

The ellipsoids are centered at a multi-output SVR prediction `mu(x)`. A neural
network outputs their shape `C(x) = A(x)^T A(x)` (`src/models.py`). It is first
trained to imitate the nearest-neighbor ellipsoids of NLE with an MSE loss, then
on the average Mahalanobis distance plus `lambda` times the average volume
(`src/losses.py`), and finally rescaled on a calibration set to the prescribed
coverage (`calibrate` in `src/learners.py`). The baselines are the global
covariance (GE, `BaseLearner`) and the local covariances of the nearest neighbors
(NLE, `NearestNeighborsLearner`).

## Installation

```bash
git clone https://github.com/wiesel-lab/lmve.git
cd lmve
pip install -r requirements.txt
bash data/download_data.sh
```

Tested with Python 3.11 on macOS. The code needs pandas < 2 and numpy < 2.

## Reproducing the results

Each run splits a dataset into training (81%), calibration (9%) and test (10%)
sets with its seed, fits the SVR and the GE and NLE baselines, trains LMVE with
eight hyperparameter settings (learning rates and dropout), and scores every
method on the calibration and test sets, before and after calibration:

```bash
python experiments/compare.py -database enb -seed 0 -q 0.9
```

The paper averages 50 runs per dataset (seeds 0 to 49). Merge them with

```bash
python experiments/merge.py -file enb -total 50 -q 0.9
```

| Result in paper | Command |
|---|---|
| Table I, GE, NLE and LMVE (coverage and mean volume at 90%) | `compare.py` for each dataset and seed, then `merge.py` |

`compare.py` writes one table per run to `results/sub/<dataset>/<seed>.q.<q>.pd.pkl`
and caches the SVR residuals and the trained networks in `recovery/`, so an
interrupted run resumes. `merge.py` writes `results/<dataset>.q.<q>.pd.pkl`. In
these tables, Table I's methods are `Global` (GE), `NLE` and `LMVE.<setting>`;
the calibrated test rows have `data == 'Test'` and `cal_type == 'Global'`.
Each LMVE setting trains for up to 100,000 full-batch epochs and stops early when
the loss stops changing. All randomness is seeded.

**Not included in the original code:** the Copula baseline of Table I, the
ablations of Table IV, and the step from the merged tables to Table I (choosing
the LMVE setting on the calibration set and averaging over the 50 runs).

## Data

Four localization datasets, `ble_rssi`, `enb`, `indoor_localization` and
`residential_building`; see [data/README.md](data/README.md) for their sources.

## Repository structure

```
src/
  learners.py     GE, NLE and the trained network, with conformal calibration
  models.py       the network that outputs the ellipsoid shape
  losses.py       MSE initialization loss and the Mahalanobis-plus-volume loss
  data.py         loading, splitting and standardization
experiments/
  compare.py      one run: all methods on one dataset and seed
  merge.py        concatenates the runs of one dataset
data/             the four datasets and the download script
docs/             project page (served via GitHub Pages)
```

## Citation

If you find this work useful, please cite:

```bibtex
@article{alon2024learning,
  title   = {Learning Minimal Volume Uncertainty Ellipsoids},
  author  = {Alon, Itai and Arnon, David and Wiesel, Ami},
  journal = {IEEE Signal Processing Letters},
  volume  = {31},
  pages   = {1655--1659},
  year    = {2024},
  doi     = {10.1109/LSP.2024.3398532}
}
```

## License

This project is released under the MIT License. See [LICENSE](LICENSE).

*The code was written by Itai Alon. This repository follows the original code
release at [ItaiAlon/LMVE](https://github.com/ItaiAlon/LMVE).*
