#!/usr/bin/env bash

set -euo pipefail

if [ $# -ne 1 ]; then
  echo "usage: $0 <plotly.js version, e.g. 4.3.1>" >&2
  exit 1
fi

VERSION="$1"
BASE="https://raw.githubusercontent.com/plotly/plotly.js/v$VERSION"

cd "$(dirname "${BASH_SOURCE[0]}")/.."

rm -rf topojson
mkdir topojson

for scope in africa antarctica asia europe north-america oceania south-america usa world; do
  for resolution in 50 110; do
    name="${scope}_${resolution}m.json"
    curl -fsSL "$BASE/dist/topojson/$name" -o "topojson/$name"
  done
done

curl -fsSL "$BASE/LICENSE" -o LICENSE

npm pkg set version="$VERSION"
