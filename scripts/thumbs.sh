#!/bin/sh
# Regenerate card thumbnails from figures produced by each project's own
# `make figures`. Usage: scripts/thumbs.sh [SRC]  (SRC defaults to the parent
# folder holding the project repos). Needs macOS `sips`.
set -eu
SRC=${1:-..}
OUT=assets/img/thumbs
MAX=1400
mkdir -p "$OUT"
MANIFEST="$OUT/MANIFEST.txt"
printf '# slug\trepo\tcommit\tsource\n' > "$MANIFEST"

# slug | repo (relative to SRC) | figure path inside the repo
while IFS='|' read -r slug repo fig; do
  [ -z "$slug" ] && continue
  in="$SRC/$repo/$fig"
  [ -f "$in" ] || { echo "missing: $repo/$fig" >&2; exit 1; }
  sips -s format png --resampleHeightWidthMax "$MAX" "$in" --out "$OUT/$slug.png" >/dev/null
  rev=$(git -C "$SRC/$repo" rev-parse --short HEAD 2>/dev/null || echo unknown)
  printf '%s\t%s\t%s\t%s\n' "$slug" "$repo" "$rev" "$fig" >> "$MANIFEST"
  echo "$slug <- $repo@$rev:$fig"
done <<'LIST'
cev-hedging|papers/cev-hedging|paper/generated/budget_map.pdf
etf-mm-inventory|papers/etf-mm-inventory|paper/generated/fig_policy.pdf
index-sv|papers/index-sv|paper/generated/volatility.pdf
phd-thesis|exactjd|generated/figures/skeleton_refinement.png
exactjd|exactjd|generated/figures/heston_race_refinement.png
optionpricing|optionpricing|reports/figures/boundary_cev.pdf
LIST
