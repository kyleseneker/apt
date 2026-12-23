#!/usr/bin/env bash
set -euo pipefail

DOCS="$(realpath "$1")"
SITE="$(realpath "$2")"
KEEP=(dists pool kyleseneker-apt.asc .nojekyll)

for path in "${KEEP[@]}"; do
  [ -e "$SITE/$path" ] || { echo "$SITE does not look like the published repository: no $path" >&2; exit 1; }
  [ ! -e "$DOCS/$path" ] || { echo "the docs would overwrite $path" >&2; exit 1; }
done

cd "$SITE"
git rm -rq --ignore-unmatch -- . "${KEEP[@]/#/:!}"
cp -R "$DOCS/." .
git add -A
if ! git diff --cached --quiet -- "${KEEP[@]}"; then
  echo "refusing to change the published packages" >&2
  exit 1
fi
