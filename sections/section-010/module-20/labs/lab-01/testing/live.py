# The lab's own checks. check.py runs this file with wants(), git(),
# commits(), changed_files(), as_student(), exists() and read() defined.
FIRST = 'Add the rover notes'


def new_commits():
    """The commits made on top of the first commit, oldest first."""
    require_repository()
    history = commits()
    assert history, 'The repository has no commits'
    first = history[-1]
    assert git('log', '-1', '--format=%s', first) == FIRST, 'The first commit was changed or removed'
    return list(reversed(history[:-1]))


def single_purpose(message, path, text):
    """Exactly one new commit has this message, changes only path, and holds text."""
    matches = [c for c in new_commits() if git('log', '-1', '--format=%s', c) == message]
    assert len(matches) == 1, 'Expected one commit with the message "' + message + '"'
    assert changed_files(matches[0]) == [path], 'The commit "' + message + '" must change ' + path + ' and nothing else'
    assert text in git('show', matches[0] + ':' + path), 'The commit "' + message + '" does not hold the new ' + path


if wants('readme-commit'):
    single_purpose('Fix the typo in the README', 'README.md', 'Notes for the Europa rover.')

if wants('battery-commit'):
    single_purpose('Add the battery notes', 'battery.md', 'Charge before each drive.')

if wants('route-commit'):
    single_purpose('Add the sample drop to the route', 'route.md', '4. Drop the sample at the lander')

if wants('clean-history'):
    made = new_commits()
    assert len(made) == 3, 'Expected exactly three new commits, found ' + str(len(made))
    assert status_lines() == [], 'Some changes are not committed yet'
