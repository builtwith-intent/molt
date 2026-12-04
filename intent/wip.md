---
---

# Work In Progress

## DOING

- **ST29c4320/9281, the release half, and Molt's part of the herdrtool cut-over (hv decisions 75 to 82):** Molt v1.5.5 is out. rhadamanth, gyges and kovacs run Molt 1.5.4, and all three have the floor in place. cc's floor probe ran green on rhadamanth (AC-9281239d.8), and `molt doctor` reads the floor as in place on gyges and kovacs. In the herdrtool window, vc pushed Molt commit B (594875e9) and Molt-matts commit C (6232553). Next, hv runs the herdrtool brew swap and one `molt upgrade` on rhadamanth (no sudo prompt expected). Then vc runs `molt doctor` there. Molt-matts commit 2 goes last, on hv's word. Issue I889a7ad closes with it.

## TODO

- **ST29c4320/e01d:** the sandbox sizing is kept for later (hv decision 72). No build.
- **STeb98aaf/013f:** hv excludes `~/Devel` from Spotlight on gyges, by hand, when hv is next at gyges.
- **Issue Ib390f16:** bl0001's docs re-read and fixes, when hv says that it goes to print.
