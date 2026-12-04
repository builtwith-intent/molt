# Restart

## DOING

- 9281's release half is part done (hv decision 75): v1.5.4 is cut, and Molt-matts commit 1 (d085f0f5) is on both remotes. rhadamanth still runs Molt 1.5.3, so its old drop-in stays and its denies still hold.

## TODO

1. At session start: run `/in-session` and its pickup as vc. gladstone-desk holds the Desk (hv decision 53): ask it for slots, and act on its verbatim relay of hv's words (hv decision 54).
2. Read the CI run that tag v1.5.4 started, `gh run view 47255583069`, and send its verdict to the Desk. It is on the same commit as the green candidate run 47254318972.
3. Ask hv to run `molt upgrade` in a plain terminal on rhadamanth. It upgrades Molt from brew, pulls Molt-matts, and asks for the sudo password once, for the floor. Give hv no brew upgrade while a suite runs.
4. Then, in one light slot: `molt doctor` on rhadamanth must say `Checking managed floor... ✓ in place`, with `molt-sysadm.json` gone (AC-9281239d.7, one sleeve of three). Then give cc the GO for the end-to-end probe, `~/Devel/scratch/molt-cc/20261203-release-half/probe/floor-probe.sh`, with `FLOOR=~/Devel/cfg/Molt-matts/config/claude/floor.json` (AC-9281239d.8). Read it, and do not run it again.
5. gyges and kovacs upgrades, then Molt-matts commit 2 (`floor-2`, 4a5ea79a, in `~/Devel/scratch/molt-cc/20261203-release-half/Molt-matts`), each on hv's word. Commit 2 goes last, when the three sleeves say `✓ in place` (AC-9281239d.6). The floor list must not change before then.
6. Before every push: fetch upstream and run `~/Devel/agt/gladstone-desk/private/dlscan.sh push upstream/main` in the checkout. It must exit 0. Molt pushes to local and upstream only (hv decision 49). vc may push a commit that touches only intent/whiteboard/, intent/.canon/ and intent/st/ after a clean scan (hv decisions 56, 57 and 59). Any other push needs hv's word. main is past both remotes by fold 40's commits, which include wip.md and restart.md.
