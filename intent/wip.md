---
---

# Work In Progress

## DOING

- Nothing in flight.

## TODO

- **ST46aca38:** the history rewrite that removes a deny-listed name. It rewrites from 961bab74 on, so every tag from v1.4.7 to v1.5.3 moves. molt-cc dry-runs it in a scratch clone first. The act waits for hv's GO through the Desk (hv decision 59).
- **devbin 0.1.39 in Molt:** vc sent the Desk its plan at 05:18Z on 3 Dec, and the Desk puts it to hv. The sweep commits bin/.devbin 0.1.39. tests.yml takes option A (dispatch only, with a `macos` input; recommended), B (A and a `v*` tag trigger) or C (the input only). One push follows, then ST46aca38.
- **STeb98aaf/013f:** hv excludes `~/Devel` from Spotlight on gyges, by hand, when hv is next at gyges.
- **Issue Ib390f16:** bl0001's docs re-read and fixes, when hv says that it goes to print. Add: line 85 says the macOS GUI file carries PATH.
