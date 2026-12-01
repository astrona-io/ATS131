# Start A New Repository With git init

A new project starts as a plain folder. Git does not watch a folder just because it exists: you have to tell Git to start a history there. The command for this is `git init`, short for initialise.

This page makes a new folder, turns it into a repository, looks at what `git init` created, and shows how to undo it.

## A plain folder is not a repository

Make a new folder for a project called `shuttle` and move into it. `mkdir` makes a folder:

```sh
cd ~
mkdir shuttle
cd shuttle
```

Ask Git about the folder with `git status`. This command describes the state of a repository, and you will use it more than any other Git command:

```sh
git status
```

```text
fatal: not a git repository (or any of the parent directories): .git
```

`fatal` means Git stopped. The folder is not a repository, and none of the folders above it is one either, so Git has nothing to report.

## Turn the folder into a repository

Run `git init` inside the folder:

```sh
git init
```

```text
Initialized empty Git repository in /home/student/shuttle/.git/
```

Git created a hidden folder named `.git` inside `shuttle`. A name that starts with a dot is hidden, so plain `ls` does not show it. `ls -a` shows all files, hidden ones too:

```sh
ls -a
```

```text
.
..
.git
```

`.` is the folder itself and `..` is the folder above it. `.git` is the new part. It is the repository: every commit, every branch and every setting of this project will live in it. The rest of the folder is the **working tree**, the files you see and edit.

Run `git status` again:

```sh
git status
```

```text
On branch main

No commits yet

nothing to commit (create/copy files and use "git add" to track)
```

Now Git answers. You are on the branch `main`, because you set `init.defaultBranch` to `main` when you set up Git. A branch is a named line of commits; the course on branches explains them. The repository has no commits yet, and the last line tells you the next step: create files and use `git add`.

## Look inside .git, but do not edit it

You can list the folder like any other:

```sh
ls .git
```

```text
HEAD
branches
config
description
hooks
info
objects
refs
```

Git manages every file in here. `objects` will hold your files and commits, `refs` the names of your branches, and `config` the settings of this one repository. You never need to edit these files by hand, and a wrong edit can break the repository. Use Git commands instead.

## A folder that already has files

Most projects do not start empty. You can run `git init` in a folder that already holds files. Create a file in `shuttle` and look at the status:

```sh
echo "# Shuttle" > README.md
git status
```

```text
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	README.md

nothing added to commit but untracked files present (use "git add" to track)
```

`echo` prints text, and `>` writes it into the file `README.md`. Git sees the file but calls it **untracked**: it is in the working tree, but it is not part of the history yet. `git init` never adds or changes your files. It only creates `.git`. You save the file in a commit in the next module.

You can also give `git init` the name of a folder. Git then creates the folder if it does not exist and starts the repository inside it, so `git init shuttle` from your home folder does the same as `mkdir`, `cd` and `git init`.

## Run git init twice

Running `git init` in a folder that is already a repository is safe. Git keeps everything and only says so:

```sh
git init
```

```text
Reinitialized existing Git repository in /home/student/shuttle/.git/
```

## Undo git init

To turn the repository back into a plain folder, delete the `.git` folder. `rm -rf` removes a folder and everything in it, without asking:

```sh
cd ~
rm -rf shuttle/.git
git -C shuttle status
```

```text
fatal: not a git repository (or any of the parent directories): .git
```

`git -C shuttle` runs the command as if you were inside `shuttle`. Your files, such as `README.md`, are still there. Only the history is gone. In a new repository with no commits, you lose nothing. In a repository with commits, deleting `.git` deletes the whole history, so do it only when you mean it.

You now have a new repository whenever you need one. Often, though, the project already exists somewhere else. The next page copies one.

## Common pitfalls

> [!WARNING]
> - Run `git init` in the project folder, not in your home folder. A repository in your home folder makes every file below it part of one huge project, and `git status` then lists them all as untracked.
> - Do not start a repository inside another one. Git then treats the inner folder in a special way. Check with `git status` before you run `git init`: it must say `not a git repository`.
> - Deleting `.git` deletes every commit of the project. The files in the working tree stay, but their history is gone.
