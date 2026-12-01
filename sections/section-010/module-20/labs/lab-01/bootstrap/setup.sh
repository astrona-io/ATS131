#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-131-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/rover-131-010-02-01
student_git_identity
sudo rm -rf "$workspace"
new_repository "$workspace"
student_file "$workspace/README.md" <<'FILE'
# Rover

Notes for the Europa rovre.
FILE
student_file "$workspace/route.md" <<'FILE'
# Route

1. Leave the lander
2. Drive north to the ridge
3. Collect an ice sample
FILE
student_git "$workspace" add README.md route.md
fixed_commit "$workspace" "Nova Reyes" nova@starfleet.example 2026-03-10T09:00:00+00:00 "Add the rover notes"
# Three unrelated changes wait in the working tree.
student_file "$workspace/README.md" <<'FILE'
# Rover

Notes for the Europa rover.
FILE
student_file "$workspace/battery.md" <<'FILE'
# Battery

Charge before each drive.
FILE
student_file "$workspace/route.md" <<'FILE'
# Route

1. Leave the lander
2. Drive north to the ridge
3. Collect an ice sample
4. Drop the sample at the lander
FILE
