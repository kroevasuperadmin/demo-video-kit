#!/bin/sh
# Usage: check-commits.sh <base-sha> <head-sha>
# Fails if any commit in base..head has AI attribution lines or a non-Faris author.
. "$(dirname "$0")/ai-attribution.sh"
status=0
for sha in $(git rev-list "$1..$2"); do
  author="$(git log -1 --format='%an <%ae>' "$sha")"
  if [ "$author" != "$FARIS_NAME <$FARIS_EMAIL>" ]; then
    echo "::error::$sha author is '$author', expected '$FARIS_NAME <$FARIS_EMAIL>'"
    status=1
  fi
  lines="$(git log -1 --format=%B "$sha" | grep -iE "$AI_LINE_RE" | tr "\n" " ")"
  if [ -n "$lines" ]; then
    echo "::error::$sha has AI attribution: $lines"
    status=1
  fi
done
[ "$status" -eq 0 ] && echo "No AI attribution found."
exit "$status"
