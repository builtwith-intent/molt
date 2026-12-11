# ST4a973ea design: Molt moves to the builtwith-intent org

This is the one plan for both moves, Molt's and devbin's (the Desk's order, 2026-12-11). devbin's thread, ST5b95354 in devbin's repo, points to it.

## Packages

| Label | Package                                                            | Who                                       | Size              |
| ----- | ------------------------------------------------------------------ | ----------------------------------------- | ----------------- |
| A     | 6963c955: Molt's tree names the builtwith-intent home              | dc                                        | S                 |
| B     | 5051327f: GitHub: Molt's repo and tap transfer to builtwith-intent | molt-vc, on hv's word                     | XS                |
| C     | 9b461030: Each sleeve moves to the new taps and the new remote     | molt-vc, and the sysadms through the Desk | XS per sleeve     |
| D     | 899fe78d: Molt 1.5.8 is cut from the new home                      | molt-vc, on hv's word                     | XS beyond the cut |
| E     | 78f4da75: Other teams hear of the move                             | molt-vc, through the Desk                 | XS                |
| F     | 3c115645: The project index and Molt-flynn name the new homes      | molt-vc                                   | XS                |

devbin's packages: A tree (44a6f047), B transfers (2e46a1e9), C machines (dd31c5d4), D the tap's formula (4023eadc), E notices (e0564157). In both threads, D is how the formula reaches the new tap: Molt cuts 1.5.8, and devbin republishes its formula at its current tag. The sites are intent-vc's, and they reach intent-vc through package E. Intent's move, STb92d4cd in Intent's repo, is the template for both threads.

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

A transfer moves the repository with its history, issues and releases, and GitHub redirects the old web and git URLs to the new home. `upstream` moves to the new home, no remote is added, and `local` stays as it is. Intent's move used the same method.

Read on 2026-12-11: neither Molt repository has a ruleset, branch protection, secret, variable, webhook, deploy key or environment, and Actions are on for both. hv's gh login is an admin of the builtwith-intent org.

Nobody makes a repository, a fork or a tap at an old address after the transfer. A new repository at an old address ends GitHub's redirect.

## 3. Homebrew: how a sleeve moves

`brew update` follows GitHub's redirect (Homebrew 7.0.20, `Library/Homebrew/tap.rb`, `apply_redirected_remote!`). It moves the tap's folder from `Taps/matthewsinclair/homebrew-molt` to `Taps/builtwith-intent/homebrew-molt`, sets the new remote, rewrites the receipts of the installed formula, and drops the old name's trust entries. It keeps no alias for the old name: on rhadamanth, the folder of Intent's old tap is gone since 2026-12-10. This has two results:

1. After the move, the name `matthewsinclair/molt/molt` names no tap. Molt 1.5.7 asks brew about that name in `molt upgrade`, so it fails, and a full-name brew command can tap the old name again. Molt 1.5.8 names `builtwith-intent/molt/molt` (package A), and each sleeve installs it with `brew upgrade molt`, by the short name.
2. Homebrew loads no formula from a tap that the user does not trust, and the move drops the old trust. Each sleeve trusts each new tap once.

Homebrew moves a tap only when git prints GitHub's "redirecting to" line (`update_remote_from_git_redirect!`), and git prints it only over https. Homebrew also refuses the move when the new name already has a trust entry. On rhadamanth on 2026-12-11, Molt's tap fetches over https, and devbin's tap fetches over ssh.

The steps for one sleeve, for both taps at once:

1. Read each tap's fetch URL. Where a tap fetches over ssh, set it to the https URL of the old name.
2. Run `brew update`. It moves both taps.
3. Check that `brew tap` lists `builtwith-intent/molt` and `builtwith-intent/devbin`, and neither old name. If an old name is still there, run `brew update` again.
4. Run `brew trust builtwith-intent/molt builtwith-intent/devbin`. Never trust a new name before step 2.
5. Run `brew upgrade molt`. It installs 1.5.8.
6. Check: `brew info molt` and `brew info devbin` name the new taps, `molt --version` reads 1.5.8 from brew, `devbin --version` runs, and `molt doctor` passes.

Between steps 2 and 5, nobody on that sleeve runs `molt upgrade`, `molt maintain` or `molt resleeve`. Molt's tap fetches over https, so any brew command that updates first moves it as soon as the transfer is done. If `brew update` prints "Refusing automatic redirect", stop and tell molt-vc. The fallback is the manual move: untap the old name, then tap and trust the new one.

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

### The tap (checked for Intent's first fault)

Intent's tap named its old tap in a `depends_on` line, which no redirect covers. Molt's tap holds one formula, `Formula/molt.rb`, and a `README.md`, and no cask. Read on 2026-12-11: the formula's one `depends_on` is `"bash" => :build`, and the README names no old home. The formula's `homepage` and `url` name the old home: the 1.5.8 publish renders them again with the new home (package D). Package B reads the tap again before the transfer.

### Each tree is its team's

Molt's tree names nothing of devbin's home, and devbin's tree names nothing of Molt's home (both read on 2026-12-11). So the two trees share no file, and neither team changes the other's tree. Molt-matts names neither home: its one hit is the molt-matts origin, which stays.

## 5. Sleeves (package C)

| Sleeve               | Brew                  | Molt clone                                                                                                    | Who                                 |
| -------------------- | --------------------- | ------------------------------------------------------------------------------------------------------------- | ----------------------------------- |
| rhadamanth           | §3                    | `~/Devel/prj/Molt`: `upstream` becomes `git@github.com-matthewsinclair:builtwith-intent/molt.git` (package B) | molt-vc                             |
| gyges                | §3                    | Any Molt clone: its GitHub remote names the new home                                                          | gyges-sysadm, through the Desk      |
| kovacs               | §3, in Linux Homebrew | None: brew only                                                                                               | kovacs-sysadm, through the Desk     |
| farcaster and pihole | None                  | The Molt clone: its https remote names the new home                                                           | rhadamanth-sysadm, through the Desk |

gyges and kovacs get one sysadm round each, for both moves, on hv's word through the Desk. Each sysadm reads `git remote -v` first, and changes only a remote that names the old home. Each Molt-matts clone stays as it is.

### The exact commands, for each host

On rhadamanth, gyges and kovacs, paste these lines in this order. Each line is exact, so nobody types a tap name.

```
git -C "$(brew --repository matthewsinclair/molt)" remote get-url origin
git -C "$(brew --repository matthewsinclair/devbin)" remote get-url origin
```

If a line printed an `ssh://` URL, paste the matching line here, and skip the other:

```
git -C "$(brew --repository matthewsinclair/molt)" remote set-url origin https://github.com/matthewsinclair/homebrew-molt.git
git -C "$(brew --repository matthewsinclair/devbin)" remote set-url origin https://github.com/matthewsinclair/homebrew-devbin.git
```

Then:

```
brew update
brew tap
brew trust builtwith-intent/molt builtwith-intent/devbin
brew upgrade molt
brew info molt
brew info devbin
molt --version
devbin --version
molt doctor
```

`brew tap` must list `builtwith-intent/molt` and `builtwith-intent/devbin`, and neither old name, before the trust line runs.

On farcaster and pihole, in the Molt clone, set the remote only if `git remote -v` names the old home:

```
git remote -v
git remote set-url origin https://github.com/builtwith-intent/molt.git
git pull --ff-only
molt upgrade --no-pull
```

## 6. Other teams (package E)

One notice goes through the Desk, for both moves, after the transfers. devbin sends no notice of its own. GitHub's redirect keeps the old links working, so no team must act at once. The notice names the new homes, and gives each team the files of its own that name an old home. molt-vc sends the file list to the Desk, and the list stays outside this repo. Molt's seats change none of these files.

The teams, read on 2026-12-11:

- intent-vc: the content of the sites that name an old home, and the new URLs for the projects page that hv asked Intent to add to builtwithintent.dev. Molt and devbin change no site file.
- agentic-engineering-vc: its course text quotes Molt's home and its clone command.
- zeop-sc: the source of its mirror of Molt and devbin, and its own files that name either home.
- Baize's team: its learning docs give Molt's home and its clone command.
- Arca's team: its config README names devbin's home (devbin's list).

These stay, because they are history: Herdrtool's thread design and rhadamanth-sysadm's archived handover.

## 7. The order of work, in one block

1. Now, with no outward act: molt-vc writes this thread, and devbin-vc writes devbin's thread. Each team's dc banks its package A in a worktree, unlanded, and runs the bank's own tests by name on a light slot. devbin's dc also proves the render of devbin's formula.
2. hv reviews both threads.
3. On one word from hv, the cut-over window:
   1. Check that nothing runs against the four repositories: no cut, no CI run and no push. molt-vc reads Molt's tap again (§4).
   2. Each vc transfers its own two repositories (package B). Then each vc reads its new repositories' settings and rulesets.
   3. Each vc points its checkout's `upstream` at the new home.
   4. molt-vc lands Molt's package A. devbin-vc lands devbin's package A, pushes main and republishes devbin's formula at its current tag.
   5. molt-vc books a heavy slot and cuts Molt 1.5.8 (package D). The cut pushes main and the tag, and publishes the formula to the new tap.
   6. molt-vc moves rhadamanth (§5), which moves devbin's tap too, and tells devbin-vc.
   7. molt-vc runs the project index (package F). Then the joint check (§8), on rhadamanth: each vc reads its own part.
4. On hv's word, through the Desk: one sysadm round each on gyges and kovacs, then the Pis (package C).
5. The Desk sends the one notice (package E).

## 8. The joint check

- `gh repo view` reads the four repositories at their new names.
- Each old web URL, git URL (`git ls-remote`) and raw bootstrap URL reaches the new home.
- Each checkout's `upstream/main` equals its pushed tip.
- On each sleeve, `brew info` names both new taps, and `molt --version` and `devbin --version` run from brew.
- The project index names the new homes.

## 9. Decisions for hv's review

1. hv's premise was config changes only. Molt also changes one constant, and cuts 1.5.8 to ship it (§3).
   - Cut 1.5.8 in the window (recommended). Every sleeve can run `molt upgrade` again once it has moved. It costs one heavy slot on rhadamanth, and molt-vc runs it.
   - Republish 1.5.7's formula only, as devbin does. It costs no cut. `molt upgrade` fails on each sleeve after its tap moves, until a later release ships the new name.
2. Molt-flynn's `AGENTS.md` names Intent's old repository. The Desk gave the fix to Molt, but hv decision 101 did not cover Molt-flynn, and it is flynn's repository.
   - molt-vc changes the line to the new home, and pushes it to Molt-flynn's own repository in the window (recommended).
   - Leave it: GitHub's redirect keeps the link working.

## 10. Sizes

A: S. B: XS. C: XS per sleeve. D: XS beyond the cut, with one heavy slot. E: XS. F: XS.

## 11. Risks

- A sleeve whose tap moves before Molt 1.5.8 is in the new tap cannot run `molt upgrade` until it runs §3 step 5. Any brew command that updates first can move the tap. The window keeps this time short.
- The raw bootstrap URL (`raw.githubusercontent.com/matthewsinclair/molt/main/bin/bootstrap.sh`) may not follow the transfer. The check reads it, and package A gives the new URL in the guide.
- A push to the old URL between steps 3.2 and 3.3 goes through GitHub's redirect. The window has no other pushes.

## 12. Faults from Intent's move, and where this plan checks each one

| Fault in Intent's move                                                               | The check here                                                                                |
| ------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------- |
| The tap named the old tap in a `depends_on` line.                                    | §4, the tap; package B reads it again before the transfer.                                    |
| Molt's liberator named the old formula, so `molt resleeve` tapped the old tap again. | §3: Molt 1.5.8 names the new formula, and no sleeve runs `molt resleeve` before it has 1.5.8. |
| Each host had to trust the new tap by hand, and a typo first trusted a wrong name.   | §5: one list of exact lines for each host.                                                    |
| A ruleset can fail to move.                                                          | Step 3.2: each vc reads its new repositories' settings and rulesets. Molt's had none.         |
| A repository at an old address ends the redirect.                                    | §2: nobody makes one.                                                                         |
| The notice reached only some teams.                                                  | §6: the list is written here, at the start, and the Desk sends it once.                       |
