#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-131-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/hangar-131-010-01-01
student_git_identity
# The sample project to clone: two commits with fixed authors and dates.
build="$(mktemp -d)"
sudo chown student "$build"
new_repository "$build/beacon"
commit_file "$build/beacon" signal.md "Nova Reyes" nova@starfleet.example 2026-03-05T08:00:00+00:00 "Add the signal plan" <<'FILE'
# Signal plan

Send a ping every ten minutes.
FILE
commit_file "$build/beacon" battery.md "Kai Okafor" kai@starfleet.example 2026-03-06T09:30:00+00:00 "Add the battery notes" <<'FILE'
# Battery

The beacon runs for 40 days.
FILE
sudo rm -rf /srv/git/beacon.git
sudo install -d -o student -g student /srv/git
as_student git clone --quiet --bare "$build/beacon" /srv/git/beacon.git
sudo rm -rf "$build"
# The workspace: a plain folder with one project folder that has no Git yet.
sudo rm -rf "$workspace"
student_file "$workspace/logbook/entries.md" <<'FILE'
# Logbook

Day 1: The hangar doors work again.
FILE
student_file "$workspace/logbook/crew.md" <<'FILE'
# Crew on duty

- Nova Reyes
FILE
