# Rename Files With git mv

Git does not store renames as such. It sees that one file disappeared and another appeared with the same content, and calls that a rename. `git mv` renames a file and stages both halves in one step.

This page renames a file with `git mv`, then shows that a plain rename works too, with one more step.

## Rename with git mv

Continue in `engine`. Rename `notes.txt` to `ideas.txt`:

```sh
git mv notes.txt ideas.txt
git status
```

```text
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	renamed:    notes.txt -> ideas.txt

```

The rename is already staged. In the short form, `R` stands for renamed:

```sh
git status --short
```

```text
R  notes.txt -> ideas.txt
```

Commit it:

```sh
git commit -m "Rename the notes to ideas"
```

```text
[main a37c258] Rename the notes to ideas
 1 file changed, 0 insertions(+), 0 deletions(-)
 rename notes.txt => ideas.txt (100%)
```

`(100%)` means the content is the same in both names. If you also edit a file you rename, Git still finds the rename as long as most of the content is the same, and shows a lower number.

The source has to be a tracked file:

```sh
git mv missing.txt x.txt
```

```text
fatal: bad source, source=missing.txt, destination=x.txt
```

`git mv` also moves a file into a folder: `git mv ideas.txt docs/ideas.txt` moves it if the folder `docs` exists.

## A plain rename

You can also rename with the shell command `mv`, which moves or renames a file. Git then sees two separate changes:

```sh
mv ideas.txt idea2.txt
git status --short
```

```text
 D ideas.txt
?? idea2.txt
```

` D` is a deleted file and `??` a new untracked one. Stage both, and Git puts them together as a rename:

```sh
git add .
git status --short
```

```text
R  ideas.txt -> idea2.txt
```

The result is the same as with `git mv`. `git mv` only saves you the second step and the chance of forgetting one half: if you stage only the new file, the commit adds a copy and keeps the old file too.

To undo a staged rename before the commit, run `git mv` back the other way: `git mv idea2.txt ideas.txt`.

## Common pitfalls

> [!WARNING]
> - After a plain `mv`, stage both the removal and the new file. Staging only one half splits the rename into a copy or a lost file.
> - `git mv` stages the rename, but you still need `git commit` to save it.
> - The destination must not exist yet. Git refuses to overwrite a file with `git mv` unless you add `-f`.
