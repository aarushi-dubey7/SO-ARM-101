# Saved files and install locations

| Saved in this repository | Purpose | Installed or used as |
| --- | --- | --- |
| `patches/lerobot-updated-fixed.patch` | Both source fixes, relative to pinned upstream LeRobot | Applied to `src/lerobot/motors/feetech/feetech.py` and `src/lerobot/robots/so_follower/so_follower.py` |
| `calibration/leader/my_leader.updated-fixed.json` | Black leader calibration | `~/.cache/huggingface/lerobot/calibration/teleoperators/so_leader/my_leader.json` by default |
| `calibration/follower/my_follower.updated-fixed.json` | White follower calibration | `~/.cache/huggingface/lerobot/calibration/robots/so_follower/my_follower.json` by default |
| `setup/environment-updated-fixed.yml` | Python environment baseline | Conda environment `lerobot` |
| `setup/prepare-lerobot.sh` | Clones exact LeRobot revision and applies source fix | Run once on a clean destination |
| `setup/restore-calibration.sh` | Copies and backs up calibration JSON | Run after installing LeRobot |
| `scripts/teleop.sh` | 30 FPS, capped teleoperation | Run after setting correct USB ports |

The working `so_leader.py` has **no** local diff: the wrong wrist-flex sign reversal was removed. Its correct version comes from the pinned upstream commit. Renaming installed `feetech.py`, `so_follower.py`, or `so_leader.py` would break LeRobot's imports, so `updated-fixed` appears in the portable artifact names instead.

The large diagnostic CSV/log collection and older source backups remain local to the original computer. The current source patch, final calibration JSONs, and narrative in [FIXES.md](FIXES.md) are the files needed to recreate the known-working configuration.
