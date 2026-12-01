# Start One Repository And Clone Another

The folder `~/hangar-131-010-01-01` is a plain folder, not a repository. It holds a folder `logbook` with two files, `entries.md` and `crew.md`. A sample repository with two commits waits at `/srv/git/beacon.git`.

1. Turn `~/hangar-131-010-01-01/logbook` into a Git repository on the branch `main`. Keep its files.
2. Clone `/srv/git/beacon.git` into `~/hangar-131-010-01-01/beacon`, with its whole history.

You are done when `astrona submit --watch` shows every check passing. Do not make `~/hangar-131-010-01-01` itself a repository, and do not change the files in the clone.
