#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-131-lab-010-04-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/engine-131-010-04-01
printf 'build/\n*.log\nlocal.env\n' | student_file "$workspace/.gitignore"
student_git "$workspace" rm --quiet --cached local.env
student_git "$workspace" add .gitignore
student_git "$workspace" commit --quiet -m "Ignore build output and stop tracking local.env"
