#!/usr/bin/env bash
# Poland New Companies - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~poland-new-companies"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New companies in Warsaw this week (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "registeredWithinDays": 7,
    "cities": [
      "Warszawa"
    ],
    "maxResults": 200
  }'

# 2. New IT companies (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "registeredWithinDays": 7,
    "keywords": [
      "oprogramowanie"
    ],
    "maxResults": 100
  }'

# 3. Yesterday and today (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "registeredWithinDays": 2,
    "maxResults": 500
  }'
