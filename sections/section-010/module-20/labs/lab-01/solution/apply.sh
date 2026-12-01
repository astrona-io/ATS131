#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-131-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/rover-131-010-02-01
student_git "$workspace" add README.md
student_git "$workspace" commit --quiet -m "Fix the typo in the README"
student_git "$workspace" add battery.md
student_git "$workspace" commit --quiet -m "Add the battery notes"
student_git "$workspace" add route.md
student_git "$workspace" commit --quiet -m "Add the sample drop to the route"
