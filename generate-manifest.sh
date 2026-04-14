#!/bin/bash
# generate-manifest.sh — Run from the repo root

NAME="Mental Health PLACEHOLDER_NAME Brain Health"
DESC="Evidence-based information on anxiety, depression, PTSD, TBI, cognitive health, "

echo "{"
echo "  \"version\": 1,"
echo "  \"name\": \"$NAME\","
echo "  \"description\": \"$DESC\","
echo "  \"files\": ["

first=true
find . -path '*/sources/*.md' -type f | sort | while read -r file; do
  path="${file#./}"
  hash=$(shasum -a 256 "$file" | cut -d' ' -f1)
  if [ "$first" = true ]; then
    first=false
  else
    echo ","
  fi
  printf '    {"path": "%s", "sha256": "%s"}' "$path" "$hash"
done

echo ""
echo "  ]"
echo "}"
