#!/usr/bin/env bash
# IsThereAnyDeal Deal API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./deal.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/isthereanydeal/deal" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=portal
