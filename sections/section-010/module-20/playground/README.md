# Stage And Commit Changes Playground

Author README for the ungraded playground. The guide is in `docs/overview.md`.

The playground runs one QEMU VM from the `24.04-cks` image of
[qcow2-base-image](https://github.com/astrona-io/qcow2-base-image), which
ships git 2.43.0. The image reference is set once, in `config.yaml`.
`bootstrap/setup.sh` runs inside the VM as the `astrona` user. It sets
student's Git identity (`Lab Student`, branch `main`, editor `nano`) and
creates `/home/student/rover` with one commit (`README.md`, a 13-line
`route.md`) with a fixed author and date. Steps 2 and 12 of `route.md` are
far apart so that `git add -p` offers two hunks.
The helper functions of `scripts/ci/lab-files/vm-helpers.sh` are inlined,
because astrona copies only this file into the VM.

The learner logs in as `student` with
`astrona ssh astro-ats-131-playground-010-02`. `validate.sh` only checks that
the example repository is in place; the playground grades nothing.

Not run end to end yet: the outputs on the pages were captured with git 2.43.0
in an Ubuntu 24.04 container built the same way.
