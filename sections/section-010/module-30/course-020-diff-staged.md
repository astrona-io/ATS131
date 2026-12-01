# Compare The Staging Area With git diff --staged

`git diff` on its own does not compare your files with the last commit. It compares the working tree with the staging area: it shows changes you have not staged yet. To see what you have staged, the changes the next commit will hold, you need `git diff --staged`.

This page stages one of two edited files and shows how each command sees the result.

![Diagram: the working tree, the staging area and the last commit side by side; git diff compares the working tree with the staging area, git diff --staged compares the staging area with the last commit](images/what-diff-compares.svg)

## Stage one of two files

Continue in `probe`, with both files edited as on the last page. Stage only `checklist.md`:

```sh
git add checklist.md
git status --short
```

```text
M  checklist.md
 M mission.md
```

## git diff: what is not staged

```sh
git diff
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

The change to `checklist.md` is gone from the output. It did not disappear: it moved into the staging area, and the working tree now matches the staging area for that file. `git diff` only shows what you would still have to add.

## git diff --staged: what the next commit holds

```sh
git diff --staged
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

`git diff --staged` compares the staging area with the last commit. This is exactly the change `git commit` would save now, and nothing else. `--cached` is another name for the same option, so `git diff --cached` gives the same output. `--stat` works here too:

```sh
git diff --cached --stat
```

```text
 checklist.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
```

## Edit a file after you stage it

Add one more line to `checklist.md`, after it is staged:

```sh
echo "- Charge the battery" >> checklist.md
git status --short
```

```text
MM checklist.md
 M mission.md
```

`MM`: the file has a staged change and a newer change that is not staged. `git diff` now shows only the newest line, compared with the staged version:

```sh
git diff checklist.md
```

```text
diff --git a/checklist.md b/checklist.md
index dfb4ae0..085704d 100644
--- a/checklist.md
+++ b/checklist.md
@@ -4,3 +4,4 @@
 - Test the radio twice
 - Close the hatch
 - Arm the camera
+- Charge the battery
```

A file name after `git diff` limits the output to that file. `git diff --staged` still shows the version you staged before, without `- Charge the battery`. If you committed now, the new line would not be in the commit. Run `git add checklist.md` again to stage it.

## Read both before every commit

The safe habit before each commit:

1. `git status` to see which files changed and which are new;
2. `git diff` to see what you have not staged;
3. `git diff --staged` to see exactly what the commit will save.

If the staged diff holds something that does not belong, take it back out with `git restore --staged`:

```sh
git restore --staged checklist.md
git diff --staged
git status --short
```

```text
 M checklist.md
 M mission.md
```

`git diff --staged` prints nothing now: nothing is staged. Your edits are still in the working tree.

## Common pitfalls

> [!WARNING]
> - Plain `git diff` is empty when everything is staged. That does not mean you have no changes: run `git diff --staged`.
> - A file you edit after `git add` is staged in its old version. `MM` in `git status --short` is the sign; add the file again.
> - `git diff --staged` and `git diff --cached` are the same command. Use either one.
