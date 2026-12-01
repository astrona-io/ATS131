# Ignore Files With .gitignore

Some files are made by your tools, not by you: compiled programs, test reports, log files. They change every time you build or run the project, and anyone can make them again. They do not belong in the history. A `.gitignore` file lists them, and Git then leaves them out of `git status` and `git add`.

This page ignores a build folder and log files in the `engine` repository.

## Files Git keeps telling you about

Move into `engine` and look around. `ls -a` lists hidden files too:

```sh
cd ~/engine
ls -a
```

```text
.
..
.git
README.md
build
engine.py
local.env
notes.txt
run.log
```

```sh
git status
```

```text
On branch main
Untracked files:
  (use "git add <file>..." to include in what will be committed)
	build/
	run.log

nothing added to commit but untracked files present (use "git add" to track)
```

`build/` holds the output of a build, and `run.log` is written each time the program runs. Git lists both as untracked every time, and `git add .` would commit them.

## Write a .gitignore file

`.gitignore` is a plain text file in the top folder of the repository. Each line is a pattern. Create it with `nano .gitignore` and type two lines:

```text
build/
*.log
```

| Pattern | Matches |
|---------|---------|
| `build/` | the folder `build` and everything in it; the slash at the end means it matches folders only |
| `*.log` | every file whose name ends in `.log`, in any folder; `*` stands for any text |
| `local.env` | every file with exactly this name |
| `# text` | nothing: a line that starts with `#` is a comment |

Save, quit and check the status:

```sh
git status --short
```

```text
?? .gitignore
```

`build/` and `run.log` are gone from the list. They are still in the folder: Git only stopped telling you about them. The new `.gitignore` file itself shows as untracked.

## See what is ignored, and why

`--ignored` adds the ignored files to the status, marked with `!!`:

```sh
git status --short --ignored
```

```text
?? .gitignore
!! build/
!! run.log
```

`git check-ignore -v` tells you which line of which file ignores a path:

```sh
git check-ignore -v build/engine.bin run.log
```

```text
.gitignore:1:build/	build/engine.bin
.gitignore:2:*.log	run.log
```

Each line gives the file, the line number and the pattern, then the path it matched. For a path that is not ignored, the command prints nothing and ends with exit code 1:

```sh
git check-ignore -v README.md
```

## Git refuses to add ignored files

```sh
git add run.log
```

```text
The following paths are ignored by one of your .gitignore files:
run.log
hint: Use -f if you really want to add them.
hint: Turn this message off by running
hint: "git config advice.addIgnoredFile false"
```

Nothing is staged. `git add .` skips ignored files without a word. `-f` would force the file in, but if you need that often, the pattern is wrong.

## Commit the .gitignore file

The `.gitignore` file is a normal file of the project. Commit it, so that everyone who clones the project ignores the same files:

```sh
git add .gitignore
git commit -m "Ignore build output and logs"
```

```text
[main 035a09d] Ignore build output and logs
 1 file changed, 2 insertions(+)
 create mode 100644 .gitignore
```

```sh
git status
```

```text
On branch main
nothing to commit, working tree clean
```

The working tree is clean, even though `build/` and `run.log` are still in the folder.

## .gitignore does not touch tracked files

A pattern only works for files Git does not track yet. `local.env` was committed in the first commit. Add `local.env` as a third line in `.gitignore`, then change the file:

```sh
echo "local.env" >> .gitignore
echo "TEST_MODE=off" > local.env
git status --short
```

```text
 M .gitignore
 M local.env
```

Git still reports the change to `local.env`, because the file is tracked. To make the pattern work for a file that is already committed, you first stop tracking it. The next page shows how.

## Common pitfalls

> [!WARNING]
> - The file name is `.gitignore`, with a dot at the start and no extension. `gitignore.txt` does nothing.
> - Put `.gitignore` in the top folder of the repository and commit it. An uncommitted `.gitignore` works only on your computer.
> - Adding a tracked file to `.gitignore` changes nothing for that file. Use `git rm --cached` first.
