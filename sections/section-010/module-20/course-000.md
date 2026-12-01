# Stage And Commit Changes

A commit is a saved snapshot of your project. Git does not save every change you make by itself: you decide what goes into each commit. To make that choice, Git keeps your work in three places, and moving a change from one place to the next is most of what you do with Git every day.

This module explains the three places, shows how to read `git status`, and teaches the two commands that move a change forward: `git add` and `git commit`. You also learn to split your work into small commits that each do one thing.

## What you will learn

After this module, you can:

- name the working tree, the staging area and the repository, and say what each one holds;
- read `git status` in its long form and in its short form, `git status --short`;
- stage changes with `git add <file>` and `git add .`, and take them back out with `git restore --staged`;
- save the staged changes with `git commit -m` and check the result with `git log --oneline`;
- stage only part of a file with `git add -p`.

## How the module is laid out

**Working Tree, Staging Area And Repository** introduces the three places and `git status`. **Stage Changes With git add** moves changes into the staging area and back. **Save Changes With git commit** turns the staging area into commits that each do one thing. A graded lab follows that part. **Stage Part Of A File With git add -p** splits the changes in one file into two commits.

## Before you start

You need a repository and the commands from the module Start A Repository: `git init`, `git clone` and `git status`. You also need a text editor in the terminal. The pages use `nano`: open a file with `nano <file>`, save with Ctrl+O and Enter, and quit with Ctrl+X.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43 installed and your Git identity set to `Lab Student`. Your home folder holds one repository, `rover`, with one commit that adds `README.md` and `route.md`.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
