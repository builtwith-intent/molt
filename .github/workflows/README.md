# CI Workflows

## Workflows

### tests.yml: the test workflow

Runs on a push of a `v*` tag and on demand only. A push to a branch or a pull request starts no run. `bin/devbin ci --ref <ref>` asks for a run on a branch or a tag, and `--macos` adds the macOS job. A cut starts its candidate's run itself, by a dispatch on `candidate/<tag>` with no input, and tags nothing until that run is green. The cut's own gates, on the Mac that cuts, are the release's macOS leg. A newer run for the same event and ref cancels an older one.

| Job          | Runner        | Runs                        | What it does                                                                                        |
| ------------ | ------------- | --------------------------- | --------------------------------------------------------------------------------------------------- |
| test-linux   | ubuntu-latest | every run                   | Installs bats-core 1.12.0 from source, and zsh, then runs `bats test/*.bats test/liberators/*.bats` |
| test-macos   | macos-15      | when a dispatch asks        | Installs bats-core with Homebrew, then runs the same suite                                          |
| shellcheck   | ubuntu-latest | every run                   | Runs `shellcheck -x` over `bin/molt`, `lib/*.sh` and `liberators/*.sh`; any finding fails the job   |
| test-summary | ubuntu-latest | unless the run is cancelled | Fails unless test-linux and shellcheck passed, and test-macos passed if asked for or skipped if not |

## Badge

[README.md](../../README.md) carries the status badge for `tests.yml`.

## Running Tests Locally

From the dev checkout:

```bash
bin/molt test                             # ShellCheck, then every test
bin/molt test zsh                         # ShellCheck, then one liberator's tests
PATH=/bin:$PATH bin/molt test             # the same under macOS's /bin/bash 3.2
bin/devbin test all                       # both, as every release's gates run them
bats test/*.bats test/liberators/*.bats   # bats directly, without ShellCheck
```

## Troubleshooting

- **bats not found**: `brew install bats-core` on macOS, or install it from source on Linux.
- **ShellCheck findings**: the shellcheck job fails on any, and `molt test` runs no tests until ShellCheck is clean. `shellcheck -x bin/molt lib/*.sh liberators/*.sh` lists them.
- **A failure on one platform only**: check the liberator's platform-specific code, and run the suite under `/bin/bash` 3.2 as well, since CI's macOS job runs only when a dispatch asks for it (`bin/devbin ci --macos`).
