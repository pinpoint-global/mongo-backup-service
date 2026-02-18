#!/bin/bash

DATE=$(date +%F-%H-%M)
FILE="/tmp/mongo-$DATE.archive.gz"

# Dump MongoDB from secondary replica for consistency
mongodump \
  --uri="$MONGO_URI" \
  --oplog \
  --archive="$FILE" \
  --gzip

# Upload to Cloudflare R2
aws s3 cp "$FILE" \
  s3://$R2_BUCKET/mongo/$DATE.archive.gz \
  --endpoint-url $R2_ENDPOINT

# Delete local backup
rm -f "$FILE"
