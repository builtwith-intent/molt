# Restart

## DOING

- **Molt's release round (hv decision 39):** molt-cc and molt-dc hold, folded for hv's estate compact. The Desk is held from 16:25Z.
  - cc-round, tip b6d0ce1d: its round 2 (01M8PK5GGW8H6S1RZX6RHWH3RY) waits for the bounce: agents.bats under bash 5, then the whole suite under bash 3.2. Its red and bash 5's other 661 passes stand.
  - dc-round2, tip 2944a400: green, ready to land (batch2-all 01M8PJK7JM9F6APN14ZBH6XG05, with batch 1's red and replay in 01M8PH61). dc's report, with what I15c45c6's as-built note needs: `~/Devel/scratch/molt-dc/20261130/report-round.md`. Land dc-round2 only: dc-round's tip still has the failing test.

## TODO

1. After the compact: run `/in-session` and its pickup as vc, then take devbin-vc's word on the bounce.
2. Land each stack on its green. Merge both in a scratch worktree with `--no-commit`, keep both sides of each conflict (CHANGELOG.md, lib/constants.sh, test/test_helper.bash, docs/guides/bootstrap-runbook.md, docs/guides/sleeve-agents.md), diff against each tested head, and replay on main.
3. At landing, record each package: `AC-<wp>.1` and `AT-<wp>.1` from the file:line in each handover; 78c2, 34e5, a5a1 and 48dd by evidence. Cancel STeb98aaf/5a84 with hv decision 40 as its reason. Write the as-built notes of I88123b6 and I15c45c6, and close both.
4. Ask hv for the cut. Molt's one push goes with it, and carries main's record commits and the devbin 0.1.37 sweep commit.
