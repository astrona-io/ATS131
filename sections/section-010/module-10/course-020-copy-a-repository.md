# Copy A Repository With git clone

When you join a project, it already has a repository with a history. You do not start a new one: you make your own full copy of it. `git clone` does this. It copies every file and every commit, and it remembers where the copy came from.

This page clones a sample project, looks at what you received, and shows how to clone into a folder name of your choice.

## Clone the sample project

Your playground holds a sample repository at `/srv/git/bridge.git`. A folder name that ends in `.git` usually means a repository without a working tree, as servers keep them. Here it is a folder on the same machine; for a project on a hosting service, you give a web address instead, as the end of this page shows.

Clone it from your home folder. `git clone` takes the address of the repository to copy:

```sh
cd ~
git clone /srv/git/bridge.git
```

```text
Cloning into 'bridge'...
done.
```

Git made a new folder named after the repository, `bridge`, without the `.git` ending. Move into it and list it:

```sh
cd bridge
ls -a
```

```text
.
..
.git
crew.md
flight-plan.md
```

Unlike `git init`, a clone brings files with it. They are the files of the newest commit, checked out into the working tree, ready to edit.

![Diagram: git init turns a plain folder into a new repository with an empty history; git clone copies an existing repository with its files, its whole history and the remote origin](images/init-and-clone.svg)

## The whole history came too

`git log --oneline` lists the commits, one per line, newest first:

```sh
git log --oneline
```

```text
650b187 Set the launch window
4c793af Add the crew list
ae05030 Add the flight plan
```

These are the same three commits, with the same IDs, as in the original. A clone is a full repository, not a link to the original, so you can read the whole history even without a network.

`git status` shows the clone is clean:

```sh
git status
```

```text
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
```

`working tree clean` means the files are exactly as in the newest commit. The second line mentions `origin`, the name of the place you cloned from.

## origin: where the clone came from

A clone remembers its source as a **remote**, a named address of another copy of the repository. `git clone` always names it `origin`. `git remote -v` lists the remotes with their addresses:

```sh
git remote -v
```

```text
origin	/srv/git/bridge.git (fetch)
origin	/srv/git/bridge.git (push)
```

`fetch` is the address Git gets new commits from, and `push` is the address it sends your commits to. Here both are the same. The course on working with others uses remotes in depth; for now, it is enough to know that `origin` points back to the source.

## Choose the folder name

Give a second argument to clone into a folder with another name:

```sh
cd ~
git clone /srv/git/bridge.git bridge-copy
```

```text
Cloning into 'bridge-copy'...
done.
```

Git refuses to clone into a folder that already exists and has files in it. This protects your work from being overwritten:

```sh
git clone /srv/git/bridge.git
```

```text
fatal: destination path 'bridge' already exists and is not an empty directory.
```

A wrong address fails before Git creates anything:

```sh
git clone /srv/git/missing.git
```

```text
fatal: repository '/srv/git/missing.git' does not exist
```

## Clone from a hosting service

On a real project, the address is a web address. Hosting services show it on the project page, in two forms:

```text
https://github.com/<owner>/<project>.git
git@github.com:<owner>/<project>.git
```

The first uses HTTPS, the second SSH. Both work with `git clone` exactly like the folder address above. The course on working with others explains how to log in over each one.

## Undo a clone

A clone is a normal folder. Delete it to remove the copy:

```sh
rm -rf ~/bridge-copy
```

This deletes only your copy. The original at `/srv/git/bridge.git` is not touched, and you can clone it again at any time.

You can now start a new repository with `git init` and copy an existing one with `git clone`. Try both in the lab.

## Common pitfalls

> [!WARNING]
> - Run `git clone` in the folder where the copy should go, not inside another repository. Check with `pwd` first.
> - The address comes first and the folder name second: `git clone <address> <folder>`.
> - Do not run `git init` inside a clone. The clone is already a repository, and Git only answers `Reinitialized existing Git repository`.
