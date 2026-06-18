#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SOURCE="${TMPDIR:-/tmp}/mdn-content-sparse-update"

PATHS=(
  "files/en-us/web/html"
  "files/en-us/web/css"
  "files/en-us/web/javascript"
  "files/en-us/web/api"
  "files/en-us/web/http"
  "files/en-us/web/svg"
  "files/en-us/web/accessibility"
  "files/en-us/web/performance"
  "files/en-us/web/security"
  "files/en-us/learn_web_development"
)

rm -rf "$SOURCE"
git clone --depth 1 --filter=blob:none --sparse https://github.com/mdn/content.git "$SOURCE"
git -C "$SOURCE" sparse-checkout set "${PATHS[@]}"

rm -rf "$ROOT/files/en-us/web/html" \
  "$ROOT/files/en-us/web/css" \
  "$ROOT/files/en-us/web/javascript" \
  "$ROOT/files/en-us/web/api" \
  "$ROOT/files/en-us/web/http" \
  "$ROOT/files/en-us/web/svg" \
  "$ROOT/files/en-us/web/accessibility" \
  "$ROOT/files/en-us/web/performance" \
  "$ROOT/files/en-us/web/security" \
  "$ROOT/files/en-us/learn_web_development"

mkdir -p "$ROOT/files/en-us/web" "$ROOT/files/en-us"
for path in "${PATHS[@]}"; do
  parent="$(dirname "$path")"
  mkdir -p "$ROOT/$parent"
  cp -a "$SOURCE/$path" "$ROOT/$parent/"
done

cp "$SOURCE/LICENSE.md" "$ROOT/MDN-LICENSE.md"
git -C "$SOURCE" rev-parse HEAD > "$ROOT/SOURCE_COMMIT.txt"

echo "Updated from mdn/content commit $(cat "$ROOT/SOURCE_COMMIT.txt")"
echo "Markdown files: $(find "$ROOT/files/en-us" -type f -name '*.md' | wc -l)"
