# ST4a973ea design: Molt moves to the builtwith-intent org

## Packages

| Label | Package                                                            | Who                                       | Size              |
| ----- | ------------------------------------------------------------------ | ----------------------------------------- | ----------------- |
| A     | 6963c955: Molt's tree names the builtwith-intent home              | dc                                        | S                 |
| B     | 5051327f: GitHub: Molt's repo and tap transfer to builtwith-intent | molt-vc, on hv's word                     | XS                |
| C     | 9b461030: Each sleeve moves to the new taps and the new remote     | molt-vc, and the sysadms through the Desk | XS per sleeve     |
| D     | 899fe78d: Molt 1.5.8 is cut from the new home                      | molt-vc, on hv's word                     | XS beyond the cut |
| E     | 78f4da75: Other teams hear of the move                             | molt-vc, through the Desk                 | XS                |

devbin's thread is ST5b95354 in devbin's repo: A tree (44a6f047), B transfers (2e46a1e9), C machines (dd31c5d4), D the tap's formula (4023eadc), E notices (e0564157). Intent's move, STb92d4cd in Intent's repo, is the template for both.

## 1. The names

| Thing             | Before                                   | After                                     |
| ----------------- | ---------------------------------------- | ----------------------------------------- |
| Source repository | github.com/matthewsinclair/molt          | github.com/builtwith-intent/molt          |
| Tap repository    | github.com/matthewsinclair/homebrew-molt | github.com/builtwith-intent/homebrew-molt |
| Tap               | `matthewsinclair/molt`                   | `builtwith-intent/molt`                   |
| Formula           | `matthewsinclair/molt/molt`              | `builtwith-intent/molt/molt`              |
| User stack        | github.com/matthewsinclair/molt-matts    | no change (hv decision 104)               |

devbin's two repositories, `devbin` and `homebrew-devbin`, move from matthewsinclair to builtwith-intent in the same way.

## 2. The method: a GitHub transfer

A transfer moves the repository with its history, issues and releases, and GitHub redirects the old web and git URLs to the new home. Read on 2026-12-11: neither Molt repository has a ruleset, branch protection, secret, variable, webhook, deploy key or environment, and Actions are on for both. hv's gh login is an admin of the builtwith-intent org. No remote is added: `upstream` moves to the new home, and `local` stays as it is.

## 3. Homebrew: how a sleeve moves

`brew update` follows GitHub's redirect (Homebrew 7.0.20, `Library/Homebrew/tap.rb`, `apply_redirected_remote!`). It moves the tap's folder from `Taps/matthewsinclair/homebrew-molt` to `Taps/builtwith-intent/homebrew-molt`, sets the new remote, rewrites the receipts of the installed formula, and drops the old name's trust entries. It keeps no alias for the old name: on rhadamanth, the folder of Intent's old tap is gone since 2026-12-10. This has two results:

1. After the move, the name `matthewsinclair/molt/molt` names no tap. Molt 1.5.7's `molt upgrade` asks brew about that name, so it fails. Molt 1.5.8 names `builtwith-intent/molt/molt` (package A), and each sleeve installs it with `brew upgrade molt`, by the short name.
2. Homebrew loads no formula from a tap that the user does not trust, and the move drops the old trust. Each sleeve trusts each new tap once.

Homebrew moves a tap only when git prints GitHub's "redirecting to" line (`update_remote_from_git_redirect!`), and git prints it only over https. Homebrew also refuses the move when the new name already has a trust entry. On rhadamanth on 2026-12-11, Molt's tap fetches over https, and devbin's tap fetches over ssh (devbin-vc's read, checked by molt-vc).

The steps for one sleeve, for both taps at once:

1. Read each tap's fetch URL: `git -C "$(brew --repository matthewsinclair/molt)" remote get-url origin`, and the same for `matthewsinclair/devbin`. Where a tap fetches over ssh, set it to the https URL of the old name, eg `git -C "$(brew --repository matthewsinclair/devbin)" remote set-url origin https://github.com/matthewsinclair/homebrew-devbin.git`.
2. Run `brew update`. It moves both taps.
3. Check that `brew tap` lists `builtwith-intent/molt` and `builtwith-intent/devbin`, and neither old name. If an old name is still there, run `brew update` again.
4. Run `brew trust builtwith-intent/molt builtwith-intent/devbin`. Never trust a new name before step 2.
5. Run `brew upgrade molt`. It installs 1.5.8.
6. Check: `brew info molt` and `brew info devbin` name the new taps, `molt --version` reads 1.5.8 from brew, `devbin --version` runs, and `molt doctor` passes.

Between steps 2 and 5, nobody on that sleeve runs `molt upgrade` or `molt maintain`. Molt's tap fetches over https, so any brew command that updates first moves it as soon as the transfer is done. If `brew update` prints "Refusing automatic redirect", stop and tell molt-vc. The fallback is the manual move: untap the old name, then tap and trust the new one.

## 4. Molt's tree (package A)

### What changes

