# See What Changed: git diff

Before you commit, you should know exactly what goes into the commit. `git status` tells you which files changed. `git diff` tells you which lines changed, and it can compare two different places: the working tree with the staging area, or the staging area with the last commit.

This module teaches you to read the output of `git diff` line by line, and to choose the right comparison. You also learn the habit that keeps mistakes out of your history: read the staged diff before every commit.

## What you will learn

After this module, you can:

- read the output of `git diff`: file headers, hunk headers, removed lines and added lines;
- get a short overview of the changes with `git diff --stat`;
- explain what `git diff` compares and what `git diff --staged` compares;
- check exactly what the next commit will hold before you commit.

## How the module is laid out

**Read The Output Of git diff** walks through a diff of two edited files. **Compare The Staging Area With git diff --staged** stages one file and shows how each command sees it. A graded lab follows the last part.

## Before you start

You need the module Stage And Commit Changes: the three places, `git status --short`, `git add` and `git restore --staged`.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43 installed and your Git identity set to `Lab Student`. Your home folder holds one repository, `probe`, with one commit that adds `checklist.md` and `mission.md`.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
