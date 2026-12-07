# Data

Four localization datasets, each in its own folder with a `load.py` that returns
the inputs `X` and the two-dimensional targets `Y`. Three are committed. For the
fourth, run

```bash
bash data/download_data.sh
```

which downloads the UJIIndoorLoc training set from the UCI Machine Learning
Repository into `data/indoor_localization/TrainingData.csv` and checks its
SHA-256. `ValidationData.csv`, the UJIIndoorLoc validation set, is committed but
not used.

| Folder | Size | Inputs | Outputs | Source |
|---|---|---|---|---|
| `ble_rssi` | 1,420 | 13 | 2 | M. Mohammadi, A. Al-Fuqaha, M. Guizani and J.-S. Oh, "Semisupervised deep reinforcement learning in support of IoT and smart city services," IEEE Internet of Things Journal, 5(2):624-635, 2017 |
| `enb` | 768 | 8 | 2 | the Mulan multi-target benchmark: G. Tsoumakas, E. Spyromitros-Xioufis, J. Vilcek and I. Vlahavas, "Mulan: A Java library for multi-label learning," JMLR, 12:2411-2414, 2011 |
| `indoor_localization` | 19,937 | 519 | 2 | J. Torres-Sospedra et al., "UJIIndoorLoc: A new multi-building and multi-floor database for WLAN fingerprint-based indoor localization problems," IPIN 2014; [UCI](https://archive.ics.uci.edu/dataset/310/ujiindoorloc) |
| `residential_building` | 372 | 103 | 2 | M. H. Rafiei and H. Adeli, "A novel machine learning model for estimation of sale prices of real estate units," J. Constr. Eng. Manage., 142(2):04015066, 2016 |
