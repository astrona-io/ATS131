# Save Three Changes As Three Commits — Solution

You solve this lab with `git add <file>` and `git commit -m`, three times. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

The terminal starts in another folder. Move into the repository and ask for the short status:

```sh
cd ~/rover-131-010-02-01
git status --short
```

```text
 M README.md
 M route.md
?? battery.md
```

Two tracked files are modified and one file is new. Nothing is staged yet, so you choose what goes into each commit.

## Step 2: commit the README fix (check `readme-commit`)

Stage only `README.md`, check the status, and commit:

```sh
git add README.md
git status --short
git commit -m "Fix the typo in the README"
```

```text
M  README.md
 M route.md
?? battery.md
[main 5a22ebf] Fix the typo in the README
 1 file changed, 1 insertion(+), 1 deletion(-)
```

Only `README.md` had its `M` in the left column, so the commit holds only that file. Your commit IDs differ, because they depend on the time.

## Step 3: commit the battery notes (check `battery-commit`)

```sh
git add battery.md
git commit -m "Add the battery notes"
```

```text
[main 14e1422] Add the battery notes
 1 file changed, 3 insertions(+)
 create mode 100644 battery.md
```

## Step 4: commit the route change (check `route-commit` and `clean-history`)

```sh
git add route.md
git commit -m "Add the sample drop to the route"
```

```text
[main 5cc3637] Add the sample drop to the route
 1 file changed, 1 insertion(+)
```

Check the history and the status:

```sh
git log --oneline
git status
```

```text
5cc3637 Add the sample drop to the route
14e1422 Add the battery notes
5a22ebf Fix the typo in the README
f635c52 Add the rover notes
On branch main
nothing to commit, working tree clean
```

Three new commits on top of the first one, and nothing left over.

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - `git add .` stages all three changes at once, and the next commit holds all three files. Name each file.
> - Put each message in quotes and copy it exactly; the checks compare the message text.
> - If you commit two files together by mistake, run `astrona reset` on your own computer to build the lab again from the start.
