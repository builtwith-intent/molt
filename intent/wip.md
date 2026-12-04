---
---

# Work In Progress

## DOING

- **ST29c4320/9281, the release half, and Molt's part of the herdrtool cut-over (hv decisions 75 to 79):** Molt v1.5.5 is out. rhadamanth runs Molt 1.5.4 since 09:27Z, from hv's brew upgrade, and its floor is in place. cc's floor probe ran green there at 14:10Z (AC-9281239d.8). In the herdrtool window, vc lands and pushes Molt commit B and Molt-matts commit C. Then hv runs the herdrtool brew swap and one `molt upgrade` on rhadamanth (no sudo prompt expected). Then vc runs `molt doctor`. gyges, kovacs and Molt-matts commit 2 each wait for hv's word. Issue I889a7ad closes with it.

## TODO

- **ST29c4320/e01d:** the sandbox sizing is kept for later (hv decision 72). No build.
- **STeb98aaf/013f:** hv excludes `~/Devel` from Spotlight on gyges, by hand, when hv is next at gyges.
- **Issue Ib390f16:** bl0001's docs re-read and fixes, when hv says that it goes to print.
