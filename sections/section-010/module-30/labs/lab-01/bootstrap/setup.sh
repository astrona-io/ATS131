#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-131-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/probe-131-010-03-01
student_git_identity
sudo rm -rf "$workspace"
new_repository "$workspace"
student_file "$workspace/checklist.md" <<'FILE'
# Launch checklist

- Fuel the probe
- Test the radio
- Close the hatch
FILE
student_file "$workspace/mission.md" <<'FILE'
# Mission

Fly past Titan and take photos.
FILE
student_git "$workspace" add checklist.md mission.md
fixed_commit "$workspace" "Kai Okafor" kai@starfleet.example 2026-03-12T10:00:00+00:00 "Add the launch checklist"
# Two edits: the checklist is ready, the mission text is a draft.
student_file "$workspace/checklist.md" <<'FILE'
# Launch checklist

- Fuel the probe
- Test the radio twice
- Close the hatch
- Arm the camera
FILE
student_file "$workspace/mission.md" <<'FILE'
# Mission

Fly past Titan and Enceladus and take photos.
FILE
