#!/bin/sh
set -eu

jwt_secret_file=/run/secrets/api-gateway-jwt-secret
gps_token_file=/run/secrets/api-gateway-gps-token

if [ ! -s "$jwt_secret_file" ]; then
  echo "Required Swarm secret is missing or empty: api-gateway-jwt-secret" >&2
  exit 1
fi
if [ ! -s "$gps_token_file" ]; then
  echo "Required Swarm secret is missing or empty: api-gateway-gps-token" >&2
  exit 1
fi

export ACB_JWT_SECRET="$(cat "$jwt_secret_file")"
export GPS_INTERNAL_TOKEN="$(cat "$gps_token_file")"
exec node src/server.cluster.js
