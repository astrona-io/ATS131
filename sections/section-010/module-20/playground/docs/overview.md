# Guided Practice: Stage And Commit Changes

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is set to `Lab Student`. Your home folder holds one repository, `rover`, with one commit that adds `README.md` and `route.md`. The working tree is clean.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/rover
```

## Things to try

1. Add a line to `README.md`, create `battery.md`, and compare `git status` with `git status --short`.
2. Stage `README.md` alone, then everything with `git add .`, then take `battery.md` back out with `git restore --staged battery.md`.
3. Commit `README.md` with `git commit -m`, then commit `battery.md` on its own, and read `git log --oneline`.
4. Run `git commit -m "Update"` with nothing staged and read the message.
5. Change lines 2 and 12 of `route.md`, stage only the first change with `git add -p route.md`, and look for `MM` in `git status --short`.
6. Commit the two changes in `route.md` as two commits.

## Clean up

Nothing needs cleaning up. Your commits stay in `rover` until the playground is removed when you finish the module.
