# Start One Repository And Clone Another — Solution

You solve this lab with one `git init` and one `git clone`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

The terminal starts in another folder. Move into the lab folder and check that it is not a repository:

```sh
cd ~/hangar-131-010-01-01
git status
```

```text
fatal: not a git repository (or any of the parent directories): .git
```

That is the state you want to keep for this folder. The repository goes one level down, in `logbook`.

## Step 2: start the logbook repository (check `logbook-repository`)

Give `git init` the folder name. It starts the repository inside that folder and leaves the files alone:

```sh
git init logbook
```

```text
Initialized empty Git repository in /home/student/hangar-131-010-01-01/logbook/.git/
```

Check the result from inside the folder:

```sh
cd logbook
git status
```

```text
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	crew.md
	entries.md

nothing added to commit but untracked files present (use "git add" to track)
```

The branch is `main`, because your identity setup sets `init.defaultBranch`. The two files are untracked: the task asks for a repository, not a commit. Move back up:

```sh
cd ..
```

## Step 3: clone the sample (check `beacon-clone`)

Run `git clone` in `~/hangar-131-010-01-01`. Without a second argument, Git names the folder `beacon`, after the repository:

```sh
git clone /srv/git/beacon.git
```

```text
Cloning into 'beacon'...
done.
```

Check the history and the remote:

```sh
cd beacon
git log --oneline
git status
git remote -v
```

```text
7ff3191 Add the battery notes
3d67fd3 Add the signal plan
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
origin	/srv/git/beacon.git (fetch)
origin	/srv/git/beacon.git (push)
```

Both commits came with the clone, and `origin` points back to the sample.

## Step 4: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - `git init` run in `~/hangar-131-010-01-01` instead of `logbook` makes the wrong folder a repository, and every check fails. Undo it with `rm -rf ~/hangar-131-010-01-01/.git`.
> - Cloning from inside `logbook` puts the clone in `logbook/beacon`. Run `git clone` in `~/hangar-131-010-01-01`.
> - If the clone landed in the wrong place, delete that folder with `rm -rf` and clone again.
