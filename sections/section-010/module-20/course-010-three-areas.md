# Working Tree, Staging Area And Repository

When you edit a file, Git notices, but it does not save anything. A change only becomes part of the history when you commit it, and before that you choose which changes the commit gets. This choice is the reason Git has three places for your work.

This page explains the three places and shows how `git status` tells you where each change is.

## The three places

- The **working tree** is the project folder: the files you see, open and edit. Git calls a changed file there **modified**, and a new file that Git has never stored **untracked**.
- The **staging area** holds the next commit while you build it. You put changes into it with `git add`. A change in the staging area is **staged**. Git also calls the staging area the **index**.
- The **repository** is the `.git` folder. It holds every commit you have made. `git commit` takes what is in the staging area and saves it there as a new commit.

![Diagram: three boxes from left to right, the working tree, the staging area and the repository; git add moves a change from the working tree into the staging area, git commit saves the staging area in the repository, and git restore --staged takes a change back out of the staging area](images/three-areas.svg)

The staging area is what lets you make a commit from some changes but not others. You can fix a typo and add a new file, and still save them as two separate commits.

## A clean start

Move into the `rover` repository and ask for its status:

```sh
cd ~/rover
git status
```

```text
On branch main
nothing to commit, working tree clean
```

`working tree clean` means all three places agree: every file in the folder is exactly as in the last commit.

## Make two changes

Add a line to `README.md`. `>>` appends text to the end of a file, where a single `>` would replace the whole file:

```sh
echo "Top speed: 5 km/h." >> README.md
```

Then create a new file, `battery.md`, with `nano battery.md`, and type these three lines:

```text
# Battery

Charge before each drive.
```

Save with Ctrl+O and Enter, and quit with Ctrl+X. Now ask for the status:

```sh
git status
```

```text
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   README.md

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	battery.md

no changes added to commit (use "git add" and/or "git commit -a")
```

Read it from the top. `Changes not staged for commit` lists tracked files that changed in the working tree but are not in the staging area: `README.md`. `Untracked files` lists files Git has never stored: `battery.md`. The last line says nothing is staged, so a commit now would have nothing to save. The lines in brackets are hints with the commands you can use next.

## The short form

The long output is good for learning. Once you know it, `git status --short` gives the same facts in one line per file:

```sh
git status --short
```

```text
 M README.md
?? battery.md
```

Each line starts with two columns. The left column is the staging area, the right column is the working tree:

| Code | Meaning |
|------|---------|
| ` M` | modified in the working tree, not staged |
| `M ` | modified and staged |
| `MM` | staged, then changed again in the working tree |
| `A ` | a new file, staged |
| `D ` | a removal, staged |
| `??` | untracked |

So ` M README.md`, with a space first, means the change to `README.md` is only in the working tree.

You now know where a change can be and how to read it. The next page moves changes into the staging area.

## Common pitfalls

> [!WARNING]
> - `git status` describes only the repository you are in. Run it from inside the project folder.
> - Saving a file in your editor does not save it in Git. Until you commit, the change exists only in the working tree.
> - In the short form, the position of the letter matters: `M ` is staged, ` M` is not.
