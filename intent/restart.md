# Restart

## DOING

- 9281's release half and Molt's part of the herdrtool cut-over (hv decisions 75 to 79). Molt v1.5.5 is out: tag v1.5.5 is at ccf2a94c, and its tag CI is green (run 47326843588). rhadamanth still runs Molt 1.5.3, so its old drop-in stays and its denies still hold. The team is quiesced on hv's word of 11:59Z, and the Desk gives no grants (hold 01M90ERA) until hv returns.

## TODO

1. At session start: run `/in-session` and its pickup as vc. gladstone-desk holds the Desk (hv decision 53): ask it for slots, and act on its verbatim relay of hv's words (hv decision 54). Start nothing until the Desk lifts its hold.
2. The herdrtool window runs in the order of the Herdrtool design (`~/Devel/prj/Herdrtool/intent/st/ST35d95d8e3c3813ca/design.md`, "The cut-over window") and the Desk's handover (`~/Devel/agt/gladstone-desk/work/20261204/herdrtool-handover.md`). After step 1's `hrdrcfg ls` record, land Molt commit B (109306eb, branch herdrtool-b in `$TMPDIR/molt-wt/herdrtool-b`) on main by replay only, never a merge: the branch holds the four pre-rebuild commits. Land Molt-matts commit C (a52bf974, branch herdrtool in `~/Devel/scratch/molt-cc/20261204-herdrtool`) in `~/Devel/cfg/Molt-matts` by fast-forward. Scan each, then push each to local and upstream (hv decision 79). Then tell cc to release its hold 20.
3. hv runs the herdrtool brew swap, then `molt upgrade` once on rhadamanth (sudo once), then `rm ~/.config/hrdrcfg`. Give hv no brew upgrade while a suite runs.
4. Then, in one light slot: `molt doctor` on rhadamanth must say `Checking managed floor... ✓ in place`, with `molt-sysadm.json` gone (AC-9281239d.7, one sleeve of three). Then give cc the GO and the slot for its floor probe (cc's hold 19, AC-9281239d.8). Read its result, and do not run it again. herdrtool-vc runs the `herdrtool cfg ls` check.
5. gyges and kovacs upgrades, then Molt-matts commit 2 (`floor-2`, 4a5ea79a, in `~/Devel/scratch/molt-cc/20261203-release-half/Molt-matts`), each on hv's word. Commit 2 goes last, when the three sleeves say `✓ in place` (AC-9281239d.6). The floor list must not change before then.
6. Before every push: fetch upstream and run `~/Devel/agt/gladstone-desk/private/dlscan.sh push upstream/main` in the checkout. It must exit 0. Molt pushes to local and upstream only, and tells zeop-sc of each release with its tag and sha (hv decision 49). vc may push a commit that touches only intent/whiteboard/, intent/.canon/ and intent/st/ after a clean scan (hv decisions 56, 57 and 59). Any other push needs hv's word. main is past both remotes by cc's two board commits and vc's quiesce fold, which carries wip.md and restart.md. They go to the remotes with B's push in the window.
