# Your First Repository

You have Git installed and set up. Now you put it to work. This section shows how to get a repository, how to save your work in it step by step, how to see exactly what you changed, and how to keep files out of the history that do not belong there.

The section starts with the two ways to get a repository. `git init` starts a new, empty history in a folder you already have. `git clone` copies a repository that already exists somewhere else, with all its files and its whole history.

Next comes the most important idea in everyday Git: a change goes through three places. You edit files in the working tree, you choose what goes into the next commit by adding it to the staging area, and `git commit` saves that choice in the repository. You learn to read `git status`, to add one file, every file or only part of a file, and to write commits that each do one thing.

Then you learn to read a diff. `git diff` shows the changes you have not staged yet, and `git diff --staged` shows what your next commit will hold. Reading both before every commit is the habit that keeps mistakes out of the history.

Last, you learn to tell Git which files to leave alone with a `.gitignore` file, how to stop tracking a file without deleting it, and how to remove and rename files so Git understands what happened.

## What you will learn

When you finish this section, you will be able to:

- Create a repository with `git init` and copy one with `git clone`.
- Explain the working tree, the staging area and the repository, and read `git status` in its long and short form.
- Stage changes with `git add <file>`, `git add .` and `git add -p`, and save them with `git commit -m`.
- Compare the working tree with the staging area using `git diff`, and the staging area with the last commit using `git diff --staged`.
- Ignore files with `.gitignore`, and remove, untrack and rename files with `git rm`, `git rm --cached` and `git mv`.