| File                             | What                                                                                                 |
| -------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `lib/install.sh`                 | `MOLT_BREW_FORMULA` becomes `builtwith-intent/molt/molt`.                                            |
| `bin/bootstrap.sh`               | The `MOLT_REPO` default becomes `builtwith-intent/molt`.                                             |
| `bin/.devbin/config.yaml`        | `release.repo` becomes `builtwith-intent/molt`. The tap follows it.                                  |
| `packaging/homebrew/molt.rb`     | `homepage`, `url`, and the comment that names the tap.                                               |
| `README.md`                      | The CI badge and the install command.                                                                |
| `docs/guides/getting-started.md` | The install command, the upgrade text, the clone URL, the bootstrap URL and the `MOLT_REPO` default. |
| `intent/llm/ARCHITECTURE.md`     | The release text that names the tap.                                                                 |
| `test/install.bats`              | Each expected string that names the old formula.                                                     |
| `CHANGELOG.md`                   | A 1.5.8 entry: Molt moved, and the steps of §3 for a user.                                           |

### What stays, and why

- `.github/workflows/tests.yml` names no owner. The cut's CI dispatch follows `release.repo`.
- The taps of the other liberators (cldr, gtools, pplr and utilz) and their tests: those tools do not move now.
- `lib/newuser.sh` and `test/newuser.bats`: their comments name molt-matts, which stays.
- `docs/guides/bootstrap-runbook.md` line 257: it names Intent's old tap, for a sleeve that still has it.
- History: past CHANGELOG entries, issues, whiteboards and canon events stay as they are written.

Molt's tree names nothing of devbin's home, and devbin's tree names nothing of Molt's home (both read on 2026-12-11). So the two trees share no file. Molt-matts names neither home: its one hit is the molt-matts origin, which stays.

## 5. Sleeves (package C)

| Sleeve               | Brew                  | Molt clone                                                                                                    | Who                                 |
| -------------------- | --------------------- | ------------------------------------------------------------------------------------------------------------- | ----------------------------------- |
| rhadamanth           | §3                    | `~/Devel/prj/Molt`: `upstream` becomes `git@github.com-matthewsinclair:builtwith-intent/molt.git` (package B) | molt-vc                             |
| gyges                | §3                    | Any Molt clone: its GitHub remote names the new home                                                          | gyges-sysadm, through the Desk      |
| kovacs               | §3, in Linux Homebrew | None: brew only                                                                                               | kovacs-sysadm, through the Desk     |
| farcaster and pihole | None                  | The Molt clone: its https remote names the new home                                                           | rhadamanth-sysadm, through the Desk |

Each sysadm reads `git remote -v` first, and changes only a remote that names the old home. Each Molt-matts clone stays as it is.

## 6. Other teams (package E)

One notice goes through the Desk, for both moves, after the transfers. GitHub's redirect keeps the old links working, so no team must act at once. The notice lists the files of each team that name an old home. molt-vc sends that list to the Desk, and the list stays outside this repo. The notice also gives intent-vc the new URLs for the projects page that hv asked Intent to add to builtwithintent.dev.

## 7. The order of work, in one block

1. Now, with no outward act: molt-vc writes this thread, and devbin-vc writes devbin's thread. Each team's dc banks its package A in a worktree, unlanded, and runs the bank's own tests by name on a light slot.
2. hv reviews both threads.
3. On one word from hv, the cut-over window:
   1. Check that nothing runs against the four repositories: no cut, no CI run and no push.
   2. Each vc transfers its own two repositories (package B).
   3. Each vc points its checkout's `upstream` at the new home.
   4. molt-vc lands Molt's package A. devbin-vc lands devbin's package A, pushes main and republishes devbin's formula at its current tag.
   5. molt-vc books a heavy slot and cuts Molt 1.5.8 (package D). The cut pushes main and the tag, and publishes the formula to the new tap.
   6. molt-vc moves rhadamanth (§3).
   7. The joint check (§8), on rhadamanth.
4. On hv's word, through the Desk: gyges, kovacs and the Pis (package C).
5. The Desk sends the notice (package E).

## 8. The joint check

- `gh repo view` reads the four repositories at their new names.
- Each old web URL, git URL (`git ls-remote`) and raw bootstrap URL reaches the new home.
- Each checkout's `upstream/main` equals its pushed tip.
- On each sleeve, `brew info` names both new taps, and `molt --version` and `devbin --version` run from brew.

## 9. The decision for hv's review

hv's premise was config changes only. Molt also changes one constant, and cuts 1.5.8 to ship it (§3).

- Cut 1.5.8 in the window (recommended). Every sleeve can run `molt upgrade` again once it has moved. It costs one heavy slot on rhadamanth, and molt-vc runs it.
- Republish 1.5.7's formula only, as devbin does. It costs no cut. `molt upgrade` fails on each sleeve after its tap moves, until a later release ships the new name.

## 10. Sizes

A: S. B: XS. C: XS per sleeve. D: XS beyond the cut, with one heavy slot. E: XS.

## 11. Risks

- A sleeve whose tap moves before Molt 1.5.8 is in the new tap cannot run `molt upgrade` until it runs §3 step 5. Any brew command that updates first can move the tap. The window keeps this time short.
- The raw bootstrap URL (`raw.githubusercontent.com/matthewsinclair/molt/main/bin/bootstrap.sh`) may not follow the transfer. The check reads it, and package A gives the new URL in the guide.
- A push to the old URL between steps 3.2 and 3.3 goes through GitHub's redirect. The window has no other pushes.
