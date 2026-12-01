---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps a check red. Run every fix in `~/probe-131-010-03-01`.

## "Only checklist.md must be staged; staged now: nothing"

You have not run `git add checklist.md` yet, or you took it back out. Stage it.

## "Only checklist.md must be staged; staged now: checklist.md, mission.md"

`git add .` or `git add mission.md` staged both files. Take `mission.md` back out; your edit stays:

```sh
git restore --staged mission.md
```

## "staged.diff does not match the current output of git diff --staged"

The file was saved before the staging area had its final state, or with the wrong command. Write it again:

```sh
git diff --staged > staged.diff
```

The same holds for `unstaged.diff` and `git diff`. Use `>`, which replaces the file; `>>` would append a second copy.

## "Do not commit: the repository must still hold only its first commit"

A commit was made. Undoing a commit is taught in a later course, so run `astrona reset` on your own computer to start the lab again.
