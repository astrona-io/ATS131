# Summary

Git keeps your work in three places. The working tree is the project folder you edit. The staging area, also called the index, holds the next commit while you build it. The repository, the `.git` folder, holds every commit. `git add` copies a change from the working tree into the staging area, and `git commit` saves the staging area as a new commit. Only staged changes go into a commit.

`git status` tells you where each change is: `Changes to be committed` are staged, `Changes not staged for commit` are modified tracked files, and `Untracked files` are files Git has never stored. `git status --short` shows the same facts in two columns, the staging area on the left and the working tree on the right.

`git add <file>` stages one file, `git add .` stages every change from the current folder down, and `git add -p` asks about each hunk, so you can stage part of a file. `git restore --staged <file>` takes a file back out of the staging area and keeps your edits.

`git commit -m "<message>"` makes a commit from the staging area. `git log --oneline` lists the commits, newest first. Good commits each do one thing and have a short message that starts with a verb.

Key facts to remember:

- `M ` is staged, ` M` is not, `MM` is both, `??` is untracked.
- Quote the commit message.
- `git add` stages a file as it is now; edit it again and you must add it again.
- `git restore --staged` undoes `git add` without losing your edits.

<!-- astrona:playground:destroy -->
