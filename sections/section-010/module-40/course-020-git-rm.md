# Remove Files With git rm And git rm --cached

To take a file out of the project, Git has to record the removal in a commit, like any other change. `git rm` deletes a file and stages the removal in one step. `git rm --cached` stages the removal but keeps the file on your disk: that is how you stop tracking a file that should never have been committed.

This page stops tracking `local.env`, then removes a file and gets it back.

![Diagram: git rm removes a file from the staging area and from the working tree; git rm --cached removes it only from the staging area, so the file stays on disk and becomes untracked](images/rm-and-rm-cached.svg)

## Stop tracking a file, keep it on disk

Continue in `engine`. `local.env` holds settings for your own machine, `TEST_MODE=off`. Other people need their own values, so it should not be in the repository. But you still need your copy. Remove it from the staging area only:

```sh
git rm --cached local.env
```

```text
rm 'local.env'
```

```sh
git status --short
```

```text
 M .gitignore
D  local.env
```

`D ` in the left column: the removal of `local.env` is staged. The file is still on your disk:

```sh
ls
```

```text
README.md
build
engine.py
local.env
notes.txt
run.log
```

`local.env` does not show as untracked, because the `local.env` line you added to `.gitignore` on the last page now applies. Stage `.gitignore` too and commit both changes together:

```sh
git add .gitignore
git commit -m "Stop tracking local.env"
```

```text
[main 4706b59] Stop tracking local.env
 2 files changed, 1 insertion(+), 1 deletion(-)
 delete mode 100644 local.env
```

`delete mode` means the commit removes the file from the project. `git ls-files` lists the files Git tracks now:

```sh
git ls-files
```

```text
.gitignore
README.md
engine.py
notes.txt
```

`local.env` is not tracked any more, it is ignored, and your copy with `TEST_MODE=off` is untouched.

Removing a file from tracking does not remove it from history. The first commit still holds the old `local.env`, and anyone with a clone can read it. Never rely on `git rm --cached` to hide a password that was committed: change the password.

## Remove a file

`git rm` without `--cached` deletes the file from the folder and stages the removal:

```sh
git rm notes.txt
```

```text
rm 'notes.txt'
```

```sh
git status --short
ls
```

```text
D  notes.txt
README.md
build
engine.py
local.env
run.log
```

The next commit would remove `notes.txt` from the project. If you delete a file with plain `rm` instead, Git shows ` D` in the right column, and you stage the removal with `git add` or `git rm`. Either way, the removal needs a commit.

## Get the file back before the commit

You changed your mind. Undo the two parts of `git rm` in reverse order: first take the removal out of the staging area, then restore the file in the working tree from the last commit:

```sh
git restore --staged notes.txt
git restore notes.txt
git status --short
```

The status is empty again, and `notes.txt` is back in the folder.

## Git protects changes you have not committed

`git rm` refuses to delete a file whose changes are not committed, so you cannot lose work by accident. Add a line to `README.md` and try:

```sh
echo "extra" >> README.md
git rm README.md
```

```text
error: the following file has local modifications:
    README.md
(use --cached to keep the file, or -f to force removal)
```

The message names both ways out. Here, throw the test edit away with `git restore README.md`.

## Common pitfalls

> [!WARNING]
> - `git rm` deletes the file from your disk. If you want to keep the file, use `git rm --cached`.
> - After `git rm --cached`, add the file to `.gitignore`, or `git add .` will track it again.
> - A file removed with `git rm --cached` is still in every older commit. Change any secret that was committed.
