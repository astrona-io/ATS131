---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps a check red. The fix is always one or two commands, run in `~/hangar-131-010-01-01`.

## Every check says the folder must not be a repository

You ran `git init` in `~/hangar-131-010-01-01` itself. Delete that repository, then start the right one:

```sh
cd ~/hangar-131-010-01-01
rm -rf .git
git init logbook
```

## "logbook is not a Git repository of its own"

`logbook` has no `.git` folder yet. Run `git init logbook` from `~/hangar-131-010-01-01`.

## "No clone in /home/student/hangar-131-010-01-01/beacon"

The clone is missing or has another name, such as `beacon-copy` or `logbook/beacon`. Delete the wrong folder and clone again with the default name:

```sh
cd ~/hangar-131-010-01-01
git clone /srv/git/beacon.git
```

## "beacon has changes; a fresh clone has a clean working tree"

A file in the clone was edited or added. `git status` in `beacon` lists it. Restore an edited file with `git restore <file>` and delete a new one with `rm <file>`.

## "fatal: destination path 'beacon' already exists"

The folder `beacon` already exists. If it is not a clone of the sample, delete it with `rm -rf beacon` and clone again.
