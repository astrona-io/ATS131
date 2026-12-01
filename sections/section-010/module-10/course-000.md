# Start A Repository: init And clone

Git can only record the history of a folder that is a repository. There are two ways to get one. You can turn a folder on your computer into a new repository, or you can copy a repository that already exists, for example the project of a team you join.

This module shows both ways. `git init` starts a new, empty history. `git clone` copies a whole repository, with every file and every commit. You also learn what the hidden `.git` folder is, and how to undo each step.

## What you will learn

After this module, you can:

- turn a folder into a Git repository with `git init`, and check the result with `git status`;
- explain what the `.git` folder holds and what happens when you delete it;
- copy an existing repository with `git clone`, into its default folder or a folder you name;
- recognise the remote `origin` that a clone remembers.

## How the module is laid out

**Start A New Repository With git init** turns an empty folder and a folder with files into repositories. **Copy A Repository With git clone** copies a sample project with its whole history. A graded lab follows the last part.

## Before you start

You need Git set up with your name and email address, as in the course Getting Started. You also need the terminal commands `cd`, `ls` and `mkdir`: `mkdir` makes a new folder.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43 installed and your Git identity already set. It has no repository in your home folder yet. A sample project to clone waits at `/srv/git/bridge.git`.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
