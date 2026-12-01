# The lab's own checks. check.py runs this file with wants(), git(),
# commits(), changed_files(), as_student(), exists() and read() defined.
FIRST = 'Add the launch checklist'


def guard():
    """No commit was made, and the checklist change is staged."""
    require_repository()
    history = commits()
    assert len(history) == 1 and git('log', '-1', '--format=%s') == FIRST, 'Do not commit: the repository must still hold only its first commit'
    staged = git('diff', '--staged', '--name-only').split()
    assert staged == ['checklist.md'], 'Only checklist.md must be staged; staged now: ' + (', '.join(staged) or 'nothing')


def saved(name, args):
    path = WORKSPACE + '/' + name
    assert exists(path), 'Missing ' + path
    assert read(path).strip() == git(*args), name + ' does not match the current output of git ' + ' '.join(args)


if wants('checklist-staged'):
    guard()
    assert 'checklist.md' not in git('diff', '--name-only').split(), 'Part of the checklist change is not staged yet'
    assert '- Arm the camera' in git('show', ':checklist.md'), 'The staged checklist.md does not hold the edit'

if wants('mission-unstaged'):
    guard()
    assert 'Enceladus' in read(WORKSPACE + '/mission.md'), 'The edit to mission.md is gone from the working tree'
    assert git('diff', '--name-only').split() == ['mission.md'], 'mission.md must be the only file with unstaged changes'

if wants('staged-diff'):
    guard()
    saved('staged.diff', ['diff', '--staged'])

if wants('unstaged-diff'):
    guard()
    saved('unstaged.diff', ['diff'])
