# SO-ARM101 working teleoperation setup

Portable setup for the **black SO-ARM101 leader** and **white SO-ARM101 follower** that were tested together on 2026-10-10. This repository is a small overlay for [Hugging Face LeRobot](https://github.com/huggingface/lerobot): it pins the upstream source, saves the two source fixes and both arm calibrations, and provides repeatable setup and teleoperation commands. The repository is private because the calibration data is specific to these arms.

Find more info about this in my build blog: https://aarushi-dubey.vercel.app/log!

## Set up on another computer

First authenticate and clone this private repository using the intended GitHub account; see [GitHub account setup](docs/GITHUB.md). Then run:

```bash
conda env create -f setup/environment-updated-fixed.yml
conda activate lerobot
./setup/prepare-lerobot.sh "$HOME/lerobot"
python -m pip install -e "$HOME/lerobot[feetech]"
./setup/restore-calibration.sh
```

Identify the **new computer's** USB device names, support both arms near matching middle poses, then start:

```bash
export LEADER_PORT=/dev/tty.usbmodemYOUR_BLACK_ARM
export FOLLOWER_PORT=/dev/tty.usbmodemYOUR_WHITE_ARM
./scripts/teleop.sh
```

The script runs at 30 FPS with a 2° arm-joint and 2% gripper cap per command. It has no fixed time limit; stop it with Ctrl-C. Keep clear of moving joints and switch off follower motor power if a joint stalls, squeals, or heads toward a hard stop. **Cloning does not configure the physical servos or identify which USB port belongs to which arm.** See [setup instructions](docs/SETUP.md) before first use on another computer.

## What is preserved

| Item | Portable file |
| --- | --- |
| Exact LeRobot starting revision | `4dbbcca496226e00c2281bc0d3ea00610d8c01f7` in `setup/prepare-lerobot.sh` |
| Feetech Phase and follower startup fixes | [updated-fixed patch](patches/lerobot-updated-fixed.patch) |
| Both six-motor calibrations | [leader](calibration/leader/my_leader.updated-fixed.json), [follower](calibration/follower/my_follower.updated-fixed.json) |
| Python environment baseline | [environment file](setup/environment-updated-fixed.yml) |
| Run command | [teleop script](scripts/teleop.sh) |

The wrist-flex direction fix removed an incorrect local sign flip, returning `so_leader.py` to the pinned upstream version. No separate patched copy of that file is needed. LeRobot must retain its original Python filenames for imports, so the saved patch and calibration snapshots carry the `updated-fixed` label; the restore script installs calibration under LeRobot's expected names.

Read [fix history](docs/FIXES.md) for the errors and evidence, and [file map](docs/FILES.md) for where every saved item goes.
