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

temp_dir=$(mktemp -d)
trap 'rm -f "$temp_dir"/*.txt; rmdir "$temp_dir"' 0
trap 'exit 1' HUP INT TERM

for target in $targets; do
    image="language-benchmarking:$target"
    output="$temp_dir/$target.txt"
    printf 'Measuring %s\n' "$image"
    "$engine" run --rm --pull never "$image" > "$output"

    if ! LC_ALL=C awk '
        { gsub(/^[[:space:]]+|[[:space:]]+$/, "") }
        NR == 1 { header = ($0 == "==========================") }
        NR == 2 { language = (length($0) > 0) }
        NR == 3 { sum = ($0 ~ /^5000000050000000$/) }
        NR == 4 {
            elapsed = ($0 ~ /^[0-9]+([.][0-9]+)?([eE][+-]?[0-9]+)?$/ &&
                       $0 + 0 <= 1.7976931348623157e308)
        }
        END { exit !(NR == 4 && header && language && sum && elapsed) }
    ' "$output"; then
        printf 'Unexpected output from %s.\n' "$image" >&2
        exit 1
    fi
done

mkdir -p result
cp "$temp_dir"/*.txt result/
node ./report/meage.js
