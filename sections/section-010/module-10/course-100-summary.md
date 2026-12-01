# Summary

A folder becomes a Git repository in one of two ways. `git init` starts a new, empty history in a folder you already have. It creates the hidden `.git` folder and nothing else: your files stay as they are and show as untracked until you add them. `git clone <address>` copies an existing repository with its files and its whole history into a new folder named after the repository, or into the folder you name as a second argument.

The `.git` folder is the repository. Git manages every file in it, so you never edit them by hand. Deleting `.git` turns the folder back into a plain folder and deletes every commit, while the files in the working tree stay.

A clone remembers its source as the remote `origin`. `git remote -v` shows its address, and `git status` compares your branch with `origin/main`. Deleting a clone deletes only your copy.

Key facts to remember:

- `git status` in a plain folder ends with `fatal: not a git repository`; that is how you check before `git init`.
- `git init` in an existing repository is harmless: it prints `Reinitialized existing Git repository`.
- `git clone <address> <folder>` clones into the folder you name; Git refuses a folder that already has files.
- An address can be a folder path, an HTTPS address or an SSH address.

<!-- astrona:playground:destroy -->
