# Guided Practice: Ignore, Remove And Move Files

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is set to `Lab Student`. Your home folder holds one repository, `engine`, with one commit that tracks `README.md`, `engine.py`, `local.env` and `notes.txt`. The folder also holds build output in `build/` and a log file, `run.log`, that are not committed.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/engine
```

## Things to try

1. Write a `.gitignore` with `build/` and `*.log`, then compare `git status --short` with `git status --short --ignored`.
2. Run `git check-ignore -v build/engine.bin run.log`, and try `git add run.log`.
3. Commit `.gitignore`.
4. Add `local.env` to `.gitignore`, stop tracking it with `git rm --cached local.env`, and check that the file is still on disk.
5. Remove `notes.txt` with `git rm`, then get it back with `git restore --staged notes.txt` and `git restore notes.txt`.
6. Rename a file with `git mv`, then rename it again with plain `mv` and stage both halves with `git add .`.

## Clean up

Nothing needs cleaning up. Your commits stay in `engine` until the playground is removed when you finish the module.
