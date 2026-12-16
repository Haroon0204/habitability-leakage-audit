#!/usr/bin/env bash
# Download the four NASA Exoplanet Archive tables used in the paper via the TAP service.
# The KOI and TOI tables are updated over time; results may differ slightly from the
# paper, whose data were downloaded on 2026-12-16 at 11:37 UTC.
set -euo pipefail
cd "$(dirname "$0")/data"
B="https://exoplanetarchive.ipac.caltech.edu/TAP/sync"
date -u +"%Y-%m-%dT%H:%M:%SZ" > download_time_utc.txt
curl -s -G "$B" --data-urlencode "query=select * from cumulative" --data-urlencode "format=csv" -o cumulative.csv
curl -s -G "$B" --data-urlencode "query=select * from q1_q17_dr25_koi" --data-urlencode "format=csv" -o dr25_koi.csv
curl -s -G "$B" --data-urlencode "query=select * from pscomppars where disc_facility like '%Kepler%'" --data-urlencode "format=csv" -o pscomppars_kepler.csv
curl -s -G "$B" --data-urlencode "query=select * from toi" --data-urlencode "format=csv" -o toi.csv
wc -l *.csv
