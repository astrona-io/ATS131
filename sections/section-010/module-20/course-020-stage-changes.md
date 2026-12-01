# Stage Changes With git add

`git add` copies a change from the working tree into the staging area. It does not commit anything. It only says: this change belongs in the next commit.

This page stages one file, then every change at once, and shows how to take a file back out of the staging area.

## Stage one file

Continue in `rover`, with the two changes from the last page. Stage the change to `README.md` by naming the file:

```sh
git add README.md
```

`git add` prints nothing when it works. Check the status:

```sh
git status
```

```text
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   README.md

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	battery.md

```

`README.md` moved to `Changes to be committed`: it is staged. `battery.md` is still untracked, because you did not name it. In the short form, the `M` moved to the left column:

```sh
git status --short
```

```text
M  README.md
?? battery.md
```

A misspelled file name stops the command, and nothing is staged:

```sh
git add rout.md
```

```text
fatal: pathspec 'rout.md' did not match any files
```

A **pathspec** is Git's word for a file name or a pattern of file names on the command line.

## Stage every change

`git add .` stages every change in the current folder and in all folders below it: modified files and untracked files alike. The `.` means the current folder.

```sh
git add .
git status --short
```

```text
M  README.md
A  battery.md
```

`A` means a new file is staged. Both changes now wait in the staging area. `git add .` is quick, but it stages everything, including files you did not mean to add, such as notes or build output. Look at `git status` before you use it, and again after.

## Take a file back out

You decided the battery notes belong in a commit of their own. `git restore --staged` takes a file back out of the staging area. Your edits in the working tree stay exactly as they are:

```sh
git restore --staged battery.md
git status --short
```

```text
M  README.md
?? battery.md
```

`battery.md` is untracked again, and the file is still in the folder. This is how you undo a `git add`. Git itself suggests the command in the hint `(use "git restore --staged <file>..." to unstage)`.

You now have exactly one change staged. The next page turns it into a commit.

## Common pitfalls

> [!WARNING]
> - `git add` stages a change as it is at that moment. If you edit the file again afterwards, the new edit is not staged until you run `git add` again.
> - `git add .` works from the current folder down. Run in a subfolder, it does not stage changes in other parts of the project.
> - `git restore --staged <file>` keeps your edits. `git restore <file>` without `--staged` throws away the edits in the working tree. Do not mix them up.
