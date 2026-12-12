#!/usr/bin/env bash
set -euo pipefail

./steam/gracze.sh > odprawa.txt
./steam/nowosci.sh >> odprawa.txt
./steam/opinie.sh >> odprawa.txt
