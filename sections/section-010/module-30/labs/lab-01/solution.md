# Stage One Of Two Edited Files — Solution

You solve this lab with one `git add` and the two forms of `git diff`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

The terminal starts in another folder. Move into the repository and read the status and the diff:

```sh
cd ~/probe-131-010-03-01
git status --short
git diff --stat
```

```text
 M checklist.md
 M mission.md
 checklist.md | 3 ++-
 mission.md   | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)
```

Both files are modified and nothing is staged.

## Step 2: stage the checklist (checks `checklist-staged` and `mission-unstaged`)

```sh
git add checklist.md
git status --short
```

```text
M  checklist.md
 M mission.md
```

`M ` in the left column: the checklist change is staged. ` M` in the right column: the mission change is still only in the working tree.

## Step 3: save the staged diff (check `staged-diff`)

`git diff --staged` shows what the next commit would hold. Look at it, then send it into a file with `>`:

```sh
git diff --staged
git diff --staged > staged.diff
```

```text
diff --git a/checklist.md b/checklist.md
index ae6d338..dfb4ae0 100644
--- a/checklist.md
+++ b/checklist.md
@@ -1,5 +1,6 @@
 # Launch checklist
 
 - Fuel the probe
-- Test the radio
+- Test the radio twice
 - Close the hatch
+- Arm the camera
```

## Step 4: save the unstaged diff (check `unstaged-diff`)

Plain `git diff` shows what is not staged:

```sh
git diff
git diff > unstaged.diff
```

```text
diff --git a/mission.md b/mission.md
index 7c9b189..07c4dcd 100644
--- a/mission.md
+++ b/mission.md
@@ -1,3 +1,3 @@
 # Mission
 
-Fly past Titan and take photos.
+Fly past Titan and Enceladus and take photos.
```

The two new files are untracked, so they change neither diff:

```sh
git status --short
```

```text
M  checklist.md
 M mission.md
?? staged.diff
?? unstaged.diff
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - `git add .` stages both files. Unstage `mission.md` with `git restore --staged mission.md`.
> - Save the diffs after you stage the checklist. A diff saved before `git add` no longer matches; run the command again to overwrite the file.
> - `git commit` empties the staging area and fails every check. If you committed, run `astrona reset` on your own computer to start the lab again.
