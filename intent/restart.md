# Restart

## DOING

_(none)_

## TODO

1. At session start: run `/in-session` and its pickup as vc. gladstone-desk holds the Desk (hv decision 53): ask it for slots, and act on its verbatim relay of hv's words (hv decision 54).
2. ST29c4320/9281 is done (hv decisions 75 to 83). rhadamanth runs Molt 1.5.5, and gyges and kovacs run 1.5.4. On all three, `molt doctor` reads the managed floor as in place. Molt-matts main is d81fcfd on both remotes. Issue I889a7ad is closed. Issue I7a3acc2 (A5, XS) removes the old drop-in's removal step when one more Molt release has gone out.
3. kovacs: hv logs out of its desktop and back in, to clear doctor's env warning ("1 of 21 published, not yet in the session: env"). gyges and kovacs re-render their agent homes from d81fcfd at their next routine upgrade, each on hv's word in its sysadm's window.
4. cc keeps `~/Devel/scratch/molt-cc/20261203-release-half/probe/`, because AC-9281239d.8's evidence names `floor-verdict.tsv` there. The Molt-matts clone beside it is spent, and cc removes it.
5. Before every push: fetch upstream and run `~/Devel/agt/gladstone-desk/private/dlscan.sh push upstream/main` in the checkout. It must exit 0. Molt pushes to local and upstream only, and tells zeop-sc of each release with its tag and sha (hv decision 49). vc may push a commit that touches only intent/whiteboard/, intent/.canon/ and intent/st/ after a clean scan (hv decisions 56, 57 and 59). Any other push needs hv's word.
