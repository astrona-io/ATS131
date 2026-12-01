# Summary

A `.gitignore` file in the top folder of the repository lists files Git should leave alone. Each line is a pattern: `build/` matches a folder, `*.log` every file that ends in `.log`, and a line that starts with `#` is a comment. Ignored files vanish from `git status`, `git add .` skips them, and `git add <file>` refuses them. `git status --ignored` lists them with `!!`, and `git check-ignore -v <path>` names the file, line and pattern that ignore a path. Commit `.gitignore` so everyone ignores the same files.

A pattern only works for untracked files. To stop tracking a committed file and keep it on disk, run `git rm --cached <file>`, add the file to `.gitignore` and commit. The file stays in older commits, so a committed secret must be changed.

`git rm <file>` deletes a file and stages the removal. Before the commit, `git restore --staged <file>` and then `git restore <file>` bring it back. `git rm` refuses a file with changes that are not committed.

`git mv <old> <new>` renames a file and stages the rename, shown as `R` in `git status --short`. A plain `mv` works too, once you stage both the removal and the new file.

Key facts to remember:

- `build/` ignores a folder; `*.log` ignores files by ending.
- `git rm --cached` keeps the file on disk; `git rm` deletes it.
- Every removal and rename needs a commit.
- `rename notes.txt => ideas.txt (100%)` means the content did not change.

<!-- astrona:playground:destroy -->
