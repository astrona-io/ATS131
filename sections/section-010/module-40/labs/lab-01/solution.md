# Ignore A Build Folder And Untrack A File — Solution

You solve this lab with a three-line `.gitignore`, `git rm --cached` and one commit. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Every check needs the commit, so they all pass at the end of step 4.

## Step 1: look at the starting state

The terminal starts in another folder. Move into the repository:

```sh
cd ~/engine-131-010-04-01
git status --short
git ls-files
```

```text
?? build/
?? run.log
README.md
engine.py
local.env
notes.txt
```

`build/` and `run.log` are untracked, and `local.env` is tracked.

## Step 2: write the .gitignore file

Create `.gitignore` with `nano .gitignore` and type three lines, or write it in one command. `printf` prints text and `\n` starts a new line:

```sh
printf 'build/\n*.log\nlocal.env\n' > .gitignore
cat .gitignore
```

```text
build/
*.log
local.env
```

`build/` ignores the folder, `*.log` every file that ends in `.log`, and `local.env` that one file. Check two of the patterns:

```sh
git check-ignore -v build/engine.bin run.log
```

```text
.gitignore:1:build/	build/engine.bin
.gitignore:2:*.log	run.log
```

## Step 3: stop tracking local.env

The pattern does not affect a file Git already tracks. Remove `local.env` from the staging area only; `--cached` keeps it on disk:

```sh
git rm --cached local.env
git status --short
```

```text
rm 'local.env'
D  local.env
?? .gitignore
```

`D ` means the removal is staged. `local.env` does not show as untracked, because `.gitignore` now ignores it.

## Step 4: commit (checks `build-ignored`, `env-untracked` and `clean-tree`)

```sh
git add .gitignore
git commit -m "Ignore build output and stop tracking local.env"
```

```text
[main ccf669a] Ignore build output and stop tracking local.env
 2 files changed, 3 insertions(+), 1 deletion(-)
 create mode 100644 .gitignore
 delete mode 100644 local.env
```

Your commit ID differs. Check the result:

```sh
git ls-files
git status --short
cat local.env
git check-ignore -v local.env
```

```text
.gitignore
README.md
engine.py
notes.txt
TEST_MODE=on
.gitignore:3:local.env	local.env
```

Git tracks four files, the status is empty, and `local.env` is still on disk and ignored.

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - `git rm local.env` without `--cached` deletes the file from disk. Get it back before the commit with `git restore --staged local.env` and `git restore local.env`.
> - `run.log` as a pattern ignores only that one file. The task asks for every `.log` file: use `*.log`.
> - The `.gitignore` file must be committed. An untracked `.gitignore` keeps the working tree from being clean.
