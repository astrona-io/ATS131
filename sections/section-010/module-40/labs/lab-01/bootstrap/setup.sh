#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-131-lab-010-04-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/engine-131-010-04-01
student_git_identity
sudo rm -rf "$workspace"
new_repository "$workspace"
student_file "$workspace/README.md" <<'FILE'
# Engine

Control software for the main engine.
FILE
student_file "$workspace/engine.py" <<'FILE'
print("Engine ready")
FILE
student_file "$workspace/local.env" <<'FILE'
TEST_MODE=on
FILE
student_file "$workspace/notes.txt" <<'FILE'
Ideas for the next version.
FILE
student_git "$workspace" add README.md engine.py local.env notes.txt
fixed_commit "$workspace" "Kai Okafor" kai@starfleet.example 2026-03-16T11:00:00+00:00 "Add the engine control script"
# What a build leaves behind: never meant to be committed.
student_file "$workspace/build/engine.bin" <<'FILE'
compiled engine
FILE
student_file "$workspace/build/report.txt" <<'FILE'
build ok
FILE
student_file "$workspace/run.log" <<'FILE'
Engine ready
FILE
