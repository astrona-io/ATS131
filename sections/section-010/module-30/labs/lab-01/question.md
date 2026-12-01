# Stage One Of Two Edited Files

The repository `~/probe-131-010-03-01` has one commit. Two tracked files are edited and not staged: `checklist.md` and `mission.md`.

1. Stage the whole change to `checklist.md`. Leave the change to `mission.md` unstaged, in the working tree.
2. Save the diff of what is staged to `staged.diff` in the repository folder.
3. Save the diff of what is not staged to `unstaged.diff` in the repository folder.

You are done when `astrona submit --watch` shows every check passing. Do not commit, and do not stage `staged.diff` or `unstaged.diff`.
