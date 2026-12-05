#!/usr/bin/env bash
# Price History of a Tracked Product – cURL example
# Usage: PRICEBELL_API_KEY=your-key bash tracked_history.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://www.pricebell.dev/api/v1/products/8f0b3c7e-2a4d-4e51-9c1a-6d2f1b9e7a30" \
  -H "Authorization: Bearer ${PRICEBELL_API_KEY}" \
  --data-urlencode days=90
