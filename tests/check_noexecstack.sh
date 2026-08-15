#!/usr/bin/env bash
set -euo pipefail

shopt -s nullglob
mex_files=(*.mexa64)

if (( ${#mex_files[@]} == 0 )); then
    echo "No Linux MEX files found." >&2
    exit 1
fi

for mex_file in "${mex_files[@]}"; do
    stack_flags=$(readelf -lW "$mex_file" | awk '$1 == "GNU_STACK" { print $7 }')

    if [[ -z "$stack_flags" ]]; then
        echo "$mex_file has no GNU_STACK program header." >&2
        exit 1
    fi

    if [[ "$stack_flags" == *E* ]]; then
        echo "$mex_file requests an executable stack ($stack_flags)." >&2
        exit 1
    fi

    echo "$mex_file: GNU_STACK $stack_flags"
done
