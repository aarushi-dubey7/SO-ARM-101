# What went wrong and what fixed it

The black leader and white follower are SO-ARM101 arms running LeRobot 0.5.1. On 2026-10-10, the user reported that teleoperation worked after the final wrist-flex correction. These notes describe the tested configuration, not a guarantee that every future pose or newly installed computer is safe.

| Joint or path | Observed failure | Finding and correction |
| --- | --- | --- |
| Follower motor 5, wrist roll | Stalled with a high-pitched sound and Feetech `Overload error!` on ID 5. A nearly half-turn pose mismatch could command motion toward a hard stop. | Paired physical hard-stop readings showed an approximately 1932-tick reference shift. Follower ID-5 homing offset was corrected from `-523` to `+1409` and saved in its JSON. Isolated forward/reverse steps then reached their goals without a reported fault. Overload protection remains enabled. |
| Follower motor 3, elbow | Visually similar elbow poses mapped to targets about 1000 ticks apart; one capped alignment appeared unresponsive. | Follower ID-3 homing offset changed from `-1189` to `-127`, based on straight/bent end readings. A later isolated 25-tick step moved smoothly; a 2° capped alignment converged. |
| Leader/follower motor 4, wrist flex | During later teleop, the follower moved opposite the intended direction. | An earlier local `so_leader.py` override negated `wrist_flex`. Removing it restored the pinned upstream mapping. In a motor-4-only test, a 98-tick follower move matched the leader's physical direction, quietly and with status 0. |
| Follower startup | After power cycling, stored RAM goals could be zero when torque turned on, causing an unexpected jump. | `SOFollower.configure()` now reads each present position while torque is off, writes and verifies it as that motor's goal, then enables torque. A failed verification leaves torque disabled. An approved all-six startup check held near present with zero status faults. |
| STS3215 feedback | Multi-turn Phase handling could produce misleading position feedback around the wrist-roll boundary. | Feetech motor configuration now clears the STS3215 Phase multi-turn bit for single-turn feedback, preserving other Phase bits. This follows the upstream fix referenced in the original investigation. |
| Motor 6, gripper | Apparent 180° mismatch in early observation. | Manual open/closed endpoint readings matched the saved leader and follower ranges; no independent gripper calibration error was demonstrated. The wrist-roll reference mismatch explained the apparent orientation issue. The user later reported the other motors tracking normally. |

## Validation recorded on the working computer

- All six follower motors answered pings and manual position checks. Leader/follower physical motor IDs 4, 5, and 6 mapped to wrist flex, wrist roll, and gripper respectively.
- Supervised isolated wrist-roll and elbow steps reached their goals with status 0 and no reported squeal. The follower startup guard was checked at rest.
- A 40-second, 30 FPS teleop trial completed 1199 loops without a logged overload. It stopped because its test timer expired. Final full teleop after the motor-4 sign correction was run by the user, who reported it working.
- The motor-4 direction test after the code correction moved follower ID 4 from 2134 to 2232 ticks toward a 2234 goal; the user saw the same physical direction as the leader, smoothly and quietly. Every follower torque read 0 after that test.

## Avoid repeating the old error

Start both arms at roughly matching middle poses and move one joint at a time on first run. The `scripts/teleop.sh` cap is per command; it does not prevent continued motion toward a hard stop if the leader remains far away. Stop and remove follower motor power for a squeal, stall, unexpected direction, or a fault. Do not bypass overload protection. The saved calibration belongs to this specific pair of arms.
