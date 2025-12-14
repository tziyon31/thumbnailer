#!/usr/bin/env bash
set -euo pipefail
shopt -s nullglob

TN_SIZE="${TN_SIZE:-150}"

files=(/pics/*)

if [ ${#files[@]} -eq 0 ]; then
  exit 0
fi

exec java -cp "/opt/thumbnailer/app.jar:/opt/thumbnailer/lib/*" \
  com.develeap.thumbnailer.Main \
  --size "${TN_SIZE}" \
  "${files[@]}"

