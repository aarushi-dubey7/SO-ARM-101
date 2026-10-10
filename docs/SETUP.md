# Setup and migration

These steps are for the **same physical black leader and white follower**. Their saved offsets and ranges are not a calibration for replacement servos or a different pair of arms.

## 1. Prepare LeRobot

On the new Mac, install Git, Conda, and system requirements from the [LeRobot installation guide](https://github.com/huggingface/lerobot/blob/4dbbcca496226e00c2281bc0d3ea00610d8c01f7/docs/source/installation.mdx). [Authenticate and clone this private repository](GITHUB.md), then run from its root:

```bash
conda env create -f setup/environment-updated-fixed.yml
conda activate lerobot
./setup/prepare-lerobot.sh "$HOME/lerobot"
python -m pip install -e "$HOME/lerobot[feetech]"
python -m pip show lerobot
```

The prepare script refuses to modify an existing destination. It checks out LeRobot commit `4dbbcca496226e00c2281bc0d3ea00610d8c01f7` and applies `patches/lerobot-updated-fixed.patch`. The working computer used Python 3.12.13 and editable LeRobot 0.5.1 with the `feetech` extra. The environment file records the Python baseline; transitive package versions are resolved at install time and are not fully locked across platforms.

## 2. Restore calibration files

```bash
./setup/restore-calibration.sh
```

The script validates the JSON, backs up any existing files with timestamped `.backup-*` names, and copies the saved calibrations to LeRobot's expected directory. It respects `HF_LEROBOT_CALIBRATION`, `HF_LEROBOT_HOME`, and `HF_HOME`. It does **not** connect to a motor or write servo registers. If LeRobot later detects a mismatch between a servo register and a saved calibration file, stop and inspect it before accepting a calibration write. Never blindly recalibrate these known-working arms.

## 3. Identify USB ports and run

Reconnect both arms with their normal USB and external power. On macOS, inspect `/dev/tty.usbmodem*`; on Linux, inspect `/dev/ttyACM*` or the stable `/dev/serial/by-id/` links. Determine which device belongs to the **black leader** and which belongs to the **white follower** by connecting one USB cable at a time. Port names from the old computer are deliberately absent from the launch script.

Place both arms at comparable, supported middle poses, away from wrist and elbow stops. Then:

```bash
export LEADER_PORT=/dev/tty.usbmodemYOUR_BLACK_ARM
export FOLLOWER_PORT=/dev/tty.usbmodemYOUR_WHITE_ARM
./scripts/teleop.sh
```

Move one leader joint slowly at a time on first use, especially wrist flex and wrist roll. The follower should move in the same intended physical direction without squeal or stall. Stop with Ctrl-C; the follower's normal disconnect path disables torque. If a joint moves unexpectedly, switch off follower motor power and inspect the pose and calibration before another run.

## What does not transfer automatically

- Motor ID, Phase, and homing registers reside on the physical servos. They should travel with the **same arms**, but a replaced/reset servo needs a fresh hardware check.
- USB device paths vary by computer and cable placement.
- The 2°/2% limit caps each command, not the entire travel. A large leader move can still make the follower spend time catching up. Avoid hard stops and do not force an overloaded motor.
- Photos, long terminal logs, temporary backups, and machine-specific example USB edits are intentionally omitted from this clean portable setup.
