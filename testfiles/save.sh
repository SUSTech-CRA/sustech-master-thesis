#!/usr/bin/env bash
# Regenerate a named case, a group, or all l3build reference logs.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

usage() {
  echo "Usage: bash testfiles/save.sh [all|main|title-page|crossref|bibtex|biblatex|CASE]"
}

if (( $# > 1 )); then usage >&2; exit 2; fi
target=${1:-all}
case "$target" in
  -h|--help) usage; exit 0 ;;
esac

# Batch each group so l3build only unpacks the class and copies fonts once.
found=0
for group in main title-page crossref bibtex biblatex; do
  config=()
  if [[ $group != main ]]; then config=(-c "testfiles/config-$group"); fi
  case "$group" in
    title-page) dir=testfiles/01-title-page ;;
    bibtex|biblatex) dir=testfiles/10-$group ;;
    *) dir=testfiles ;;
  esac
  names=()
  for file in "$dir"/*.tex; do
    [[ -f $file ]] || continue
    name=${file##*/}
    name=${name%.tex}
    # Match the multi-pass cases in config-crossref.lua.
    case "$group:$name" in
      main:06-*|main:07-*|main:09-*) continue ;;
      crossref:06-*|crossref:07-*|crossref:09-*) ;;
      crossref:*) continue ;;
    esac
    if [[ $target == all || $target == "$group" || $target == "$name" ]]; then
      names+=("$name")
    fi
  done
  if (( ${#names[@]} )); then
    found=1
    l3build save --quiet "${config[@]}" "${names[@]}"
  fi
done

if (( ! found )); then
  echo "Unknown test or group: $target" >&2
  usage >&2
  exit 2
fi