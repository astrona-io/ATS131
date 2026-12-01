---
title: Why Each Step Works
order: 1
summary: What the ignore patterns and git rm --cached change, and why the order of the steps does not matter.
---

# Why Each Step Works

## Ignoring is about untracked files only

Git checks `.gitignore` only when it meets a file it does not track. That is why `build/` and `run.log` vanish from `git status` as soon as the patterns exist, while `local.env` keeps being reported: it is in the last commit, so Git compares it like any tracked file.

## What git rm --cached changes

The staging area holds the list of tracked files for the next commit. `git rm --cached local.env` removes the file from that list and leaves the working tree alone. After the commit, the newest snapshot has no `local.env`, so the file is untracked, and from then on the `local.env` pattern applies.

## Order of the steps

You can run `git rm --cached` before or after you write `.gitignore`. If you run it first, `git status` briefly lists `local.env` as untracked (`??`) until the pattern exists. Either way, the commit must hold both the new `.gitignore` and the removal.

## What the checks look at

- `build-ignored` asks Git, with `git check-ignore`, whether `build/engine.bin`, `build/report.txt`, `run.log` and a log file that does not exist yet, `crash.log`, are ignored. A pattern for `run.log` alone fails here.
- `env-untracked` checks that `local.env` is in neither the newest commit nor the staging area, that Git ignores it, and that the file on disk still reads `TEST_MODE=on`.
- `clean-tree` checks that the other three files are still tracked and that `git status` is empty.

## The history still has local.env

The first commit still holds `local.env`. Untracking a file stops future commits from carrying it; it does not rewrite the past. A real password committed this way must be changed.
