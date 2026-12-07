#!/usr/bin/env bash
# Downloads the UJIIndoorLoc training set (Torres-Sospedra et al., IPIN 2014) from the
# UCI Machine Learning Repository into data/indoor_localization/TrainingData.csv and
# checks it. The other three datasets are committed.
set -euo pipefail
cd "$(dirname "$0")/indoor_localization"
SHA=45ca0128bd12019c976bb4793e407c979c82995d7a5940ab7288620247905168
if [ -f TrainingData.csv ] && shasum -a 256 TrainingData.csv | grep -q "^$SHA"; then
  echo "ok          indoor_localization/TrainingData.csv"; exit 0
fi
tmp=$(mktemp -d)
curl -sSL -o "$tmp/uji.zip" https://archive.ics.uci.edu/static/public/310/ujiindoorloc.zip
unzip -q -o "$tmp/uji.zip" UJIndoorLoc/trainingData.csv -d "$tmp"
mv "$tmp/UJIndoorLoc/trainingData.csv" TrainingData.csv
rm -rf "$tmp"
shasum -a 256 TrainingData.csv | grep -q "^$SHA" || { echo "checksum mismatch: indoor_localization/TrainingData.csv"; exit 1; }
echo "downloaded  indoor_localization/TrainingData.csv"
