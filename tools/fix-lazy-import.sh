#!/bin/bash
set -e

root_dir=$(cd "$(dirname "$0")/.." && pwd -P)
target_file="$root_dir/resources/app/node_modules/licia/lazyImport.js"
patch_file="$root_dir/res/scripts/lazyImport.js"

"$root_dir/tools/asar-helper.sh" unpack

if [ ! -f "$target_file" ] || [ ! -f "$patch_file" ]; then
    echo "Cannot apply lazyImport patch: check $target_file and $patch_file" >&2
    "$root_dir/tools/asar-helper.sh" pack
    exit 1
fi

patch_size=$(wc -c < "$patch_file")
if cmp -s -n "$patch_size" "$patch_file" "$target_file"; then
    echo "$target_file is already patched"
else
    tmp_file=$(mktemp "$target_file.XXXXXX")
    trap 'rm -f "$tmp_file"' EXIT
    cat "$patch_file" "$target_file" > "$tmp_file"
    chmod --reference="$target_file" "$tmp_file"
    mv "$tmp_file" "$target_file"
fi

"$root_dir/tools/asar-helper.sh" pack
