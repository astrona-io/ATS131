# Read The Output Of git diff

`git status` says that a file changed. `git diff` shows how: which lines were removed and which lines were added. Its output looks dense at first, but it has a fixed layout, and once you know the layout you can read any diff.

This page edits two files and reads the diff line by line.

## No changes, no output

Move into the `probe` repository and look at the two files:

```sh
cd ~/probe
cat checklist.md mission.md
```

```text
# Launch checklist

- Fuel the probe
- Test the radio
- Close the hatch
# Mission

Fly past Titan and take photos.
```

Run `git diff`:

```sh
git diff
```

It prints nothing. The working tree matches the last commit, so there is nothing to show.

## Make two edits

Open `checklist.md` with `nano checklist.md`. Change `- Test the radio` to `- Test the radio twice`, and add a new last line, `- Arm the camera`. Save and quit.

Open `mission.md` and change the last line to `Fly past Titan and Enceladus and take photos.` Save and quit.

```sh
git status --short
```

```text
 M checklist.md
 M mission.md
```

Both files are modified and not staged.

## Read the diff

```sh
git diff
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
diff --git a/mission.md b/mission.md
index 7c9b189..07c4dcd 100644
--- a/mission.md
+++ b/mission.md
@@ -1,3 +1,3 @@
 # Mission
 
-Fly past Titan and take photos.
+Fly past Titan and Enceladus and take photos.
```

The diff has one block per file. Read the block for `checklist.md` from the top:

| Line | Meaning |
|------|---------|
| `diff --git a/checklist.md b/checklist.md` | A new file block starts. `a/` is the old version, `b/` the new one. |
| `index ae6d338..dfb4ae0 100644` | Short IDs of the old and new content, and the file mode. You can skip this line. |
| `--- a/checklist.md` | Lines from the old version are marked with `-`. |
| `+++ b/checklist.md` | Lines from the new version are marked with `+`. |
| `@@ -1,5 +1,6 @@` | A hunk header: this hunk covers 5 lines from line 1 in the old version, and 6 lines from line 1 in the new version. |

Then come the lines of the hunk. Each starts with one character:

- a space: an unchanged line, shown as context so you can see where the change is;
- `-`: a line that was removed;
- `+`: a line that was added.

Git has no idea of an edited line. A changed line shows as the old line removed and the new line added: `-- Test the radio` and `+- Test the radio twice`. The first `-` or `+` is the diff marker; the second `-` is the list dash from the file itself. `+- Arm the camera` is a brand new line. Counted together, the old version had 5 lines and the new one has 6, which matches the hunk header.

The block for `mission.md` shows one line changed the same way.

If the diff is longer than your screen, Git opens it in the pager: scroll with the arrow keys or Space, and press `q` to quit.

## A short overview

For many files, start with `--stat`. It lists each file with the number of changed lines:

```sh
git diff --stat
```

```text
 checklist.md | 3 ++-
 mission.md   | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)
```

The `+` and `-` signs after each number draw the share of added and removed lines. `checklist.md` has 2 added and 1 removed, so 3 changed lines.

## What git diff does not show

Create a new file and run the overview again:

```sh
echo "idea" > notes.md
git status --short
git diff --stat
```

```text
 M checklist.md
 M mission.md
?? notes.md
 checklist.md | 3 ++-
 mission.md   | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)
```

`notes.md` is untracked, so `git diff` leaves it out. Git compares only files it already knows. Use `git status` to see new files. Delete the file again before you go on:

```sh
rm notes.md
```

You can now read what changed. The next page shows that `git diff` and the staging area work together, and that the result depends on what you stage.

## Common pitfalls

> [!WARNING]
> - Empty output from `git diff` does not mean nothing changed. It means nothing changed that is not staged yet. The next page shows how to see staged changes.
> - New, untracked files never show in `git diff`. Check `git status` too.
> - In a list file, `+-` and `--` at the start of a line are the diff marker followed by the list dash, not two markers.
