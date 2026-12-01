# Guided Practice: Start And Copy Repositories

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is set to `Lab Student`. Your home folder holds no repository yet. A sample project to clone waits at `/srv/git/bridge.git`, with three commits.

The terminal starts in another folder, so move to your home folder first:

```sh
cd ~
```

## Things to try

1. Make a folder `shuttle`, move into it and run `git status`. Read the error.
2. Run `git init`, then `ls -a`, `ls .git` and `git status`.
3. Create `README.md` with `echo "# Shuttle" > README.md` and see it listed as untracked.
4. Run `git init` a second time and read the message.
5. From your home folder, run `git clone /srv/git/bridge.git`, then `git log --oneline`, `git status` and `git remote -v` inside `bridge`.
6. Clone again into `bridge-copy`, then try to clone into `bridge` a second time and read the error.

## Clean up

`rm -rf ~/shuttle/.git` turns `shuttle` back into a plain folder. `rm -rf ~/bridge ~/bridge-copy` deletes the clones; the sample at `/srv/git/bridge.git` stays. The playground is removed when you finish the module.
