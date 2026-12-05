#!/usr/bin/env bash
# Price History of Any Product ID – cURL example
# Usage: PRICEBELL_API_KEY=your-key bash product_history.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://www.pricebell.dev/api/v1/history" \
  -H "Authorization: Bearer ${PRICEBELL_API_KEY}" \
  --data-urlencode google_product_id=6883422599141817139 \
  --data-urlencode marketplace=us \
  --data-urlencode days=90
