#!/bin/bash
# Deploy jakescalzo.me to Cloudflare Pages — no GitHub needed.
# Usage: ./deploy.sh   (run from anywhere)
set -e
cd "$(dirname "$0")"

STAGE=".deploy-stage"
rm -rf "$STAGE"
mkdir -p "$STAGE"

rsync -a \
  --exclude='.git' \
  --exclude="$STAGE" \
  --exclude='RageCore/index.wasm' \
  --exclude='NightmareBreakout/index.wasm' \
  --exclude='NightmareBreakout/NightmareBreakout.wasm' \
  ./ "$STAGE"/

npx wrangler pages deploy "$STAGE" --project-name=jakescalzo --commit-dirty=true
rm -rf "$STAGE"
