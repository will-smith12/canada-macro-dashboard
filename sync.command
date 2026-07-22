#!/bin/bash
# Refresh the bundled copies of the two dashboards from their source folders.
cd "$(dirname "$0")" || exit 1
EX=(--exclude 'node_modules' --exclude 'package-lock.json' --exclude 'package.json' --exclude '.git')
rsync -a --delete "${EX[@]}" "$HOME/housing-dashboard/" ./housing/ && echo "✓ housing/ synced from ~/housing-dashboard"
rsync -a --delete "${EX[@]}" "$HOME/bos-dashboard/"     ./bos/     && echo "✓ bos/ synced from ~/bos-dashboard"
echo "Done. Open index.html to view."
