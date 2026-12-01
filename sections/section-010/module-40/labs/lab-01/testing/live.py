# The lab's own checks. check.py runs this file with wants(), git(),
# commits(), changed_files(), as_student(), exists() and read() defined.
FIRST = 'Add the engine control script'
KEPT = ['README.md', 'engine.py', 'notes.txt']


def guard():
    """The first commit is still the root of the history, and .gitignore is committed."""
    require_repository()
    history = commits()
    assert history and git('log', '-1', '--format=%s', history[-1]) == FIRST, 'The first commit was changed or removed'
    assert len(history) > 1, 'Nothing is committed yet'
    return git('ls-tree', '-r', '--name-only', 'HEAD').split()


def ignored(path):
    return git_result('check-ignore', '--quiet', path).returncode == 0


if wants('build-ignored'):
    tracked = guard()
    assert '.gitignore' in tracked, '.gitignore is not committed'
    for path in ['build/engine.bin', 'build/report.txt', 'run.log', 'crash.log']:
        assert ignored(path), 'Git does not ignore ' + path
    assert not [p for p in tracked if p.startswith('build/') or p.endswith('.log')], 'Build output or a log file is committed'

if wants('env-untracked'):
    tracked = guard()
    assert 'local.env' not in tracked, 'local.env is still tracked in the newest commit'
    assert git_result('ls-files', '--error-unmatch', 'local.env').stdout == '', 'local.env is still tracked'
    assert ignored('local.env'), 'Git does not ignore local.env'
    path = WORKSPACE + '/local.env'
    assert exists(path) and read(path).strip() == 'TEST_MODE=on', 'local.env must stay on disk, unchanged'

if wants('clean-tree'):
    tracked = guard()
    for path in KEPT:
        assert path in tracked, path + ' is no longer tracked'
    assert status_lines() == [], 'Some changes are not committed yet'
