#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
base="${HF_LEROBOT_CALIBRATION:-${HF_LEROBOT_HOME:-${HF_HOME:-$HOME/.cache/huggingface}/lerobot}/calibration}"
follower="$base/robots/so_follower/my_follower.json"
leader="$base/teleoperators/so_leader/my_leader.json"

python -m json.tool "$root/calibration/follower/my_follower.updated-fixed.json" >/dev/null
python -m json.tool "$root/calibration/leader/my_leader.updated-fixed.json" >/dev/null

for target in "$follower" "$leader"; do
  mkdir -p "$(dirname "$target")"
  if [[ -e "$target" ]]; then
    cp -p "$target" "$target.backup-$(date +%Y%m%d-%H%M%S)"
  fi
done

cp "$root/calibration/follower/my_follower.updated-fixed.json" "$follower"
cp "$root/calibration/leader/my_leader.updated-fixed.json" "$leader"
echo "Restored leader and follower calibration files under: $base"
echo "This copied files only. It did not connect to or configure the motors."
