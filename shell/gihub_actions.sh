#!/bin/bash

TAG=$(  curl -s -L \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer ${GITHUB_TOKEN}" \
  -H "X-GitHub-Api-Version: 2026-03-10" \
  https://api.github.com/repos/mhzawadi/foxess-mqtt/releases/latest | grep tag_name | awk -F'"' '{print $4}')
echo "main update"
curl -s --request POST \
  --url "https://api.github.com/repos/mhzawadi/foxess-mqtt/dispatches" \
  --header "authorization: Bearer ${GITHUB_TOKEN}" \
  --data '{"event_type": "php_update"}'
echo "tag update ${TAG}"
curl -s --request POST \
  --url "https://api.github.com/repos/mhzawadi/foxess-mqtt/dispatches" \
  --header "authorization: Bearer ${GITHUB_TOKEN}" \
  --data "{\"event_type\": \"php_update_version\", \"client_payload\": {\"tag\": \"${TAG}\"}}"
