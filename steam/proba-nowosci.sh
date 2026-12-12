#!/usr/bin/env bash
set -euo pipefail

if [ "${PROBA_BLEDU:-false}" = "true" ]; then
    echo "Proba bledu pobierania nowosci." >&2
    exit 1
fi

./steam/nowosci.sh
