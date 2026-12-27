#!/bin/bash

# Builds the slides and handout PDFs for each deck.
#   ./build.sh        builds the 101 and the 102
#   ./build.sh 101    builds only the 101

set -euo pipefail
cd "$(dirname "$0")"
trap 'rm -f ./*-temp.md' EXIT

# Replaces each "<!-- INCLUDE: path -->" line with that file
include_shared() {
  awk '/^<!-- INCLUDE: .* -->$/ {
    while ((status = (getline line < $3)) > 0) print line
    if (status < 0) { print "Cannot read " $3 > "/dev/stderr"; exit 1 }
    close($3); next
  } { print }' "$1"
}

# Replaces the STYLES placeholder with a stylesheet
add_styles() {
  sed -e "/\/\* STYLES \*\//r $1" -e '/\/\* STYLES \*\//d'
}

# --no-stdin: without it Marp waits for input when not run from a terminal
render() {
  npx --yes @marp-team/marp-cli@latest --no-stdin "$1" --pdf --output "$2"
}

build() {
  local name="bondage-workshop-$1"

  echo "Building $name..."

  include_shared "$name.md" \
    | sed '/<!-- HANDOUT:START -->/,/<!-- HANDOUT:END -->/d' \
    | add_styles bondage-workshop-slides-style.css > "$name-slides-temp.md"
  render "$name-slides-temp.md" "$name-slides.pdf"

  include_shared "$name.md" \
    | sed -e '/<!-- SLIDES:START -->/,/<!-- SLIDES:END -->/d' -e 's/class: invert//' \
    | add_styles bondage-workshop-handouts-style.css > "$name-handouts-temp.md"
  render "$name-handouts-temp.md" "$name-handouts.pdf"
}

if [ $# -eq 0 ]; then
  set -- 101 102
fi

for deck in "$@"; do
  build "$deck"
done
