---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps a check red.

## Two files went into one commit

You staged more than one file before `git commit`, for example with `git add .`. The checks then find a commit that changes two files. Undoing a commit is taught in a later course. Here, run `astrona reset` on your own computer: it removes the lab and builds it again from the start. Then stage one file at a time.

Before each commit, run `git status --short`. Exactly one file must have its letter in the left column.

## Something is staged that should not be

Before you commit, take a file back out of the staging area:

```sh
git restore --staged route.md
```

Your edits stay in the working tree.

## "Expected one commit with the message ..."

The message differs from the task, for example a missing word or a different capital letter. The checks compare the full message text. Messages cannot be changed with the commands from this module, so run `astrona reset` and copy each message exactly.

## "Some changes are not committed yet"

A file is still modified or untracked. `git status --short` lists it. Stage and commit it with its own message.
