# Save Three Changes As Three Commits

The repository `~/rover-131-010-02-01` has one commit. Its working tree holds three unrelated changes that are not staged: a typo fix in `README.md`, a new file `battery.md`, and a new step at the end of `route.md`.

1. Commit the change to `README.md` alone, with the message `Fix the typo in the README`.
2. Commit `battery.md` alone, with the message `Add the battery notes`.
3. Commit the change to `route.md` alone, with the message `Add the sample drop to the route`.

You are done when `astrona submit --watch` shows every check passing. Make exactly these three commits, each changing only its one file, and leave the working tree clean.
