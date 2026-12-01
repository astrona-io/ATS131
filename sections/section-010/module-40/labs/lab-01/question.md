# Ignore A Build Folder And Untrack A File

The repository `~/engine-131-010-04-01` has one commit, which tracks `README.md`, `engine.py`, `local.env` and `notes.txt`. A build left the untracked folder `build/` and the log file `run.log` in the working tree.

1. Make Git ignore the folder `build/` and every file whose name ends in `.log`, with a `.gitignore` file in the top folder of the repository.
2. Stop tracking `local.env` and make Git ignore it. Keep the file on disk with its current content.
3. Commit these changes. `README.md`, `engine.py` and `notes.txt` stay tracked.

You are done when `astrona submit --watch` shows every check passing. Commit no file from `build/` and no `.log` file, and leave the working tree clean.
