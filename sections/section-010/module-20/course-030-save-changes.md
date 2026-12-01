# Save Changes With git commit

`git commit` takes everything in the staging area and saves it in the repository as a new commit, together with your name, the date and a message. Only what is staged goes in. Changes that are only in the working tree stay there, untouched.

This page makes two commits, checks them in the history, and explains why each commit should do one thing.

## Commit the staged change

Continue in `rover`. `README.md` is staged and `battery.md` is untracked. Commit with a message. `-m` gives the message on the command line, in quotes:

```sh
git commit -m "Add the top speed"
```

```text
[main a898c67] Add the top speed
 1 file changed, 1 insertion(+)
```

The first line shows the branch, `main`, the short ID of the new commit and the message. Your ID is different, because it depends on the time of the commit. The second line counts the change: one file, one added line.

Look at the status:

```sh
git status --short
```

```text
?? battery.md
```

The commit took only `README.md`. `battery.md` was not staged, so it is still waiting in the working tree.

## A second commit

Stage and commit the battery notes:

```sh
git add battery.md
git commit -m "Add the battery notes"
```

```text
[main 57bf5b3] Add the battery notes
 1 file changed, 3 insertions(+)
 create mode 100644 battery.md
```

`create mode 100644 battery.md` means the commit adds a new file. `100644` is how Git writes a normal file that is not a program.

## See the history

`git log --oneline` lists the commits, newest first:

```sh
git log --oneline
```

```text
57bf5b3 Add the battery notes
a898c67 Add the top speed
2ec8a4a Add the rover notes
```

Without `--oneline`, `git log` shows the full ID, the author and the date of each commit:

```sh
git log
```

```text
commit 57bf5b318ba8fc11065bd6dda87026dcc8915bd5
Author: Lab Student <student@lab.example>
Date:   Tue Dec 1 11:49:36 2026 +0000

    Add the battery notes

commit a898c67ec217d51bbc674c1185115da2958e2ce0
Author: Lab Student <student@lab.example>
Date:   Tue Dec 1 11:49:36 2026 +0000

    Add the top speed

commit 2ec8a4a6fe40ae72cad836c7fb24668b41de5699
Author: Nova Reyes <nova@starfleet.example>
Date:   Tue Mar 10 09:00:00 2026 +0000

    Add the rover notes
```

Your two commits carry the identity of the playground, `Lab Student`, and today's date. If the log is longer than your screen, Git shows it in the pager: press `q` to quit. Now the status is clean again:

```sh
git status
```

```text
On branch main
nothing to commit, working tree clean
```

## Nothing to commit

With nothing staged, `git commit` makes no commit and tells you why:

```sh
git commit -m "Update the notes"
```

```text
On branch main
nothing to commit, working tree clean
```

When files are modified but not staged, the message ends with `no changes added to commit` instead. Either way, run `git add` first.

## One commit, one purpose

You could have saved both changes in one commit. Two commits are better, because each one does one thing. A history of single-purpose commits is easy to read, and later you can undo one change without undoing the other.

A good commit:

- holds one change that makes sense on its own, such as one fix or one new file;
- has a short message that says what the commit does, such as `Add the battery notes`, not `Update` or `stuff`;
- starts the message with a verb in the command form: `Add`, `Fix`, `Remove`, `Rename`.

If you leave out `-m`, Git opens your editor (`core.editor`, here `nano`) so you can type the message. Save and quit to finish the commit; quit without a message to cancel it.

To change the message of the last commit or add a forgotten file to it, see the course on undoing mistakes. Until then, a wrong commit is not lost work: it is just one more commit in the history.

## Common pitfalls

> [!WARNING]
> - Put the message in quotes. Without them, `git commit -m Add the top speed` takes only `Add` as the message and treats the other words as file names.
> - `git commit` saves only what is staged. Check `git status` first: changes under `Changes not staged for commit` will not be in the commit.
> - Each commit ID depends on the time, so your IDs never match the ones on the page. The messages and the order do.
