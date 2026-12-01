# Guided Practice: Read Diffs

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is set to `Lab Student`. Your home folder holds one repository, `probe`, with one commit that adds `checklist.md` and `mission.md`. The working tree is clean.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/probe
```

## Things to try

1. Run `git diff` on the clean repository.
2. Edit both files, then read `git diff` and `git diff --stat`.
3. Create an untracked file and see that `git diff` leaves it out.
4. Stage `checklist.md` only, then compare `git diff` with `git diff --staged` and `git diff --cached`.
5. Edit `checklist.md` again after staging it, and read `git status --short` and both diffs.
6. Unstage with `git restore --staged checklist.md` and run `git diff --staged` again.

## Clean up

`git restore --staged .` unstages everything, and `git restore .` throws away every edit in tracked files. The playground is removed when you finish the module.
