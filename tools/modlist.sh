#!/usr/bin/env bash
# Regenerate modlist.txt: sha256, filename, and [local] for jars without .index metadata.
set -euo pipefail
cd "$(dirname "$0")/.."
export LC_ALL=C
( cd minecraft/mods
  for j in *.jar; do
    tag=""; grep -qF -- "filename = '$j'" .index/*.toml || grep -qF -- "filename = \"$j\"" .index/*.toml || tag="  [local]"
    printf '%s  %s%s\n' "$(sha256sum -- "$j" | cut -d' ' -f1)" "$j" "$tag"
  done ) > modlist.txt
echo "$(wc -l < modlist.txt) mods"
