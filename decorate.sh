#!/bin/bash
start_date="2016-01-01"
end_date="2026-07-13"

current="$start_date"
while [[ "$current" < "$end_date" ]]; do
  GIT_AUTHOR_DATE="${current}T10:00:00" \
  GIT_COMMITTER_DATE="${current}T10:00:00" \
  git commit --allow-empty -m "update $current"
  
  current=$(date -d "$current + 1 day" +%Y-%m-%d)
done