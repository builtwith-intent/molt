# Restart

## DOING

- ST29c4320/9281: cc builds the Molt half on branch st29-9281-floor in a worktree (hv decision 71). The plan is `~/Devel/scratch/molt-cc/20261203-floor-a/PLAN.md`. vc's GO covers cc's light runs in the worktree (`bin/devbin test suite` on claude, agents and ../molt) and one heavy run on the final branch (`bin/devbin test all`, with suite and bash32). Each run is booked with the Desk first.

## TODO

1. At session start, or after a compact: run `/in-session` and its pickup as vc. gladstone-desk holds the Desk (hv decision 53): ask it for slots, and act on its verbatim relay of hv's words (hv decision 54). Who holds the pen was not said.
2. When cc sends the final branch: read the diff and the run against the plan and AC-9281239d.1 to .5, and land it on main. Run no test of your own.
3. 9281's release half, e01d, issue Ib390f16 and STeb98aaf/013f each wait on hv's word or their own condition.
4. Before every push: fetch upstream and run the Desk's shared scan, whose command is in vc's memory. It must exit 0. Molt pushes to local and upstream only (hv decision 49). vc may push a commit that touches only intent/whiteboard/, intent/.canon/ and intent/st/, after a clean scan (hv decisions 56, 57 and 59). Any other push needs hv's word. After each release, zeop-sc gets the tag and sha, and pushes to the other estate's remote. Molt never pushes there. Never write that remote's name.
