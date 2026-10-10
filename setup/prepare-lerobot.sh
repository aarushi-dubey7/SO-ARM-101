#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
destination="${1:-$HOME/lerobot}"
upstream_commit="4dbbcca496226e00c2281bc0d3ea00610d8c01f7"
patch="$root/patches/lerobot-updated-fixed.patch"

if [[ -e "$destination" ]]; then
  echo "Destination already exists: $destination" >&2
  echo "Choose a new path; this script will not change an existing LeRobot checkout." >&2
  exit 1
fi

git clone https://github.com/huggingface/lerobot.git "$destination"
git -C "$destination" checkout --detach "$upstream_commit"
git -C "$destination" apply --check "$patch"
git -C "$destination" apply "$patch"
git -C "$destination" diff --check

echo "Prepared LeRobot at $destination with the SO-ARM101 updated-fixed patch."
echo "Next: activate the lerobot environment and run: python -m pip install -e '$destination[feetech]'"
