#!/usr/bin/env bash
# Update this skill folder in place from GitHub.
# Usage: update.sh <skill-dir> [ref]
#   <skill-dir>  the installed skill folder (the one containing SKILL.md)
#   [ref]        git branch or tag to install from (default: main)
# Keeps one backup outside any skills folder (so it is never loaded as a second skill):
#   ${XDG_CACHE_HOME:-~/.cache}/sumit-skill-backup/<skill>
set -euo pipefail

REPO="yefraim85/SUMIT-Books"
SKILL="sumit-books"

DEST="${1:?usage: update.sh <skill-dir> [ref]}"
REF="${2:-main}"

DEST="$(cd "$DEST" && pwd)"
[ "$(basename "$DEST")" = "$SKILL" ] || { echo "refusing: $DEST is not a '$SKILL' skill folder" >&2; exit 2; }
[ -f "$DEST/SKILL.md" ] || { echo "refusing: no SKILL.md in $DEST" >&2; exit 2; }

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
curl -fsSL --max-time 60 "https://codeload.github.com/$REPO/tar.gz/$REF" -o "$TMP/src.tgz"
mkdir "$TMP/src" && tar -xzf "$TMP/src.tgz" -C "$TMP/src" --strip-components=1
NEW="$TMP/src/skills/$SKILL"
[ -f "$NEW/SKILL.md" ] || { echo "download has no skills/$SKILL/SKILL.md" >&2; exit 3; }

old_v="$(grep -m1 '^Skill version: ' "$DEST/SKILL.md" | cut -d' ' -f3 || true)"
new_v="$(grep -m1 '^Skill version: ' "$NEW/SKILL.md" | cut -d' ' -f3 || true)"

BAK="${XDG_CACHE_HOME:-$HOME/.cache}/sumit-skill-backup/$SKILL"
rm -rf "$BAK" && mkdir -p "$(dirname "$BAK")" && cp -a "$DEST" "$BAK"
find "$DEST" -mindepth 1 -delete
cp -a "$NEW/." "$DEST/"
chmod +x "$DEST/scripts/"*.sh 2>/dev/null || true

echo "updated $SKILL: ${old_v:-unknown} -> ${new_v:-unknown}"
echo "backup: $BAK"
