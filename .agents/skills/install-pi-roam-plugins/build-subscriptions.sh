#!/bin/sh
# Build a folder that Pi Roam accepts for rcarmo.subscriptions.
# The plugin imports ../../shared, and Pi Roam refuses files outside the plugin folder.
# Usage: build-subscriptions.sh <clone of rcarmo/pi-roam-plugins> <new folder>
set -eu
src=$1 out=$2
[ ! -e "$out" ] || { echo "$out exists" >&2; exit 1; }
cp -r "$src/plugins/subscriptions" "$out"
mkdir "$out/shared"
for s in dom-observer loading-status pane-close pane-read-cache rail-slot send-to-agent; do
	cp -r "$src/shared/$s" "$out/shared/"
done
rm -rf "$out"/test "$out"/shared/*/test "$out"/shared/*/preview "$out"/shared/*/*.test.ts
cp "$src/LICENSE" "$out/"
grep -rl '\.\./\.\./shared/' "$out" | xargs sed -i.bak 's#\.\./\.\./shared/#./shared/#g'
find "$out" -name '*.bak' -delete
patch -d "$out" -p1 -s < "$(dirname "$0")/api-cost.patch"
