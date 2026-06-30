#!/usr/bin/env bash
set -euo pipefail

REPO_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
DG=${DYNAMIC_GYM_ROOT:-/autodl-fs/data/mingyu/IsaacGym/projects/Dynamic_Gym/src/Dynamic_Gym-sim-env-franka-revo2-aerial-v1}

if [ ! -d "$DG/scripts" ]; then
  echo "Dynamic_Gym scripts directory not found: $DG" >&2
  echo "Set DYNAMIC_GYM_ROOT=/path/to/Dynamic_Gym-sim-env-franka-revo2-aerial-v1 and retry." >&2
  exit 2
fi

mkdir -p "$DG/scripts"
cp "$REPO_DIR"/scripts/*.py "$DG/scripts/"
echo "Installed controller scripts into: $DG/scripts"
echo "Run scripts are in: $REPO_DIR/run_scripts"
