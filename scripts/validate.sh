#!/usr/bin/env bash
# Lightweight repo validation for ai-music-prompts-skill.
# Zero external dependencies: bash, find, grep, sed, sort.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

errors=0
warnings=0

fail() {
  echo "FAIL: $*" >&2
  errors=$((errors + 1))
}

warn() {
  echo "WARN: $*" >&2
  warnings=$((warnings + 1))
}

ok() {
  echo "OK: $*"
}

# --- Required root files ---------------------------------------------------

REQUIRED_ROOT=(
  README.md
  SKILL.md
  POST-GEN.md
  research-notes.md
  LICENSE
  examples/dark-trap.md
  examples/v6-pipe-headers.md
  examples/genre-blend-phonk.md
  songs/INDEX.md
  generations/README.md
  lessons/lesson-01-hear-the-difference.md
  research/genres.md
  research/music-basics.md
  research/existing-notes-compiled.md
  research/prompt-engineering-deep-dive.md
  research/production-post-processing.md
)

for f in "${REQUIRED_ROOT[@]}"; do
  if [[ -f "$f" ]]; then
    ok "exists $f"
  else
    fail "missing required file: $f"
  fi
done

# --- SKILL.md frontmatter --------------------------------------------------

if [[ -f SKILL.md ]]; then
  if head -n 1 SKILL.md | grep -qx -- '---'; then
    ok "SKILL.md starts with YAML frontmatter"
  else
    fail "SKILL.md must start with YAML frontmatter (---)"
  fi
  if awk 'BEGIN{fm=0} /^---$/{fm++; next} fm==1{print}' SKILL.md | grep -q '^name:'; then
    ok "SKILL.md frontmatter has name:"
  else
    fail "SKILL.md frontmatter missing name:"
  fi
  if awk 'BEGIN{fm=0} /^---$/{fm++; next} fm==1{print}' SKILL.md | grep -q '^description:'; then
    ok "SKILL.md frontmatter has description:"
  else
    fail "SKILL.md frontmatter missing description:"
  fi
  # description should mention prompting / Suno / Udio so agents can route
  desc="$(awk 'BEGIN{fm=0} /^---$/{fm++; next} fm==1 && /^description:/{sub(/^description:[[:space:]]*/,""); print; exit}' SKILL.md)"
  if echo "$desc" | grep -Eiq 'suno|udio|prompt'; then
    ok "SKILL.md description mentions Suno/Udio/prompt"
  else
    fail "SKILL.md description should mention Suno, Udio, or prompting"
  fi
fi

# --- Example structure -----------------------------------------------------

for ex in examples/*.md; do
  [[ -f "$ex" ]] || continue
  for heading in '## Style of Music' '## Exclude' '## Lyrics'; do
    if grep -q "^${heading}" "$ex"; then
      ok "$ex has $heading"
    else
      fail "$ex missing heading: $heading"
    fi
  done
  # At least one fenced style/lyrics block
  if grep -q '^```text$' "$ex"; then
    ok "$ex has a \`\`\`text fence"
  else
    fail "$ex should include at least one \`\`\`text code fence"
  fi
done

# --- Generations layout ----------------------------------------------------

if [[ ! -d generations ]]; then
  fail "generations/ directory missing"
else
  # Every leaf generation folder must have README.md
  while IFS= read -r -d '' dir; do
    # Skip generations/ itself and one-level creator dirs without a README expectation
    # Leaf = contains no further subdirs (or we require README when path depth >= 3)
    depth="${dir#"$ROOT/"}"
    # Match generations/<creator>/<slug>
    if [[ "$depth" =~ ^generations/[^/]+/[^/]+$ ]]; then
      if [[ -f "$dir/README.md" ]]; then
        ok "generation README $depth/README.md"
      else
        fail "generation folder missing README.md: $depth"
      fi
    fi
  done < <(find "$ROOT/generations" -type d -print0)
fi

# generations/README.md index links should resolve (relative folder links)
if [[ -f generations/README.md ]]; then
  while IFS= read -r link; do
    target="generations/${link}"
    # strip trailing slash for -e check flexibility
    if [[ -e "$target" || -e "${target%/}" ]]; then
      ok "generations index link -> $link"
    else
      fail "generations/README.md broken link: $link"
    fi
  done < <(grep -oE '\[[^]]+\]\((zaal/[^)#]+)' generations/README.md | sed -E 's/.*\((zaal\/[^)#]+)\)?/\1/' | sed 's|)$||' | sort -u)
fi

# --- songs/INDEX.md generation links ---------------------------------------

if [[ -f songs/INDEX.md ]]; then
  while IFS= read -r link; do
    # links look like ../generations/zaal/...
    target="songs/${link}"
    if [[ -e "$target" || -e "${target%/}" ]]; then
      ok "songs/INDEX link -> $link"
    else
      fail "songs/INDEX.md broken link: $link"
    fi
  done < <(grep -oE '\[[^]]+\]\((\.\./generations/[^)#]+)' songs/INDEX.md | sed -E 's/.*\((\.\.\/generations\/[^)#]+).*/\1/' | sort -u)
fi

# --- Relative markdown links (repo docs) -----------------------------------
# Check relative .md / path links in key docs; skip http(s) and anchors-only.

check_md_links() {
  local file="$1"
  local dir
  dir="$(dirname "$file")"
  # Extract markdown links: [text](url)
  while IFS= read -r url; do
    # skip external, mailto, pure anchors
    case "$url" in
      http://*|https://*|mailto:*|'#'*) continue ;;
    esac
    # strip anchor
    local path="${url%%#*}"
    [[ -z "$path" ]] && continue
    local resolved="$dir/$path"
    if [[ -e "$resolved" ]]; then
      :
    else
      fail "broken relative link in $file -> $url"
    fi
  done < <(grep -oE '\[[^]]*\]\([^)]+\)' "$file" | sed -E 's/^\[[^]]*\]\(([^)]+)\)$/\1/' || true)
}

DOC_GLOBS=(
  README.md
  SKILL.md
  POST-GEN.md
  research-notes.md
  examples/*.md
  lessons/*.md
  songs/*.md
  generations/README.md
  research/*.md
)

shopt -s nullglob
for pattern in "${DOC_GLOBS[@]}"; do
  for file in $pattern; do
    [[ -f "$file" ]] || continue
    check_md_links "$file"
  done
done
shopt -u nullglob

# Report that relative-link pass finished (even if zero failures above)
ok "relative markdown link scan complete"

# --- Summary ---------------------------------------------------------------

echo
if [[ "$errors" -gt 0 ]]; then
  echo "Validation failed: $errors error(s), $warnings warning(s)."
  exit 1
fi
echo "Validation passed ($warnings warning(s))."
exit 0
