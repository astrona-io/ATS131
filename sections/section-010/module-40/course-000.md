# Ignore, Remove And Move Files

Not every file in a project folder belongs in the history. A build makes output files, programs write logs, and your own machine may need a settings file with local values. If you commit these by mistake, everyone who clones the project gets them. And when you delete or rename a file, Git has to learn about it too.

This module shows how to tell Git which files to leave alone with a `.gitignore` file, how to stop tracking a file that was committed by mistake without deleting it, and how to remove and rename tracked files with `git rm` and `git mv`.

## What you will learn

After this module, you can:

- write a `.gitignore` file with folder names and patterns such as `*.log`, and commit it;
- check why a file is ignored with `git check-ignore -v`, and list ignored files with `git status --ignored`;
- stop tracking a file and keep it on disk with `git rm --cached`;
- remove a tracked file with `git rm`, and recover it before the commit;
- rename a tracked file with `git mv`.

## How the module is laid out

**Ignore Files With .gitignore** ignores build output and logs. **Remove Files With git rm And git rm --cached** removes a file from the project and stops tracking a file that should never have been committed. **Rename Files With git mv** renames a file and shows what Git does with a plain rename. A graded lab follows the last part.

## Before you start

You need the module Stage And Commit Changes: `git status --short`, `git add`, `git commit -m` and `git restore --staged`.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43 installed and your Git identity set to `Lab Student`. Your home folder holds one repository, `engine`, with one commit. The folder also holds build output in `build/` and a log file, `run.log`, that are not committed.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
