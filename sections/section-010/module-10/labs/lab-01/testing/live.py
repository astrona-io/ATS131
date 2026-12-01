# The lab's own checks. check.py runs this file with wants(), git(),
# commits(), changed_files(), as_student(), exists() and read() defined.
LOGBOOK = WORKSPACE + '/logbook'
BEACON = WORKSPACE + '/beacon'
SAMPLE = '/srv/git/beacon.git'


def guard():
    """The workspace folder itself must stay a plain folder."""
    assert not exists(WORKSPACE + '/.git'), WORKSPACE + ' itself must not be a repository'


def top_level(path):
    result = git_result('rev-parse', '--show-toplevel', repo=path)
    return result.stdout.strip() if result.returncode == 0 else None


if wants('logbook-repository'):
    guard()
    assert top_level(LOGBOOK) == LOGBOOK, 'logbook is not a Git repository of its own'
    branch = git('symbolic-ref', '--short', 'HEAD', repo=LOGBOOK)
    assert branch == 'main', 'logbook starts on the branch ' + branch + ', not main'
    for name in ['entries.md', 'crew.md']:
        assert exists(LOGBOOK + '/' + name), 'logbook/' + name + ' is missing'

if wants('beacon-clone'):
    guard()
    assert top_level(BEACON) == BEACON, 'No clone in ' + BEACON
    origin = git('remote', 'get-url', 'origin', repo=BEACON)
    assert origin == SAMPLE, 'beacon was not cloned from ' + SAMPLE
    expected = git('rev-parse', 'HEAD', repo=SAMPLE)
    assert git('rev-parse', 'HEAD', repo=BEACON) == expected, 'beacon does not hold the full history of the sample'
    assert status_lines(BEACON) == [], 'beacon has changes; a fresh clone has a clean working tree'
