#!/usr/bin/env bash
set -euo pipefail

: "${LEADER_PORT:?Set LEADER_PORT to the black leader USB serial device}"
: "${FOLLOWER_PORT:?Set FOLLOWER_PORT to the white follower USB serial device}"

if [[ "$LEADER_PORT" == "$FOLLOWER_PORT" ]]; then
  echo "Leader and follower must use different serial ports." >&2
  exit 1
fi
if [[ ! -e "$LEADER_PORT" || ! -e "$FOLLOWER_PORT" ]]; then
  echo "One or both serial devices do not exist; check the USB port names." >&2
  exit 1
fi

echo "Black leader:  $LEADER_PORT"
echo "White follower: $FOLLOWER_PORT"
echo "Starting SO-ARM101 teleoperation at 30 FPS with a 2-degree/2-percent per-command cap."
exec lerobot-teleoperate \
  --robot.type=so101_follower \
  --robot.port="$FOLLOWER_PORT" \
  --robot.id=my_follower \
  --robot.max_relative_target=2.0 \
  --teleop.type=so101_leader \
  --teleop.port="$LEADER_PORT" \
  --teleop.id=my_leader \
  --fps=30
