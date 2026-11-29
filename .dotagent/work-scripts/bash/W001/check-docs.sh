#!/usr/bin/env bash
# Optional author check for this repository's simple inline Markdown links.
set -euo pipefail
cd "${1:-.}"
git rev-parse --show-toplevel >/dev/null
for tool in git jq realpath readlink; do
  command -v "$tool" >/dev/null || { echo "Missing prerequisite: $tool" >&2; exit 2; }
done
root=$(pwd -P)
links=0
json=0
symlinks=0
# Include newly saved files before staging; ignore ignored output and .git metadata.
mapfile -d '' files < <(git ls-files -z --cached --others --exclude-standard)
pattern='\[[^]]*\]\(([^)]+)\)'
for file in "${files[@]}"; do
  [[ -e "$file" || -L "$file" ]] || { echo "Missing: $file" >&2; exit 1; }
  if [[ -L "$file" ]]; then
    target=$(realpath -e -- "$file") || exit 1
    [[ "$target" == "$root/"* ]] || { echo "Escaping symlink: $file" >&2; exit 1; }
    symlinks=$((symlinks + 1))
    continue
  fi
  case "$file" in
    *.json) jq empty "$file"; json=$((json + 1));;
    *.md)
      while IFS= read -r line || [[ -n "$line" ]]; do
        while [[ "$line" =~ $pattern ]]; do
          match=${BASH_REMATCH[0]}
          link=${BASH_REMATCH[1]}
          line=${line#*"$match"}
          case "$link" in *://*|mailto:*|'#'*) continue;; esac
          link=${link%%#*}
          link=${link%%\?*}
          # Simple inline paths only: no titles, escapes, encoded paths or reference links.
          [[ "$link" != /* ]] || { echo "Absolute link: $file -> $link" >&2; exit 1; }
          target=$(realpath -m -- "$(dirname -- "$file")/$link")
          [[ "$target" == "$root" || "$target" == "$root/"* ]] || {
            echo "Escaping link: $file -> $link" >&2; exit 1;
          }
          # Root documentation may link to optional context when it is absent.
          if [[ ! -d .dotagent && "$target" == "$root/.dotagent/"* ]]; then continue; fi
          [[ -e "$target" ]] || { echo "Broken link: $file -> $link" >&2; exit 1; }
          links=$((links + 1))
        done
      done < "$file";;
  esac
  if LC_ALL=C grep -nE '[[:blank:]]+$' "$file"; then
    echo "Trailing whitespace: $file" >&2; exit 1
  fi
done
[[ -L CLAUDE.md && "$(readlink CLAUDE.md)" == AGENTS.md ]] || {
  echo "CLAUDE.md must link to AGENTS.md" >&2; exit 1;
}
git diff --check
git diff --cached --check
printf 'PASS: %s local inline links; %s JSON files; %s internal symlinks; whitespace clean.\n' "$links" "$json" "$symlinks"
