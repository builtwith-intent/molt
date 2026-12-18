# Restart

## DOING

- Molt is quiesced on hv's word (hv decision 92, vc hold 20). No seat starts work or asks for a slot until hv gives Molt work again.

## TODO

1. At session start: run `/in-session` and its pickup as vc. gladstone-desk holds the Desk (hv decision 53): ask it for slots, and act on its verbatim relay of hv's words (hv decision 54).
2. Keep `~/Devel/scratch/molt-cc/20261203-release-half/probe/`: AC-9281239d.8's evidence names it.
3. Before every push: fetch upstream and run `~/Devel/agt/gladstone-desk/private/dlscan.sh push upstream/main` in the checkout. It must exit 0. Molt pushes to local and upstream only, and tells zeop-sc of each release with its tag and sha (hv decision 49). Until hv lifts hv decision 98 (10 Dec 2026), every push needs hv's direct word, a board-only one included. After that, vc may push a commit that touches only intent/whiteboard/, intent/.canon/ and intent/st/ after a clean scan (hv decisions 56, 57 and 59), and any other push needs hv's word.
4. Molt's main holds 18 Dec 2026 record commits that are on neither upstream nor local. Push them on hv's word, after the scan in TODO 3.
