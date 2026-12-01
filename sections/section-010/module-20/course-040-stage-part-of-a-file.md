# Stage Part Of A File With git add -p

Sometimes one file holds two unrelated changes. You renamed a place in your notes, and in the same file you fixed a number. They belong in two commits, but `git add <file>` stages the whole file. `git add -p` lets you stage the file piece by piece.

This page changes two lines in `route.md` and commits each change on its own.

## Two changes in one file

Continue in `rover`. Open `route.md` with `nano route.md` and change two lines:

- line `2. Drive north to the ridge` becomes `2. Drive north to the big ridge`;
- line `12. Charge the batteries` becomes `12. Charge the batteries to 100%`.

Save and quit. The status shows one modified file:

```sh
git status --short
```

```text
 M route.md
```

## Stage hunk by hunk

`-p` stands for `--patch`. Git splits the changes in the file into **hunks**, groups of changed lines with a few unchanged lines around them, and asks about each hunk:

```sh
git add -p route.md
```

```text
diff --git a/route.md b/route.md
index ba7ec4a..813ed18 100644
--- a/route.md
+++ b/route.md
@@ -1,7 +1,7 @@
 # Route
 
 1. Leave the lander
-2. Drive north to the ridge
+2. Drive north to the big ridge
 3. Take photos of the ridge
 4. Collect an ice sample
 5. Drive east along the crack
(1/2) Stage this hunk [y,n,q,a,d,j,J,g,/,e,?]? y
```

A line that starts with `-` is the old version, a line that starts with `+` the new one. The module on reading changes with `git diff` explains this format in detail. `(1/2)` means this is the first of two hunks. Type `y` and Enter to stage it. Git shows the second hunk:

```text
@@ -11,5 +11,5 @@
 9. Look for the lost camera
 10. Drive back to the lander
 11. Store the samples
-12. Charge the batteries
+12. Charge the batteries to 100%
 13. Send the data home
(2/2) Stage this hunk [y,n,q,a,d,K,g,/,e,?]? n
```

Type `n` to leave this hunk out. The answers you need most:

| Key | Meaning |
|-----|---------|
| `y` | stage this hunk |
| `n` | do not stage this hunk |
| `q` | quit; do not stage this hunk or any later one |
| `a` | stage this hunk and all later hunks in the file |
| `d` | do not stage this hunk or any later one in the file |
| `?` | print help for every key |

## One file, two states

Check the status:

```sh
git status --short
```

```text
MM route.md
```

`MM` means `route.md` has a staged change (left column) and another change that is not staged (right column). The file in the folder holds both changes; the staging area holds only the first.

Commit the staged hunk, then stage and commit the rest:

```sh
git commit -m "Name the big ridge"
git add route.md
git commit -m "Charge the batteries fully"
git log --oneline
```

```text
[main 8e004b4] Name the big ridge
 1 file changed, 1 insertion(+), 1 deletion(-)
[main 18278e4] Charge the batteries fully
 1 file changed, 1 insertion(+), 1 deletion(-)
18278e4 Charge the batteries fully
8e004b4 Name the big ridge
57bf5b3 Add the battery notes
a898c67 Add the top speed
2ec8a4a Add the rover notes
```

Two commits, each with one purpose, from one file. Your IDs differ.

To undo a hunk you staged by mistake, unstage the whole file with `git restore --staged route.md` and run `git add -p` again. Your edits in the folder stay.

## Common pitfalls

> [!WARNING]
> - Changes that sit close together end up in one hunk. If two edits are only a few lines apart, Git asks about them together. Type `s` to split the hunk when Git offers it, or stage them together.
> - `git add -p` asks only about tracked files. A new, untracked file has to be added with `git add <file>`.
> - After `git add -p`, run `git status` before you commit, to see which file is in both columns.
