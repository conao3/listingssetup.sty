#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
build_dir=$(mktemp -d ./.listingssetup-check.XXXXXX)
trap 'rm -rf "$build_dir"' 0
trap 'exit 1' HUP INT TERM

for fixture in sample explicit-load; do
    # Run twice so the .lol file and cross-reference are read on the second pass.
    for pass in 1 2; do
        if ! uplatex -kanji=utf8 -no-shell-escape -interaction=nonstopmode \
            -halt-on-error -file-line-error -output-directory="$build_dir" \
            "tests/$fixture.tex" >"$build_dir/$fixture.stdout" 2>&1; then
            printf '%s: upLaTeX pass %s failed\n' "$fixture" "$pass" >&2
            cat "$build_dir/$fixture.stdout" >&2
            exit 1
        fi
    done
    test -s "$build_dir/$fixture.dvi"
    grep -Fq 'Smoke test' "$build_dir/$fixture.lol"
    printf '%s: passed\n' "$fixture"
done
