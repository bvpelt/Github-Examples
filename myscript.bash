#!/bin/bash

source token.env

echo "token: $GITHUB_TOKEN"

curl -X POST \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer $GITHUB_TOKEN" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  -H "Content-Type: application/json" \
  -d '{
    "event_type": "webhook",
    "client_payload": {
      "key": "value"
    }
  }' \
  https://api.github.com/repos/bvpelt/Github-Examples/dispatches