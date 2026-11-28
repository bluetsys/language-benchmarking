#!/bin/sh
set -eu

CDPATH= cd "$(dirname "$0")"
engine=${1:-docker}
targets=$(awk '
    { sub(/\r$/, "") }
    toupper($1) == "FROM" && toupper($(NF-1)) == "AS" && tolower($NF) != "base" { print $NF }
' dockerfile)

if [ -z "$targets" ]; then
    printf '%s\n' 'No benchmark targets found in dockerfile.' >&2
    exit 1
fi

for target in $targets; do
    image="language-benchmarking:$target"
    printf 'Building %s\n' "$image"
    "$engine" build --file dockerfile --target "$target" -t "$image" .
done
