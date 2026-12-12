#!/usr/bin/env bash
# Validate skills: frontmatter, naming, size and relative links.
#
#   scripts/validate.sh            validate every skill
#   scripts/validate.sh <name>...  validate the named skills
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS_DIR="$ROOT/skills"

names=()
for arg in "$@"; do
  case "$arg" in
    -h|--help) sed -n '2,5p' "$0"; exit 0 ;;
    *) names+=("$arg") ;;
  esac
done

if [ ${#names[@]} -eq 0 ]; then
  for d in "$SKILLS_DIR"/*/; do names+=("$(basename "$d")"); done
fi

errors=0
fail() { echo "  ✗ $1"; errors=$((errors + 1)); }

validate() {
  local name="$1" dir="$SKILLS_DIR/$1" md="$SKILLS_DIR/$1/SKILL.md"
  echo "• $name"
  [ -d "$dir" ] || { fail "no such skill folder: skills/$name"; return; }
  [ -f "$md" ] || { fail "missing SKILL.md"; return; }
  [[ "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || fail "folder name is not kebab-case"

  [ "$(head -n1 "$md")" = "---" ] || { fail "SKILL.md must start with '---' frontmatter"; return; }
  local fm
  fm="$(awk 'NR==1{next} /^---$/{exit} {print}' "$md")"
  local fm_name fm_desc
  fm_name="$(printf '%s\n' "$fm" | sed -n 's/^name:[[:space:]]*//p' | head -n1)"
  fm_desc="$(printf '%s\n' "$fm" | sed -n 's/^description:[[:space:]]*//p' | head -n1)"
  [ "$fm_name" = "$name" ] || fail "frontmatter name '$fm_name' does not match folder '$name'"
  [ -n "$fm_desc" ] || fail "frontmatter description is empty"
  [ ${#fm_desc} -le 1024 ] || fail "description is ${#fm_desc} chars (max 1024)"

  local lines
  lines="$(wc -l < "$md" | tr -d ' ')"
  [ "$lines" -le 500 ] || fail "SKILL.md is $lines lines (keep under 500)"

  # Relative markdown links in any .md file must resolve.
  while IFS= read -r f; do
    while IFS= read -r link; do
      link="${link%%#*}"
      [ -z "$link" ] && continue
      [ -e "$(dirname "$f")/$link" ] || fail "broken link in ${f#"$dir"/}: $link"
    done < <(grep -oE '\]\([^)]+\)' "$f" | sed -E 's/^\]\(//; s/\)$//' | grep -vE '^(https?:|mailto:|#)' || true)
  done < <(find "$dir" -name '*.md' -type f)
}

for n in "${names[@]}"; do validate "$n"; done

if [ "$errors" -gt 0 ]; then
  echo "$errors problem(s) found."
  exit 1
fi
echo "All skills valid."
