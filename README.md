# Franka FR3 + Revo2 Front-110 Falling Tool Grasp, v699 Widest Route Snapshot

This repository is a reproducible snapshot of the widest front-sector controller state reached in the Isaac Gym falling tool grasp experiments.

It is intentionally labeled as a **widest-route snapshot**, not a final all-passing controller. The current v699 route combines the best available narrow branches for the hard continuous-angle cases found so far, while still exposing known holes that need additional per-sector routing work.

## Task

- Robot: Franka FR3 arm with Revo2 dexterous hand.
- Object: falling tool-like rod / screwdriver affordance.
- Grasp region: positive handle region.
- Strategy: two-stage physical grasp.
  - Track the falling handle into a fingertip grasp window.
  - Close thumb against index/middle.
  - After contact, follow downward briefly to reduce impulse.
  - Use strict physical success checks based on sustained opposed fingertip contact.
- Front sector target range: approximately `[35 deg, 145 deg]`, called the front-110 task.

## Snapshot Contents

- `scripts/`
  - Isaac Gym task/controller scripts copied from the working Dynamic_Gym tree.
  - Includes frozen baselines and the latest sign-lock controller family:
    - `v441`: single-front strict physical baseline.
    - `v490`: earlier front-sector route.
    - `v593`: local front110 sector controller.
    - `v604`: front110 cushion / left-edge branch.
    - `v697`: sign-lock branch.
- `run_scripts/`
  - `run_v699_front110_route_regression.sh`: combined widest-route regression.
  - `run_v593_single_angle_profile.sh`: helper wrapper used by v699.
  - `run_v698_p92_zfine.sh`: narrow 92.808 deg repair sweep.
  - `run_v698_validate_leftedge_tip085.sh`: narrow 143/145 deg repair validation.
- `results/`
  - TSV summaries from the exact runs used for this snapshot.

## Current v699 Regression Result

From `results/v699_front110_route_regression_profile.tsv`:

Passing angles:

- `67.299 deg`
- `77.003 deg`
- `92.808 deg`
- `107.303 deg`
- `143.378 deg`
- `145 deg`

Known failing angles in this route snapshot:

- `35 deg`
- `127.333 deg`
- `137.291 deg`
- `139.011 deg`

Interpretation:

- The previous two hard holes, `92.808 deg` and `143.378 deg`, have working narrow branches in this snapshot.
- The remaining failures are not treated as global friction/speed failures. They are route-selection gaps: those angles still need their historical successful branches or new per-sector geometry to be connected into the combined controller.
- Do not claim this snapshot proves arbitrary continuous `[35 deg, 145 deg]` success.

## Reproducing On An Existing Dynamic_Gym Install

Set these paths if your machine differs from the original AutoDL layout:

```bash
export DYNAMIC_GYM_ROOT=/path/to/Dynamic_Gym-sim-env-franka-revo2-aerial-v1
export ISAACGYM_PYTHON=/path/to/isaacgym_py38/bin/python
export SCREW_ENV_SH=/path/to/screw_v196_env.sh
export SCREW_WORK_ROOT=/path/to/output/workdir
```

Install the controller scripts into Dynamic_Gym:

```bash
bash install_into_dynamic_gym.sh
```

Run the widest-route regression:

```bash
bash run_scripts/run_v699_front110_route_regression.sh
```

The script writes a `profile.tsv` under `$SCREW_WORK_ROOT/v699_front110_route_regression_<timestamp>/`.

## Original AutoDL Paths

The snapshot was created from:

```text
/autodl-fs/data/mingyu/IsaacGym/projects/Dynamic_Gym/src/Dynamic_Gym-sim-env-franka-revo2-aerial-v1
/autodl-fs/data/mingyu/front110_v698_work
```

No videos or large temporary simulation folders are included.
