#!/bin/sh
# Keeps forge's notes short enough to be worth reading.
#
#   sh notes-check.sh [project folder]      default: the current folder
#
# Limits: FORGE.md 10 KB, its Handover section 120 words,
#         team/contract.md 5 KB, every other team/*.md 15 lines and 1.5 KB.
# Exit 0 = all short, 1 = something must be shortened, 2 = no FORGE.md here.

LC_ALL=C; export LC_ALL
dir=${1:-.}; bad=0
[ -f "$dir/FORGE.md" ] || { echo "No FORGE.md in $dir"; exit 2; }

size() { wc -c < "$1" | tr -d ' '; }
over() { echo "TOO LONG  $1"; bad=1; }

n=$(size "$dir/FORGE.md")
if [ "$n" -gt 10240 ]; then
  over "FORGE.md is $((n / 1024)) KB, limit 10. Biggest sections:"
  awk '/^## /{if(h)print n, h; h=$0; n=0} {n+=length($0)+1} END{if(h)print n, h}' "$dir/FORGE.md" |
    sort -rn | head -3 | sed 's/^/            /'
fi

if grep -q '^## Handover' "$dir/FORGE.md"; then
  w=$(awk '/^## Handover/{on=1; next} /^## /{on=0} on' "$dir/FORGE.md" | wc -w | tr -d ' ')
  [ "$w" -gt 120 ] && over "Handover is $w words, limit 120"
else
  over "FORGE.md has no '## Handover' section; add one at the top"
fi

for f in "$dir"/team/*.md; do
  [ -f "$f" ] || continue
  n=$(size "$f"); l=$(grep -c . "$f")
  if [ "$(basename "$f")" = contract.md ]; then
    [ "$n" -gt 5120 ] && over "team/contract.md is $((n / 1024)) KB, limit 5"
  elif [ "$n" -gt 1536 ] || [ "$l" -gt 15 ]; then
    over "team/$(basename "$f") has $l lines and $n bytes, limit 15 and 1536"
  fi
done

[ "$bad" = 0 ] && echo "Notes are short enough."
exit "$bad"
