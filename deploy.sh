#!/usr/bin/env bash
# Deploy the app to a private S3 bucket served through CloudFront.
#
# Settings come from the environment or from a local .deploy.env file (not committed):
#   BUCKET=my-bucket-name
#   REGION=eu-central-1
#   DIST_ID=E1234567890ABC   # optional: CloudFront distribution to invalidate
#
# Usage: ./deploy.sh   (needs the AWS CLI signed in)
set -euo pipefail
cd "$(dirname "$0")"
[ -f .deploy.env ] && . ./.deploy.env

: "${BUCKET:?Set BUCKET, for example in .deploy.env}"
REGION="${REGION:-us-east-1}"
DIST_ID="${DIST_ID:-}"

# The page, manifest and service worker always revalidate, so updates show up right away.
for f in index.html sw.js manifest.webmanifest; do
  case "$f" in
    *.html) type="text/html; charset=utf-8" ;;
    *.js) type="text/javascript; charset=utf-8" ;;
    *.webmanifest) type="application/manifest+json" ;;
  esac
  aws s3 cp "$f" "s3://$BUCKET/$f" --region "$REGION" \
    --content-type "$type" --cache-control "no-cache, max-age=0, must-revalidate"
done

# Icons are cached for a week.
for f in icon-180.png icon-192.png icon-512.png; do
  aws s3 cp "$f" "s3://$BUCKET/$f" --region "$REGION" \
    --content-type "image/png" --cache-control "public, max-age=604800"
done

if [ -n "$DIST_ID" ]; then
  aws cloudfront create-invalidation --distribution-id "$DIST_ID" --paths "/*" \
    --query "Invalidation.Id" --output text
fi
echo "Deployed to s3://$BUCKET"
