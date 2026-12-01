# Summary

`git diff` shows changes line by line. Each changed file gets a block that starts with `diff --git a/<file> b/<file>`. `---` marks the old version and `+++` the new one. A hunk header such as `@@ -1,5 +1,6 @@` gives the start line and the number of lines in the old and new version. In the hunk, a line that starts with a space is unchanged context, `-` is a removed line and `+` an added line. An edited line shows as one removed and one added line.

The two commands compare different places. `git diff` compares the working tree with the staging area: the changes you have not staged yet. `git diff --staged`, also written `git diff --cached`, compares the staging area with the last commit: exactly what the next commit will save. Untracked files show in neither.

Key facts to remember:

- `git diff --stat` gives one line per file with the count of changed lines.
- `git diff <file>` limits the diff to one file.
- `MM` in `git status --short` means a file was edited again after `git add`; the newest edit is not staged.
- Before each commit, read `git status`, `git diff` and `git diff --staged`.

<!-- astrona:playground:destroy -->
