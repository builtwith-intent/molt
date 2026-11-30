---
node: hv
name: Hypervisor
role: hypervisor
session_id: none
heartbeat_at: 2026-09-21 15:40Z
status: active
focus: "(new workstream -- not yet started)"
claims: []
---

# Hypervisor (hv)

## DOING

_(none)_

## TODO

_(none)_

## Holds

_(none)_

## Standing directives

_(none)_

## Watch-outs

_(none)_

## Decisions

- hv, 23 Nov 2026, live in molt-vc's window, choosing among vc's options (the wording is vc's): the team profile stands for Molt. molt-vc asks hv in its own window, and tells devbin-vc, as the Desk, Molt's READY, START, END, CI read and rollout. Decision 49's 'everything through devbin-vc' (5 Nov) is withdrawn.
- hv, 23 Nov 2026, live in molt-vc's window, hv's words, after 1.4.7's cut had needed hv at gyges's iTerm2 window over Screen Sharing three times: 'This is bloody outrageous. There is no reason that I should have to run this manually via screen sharing. None at all.' Then, choosing among vc's options (the wording is vc's): a seat runs Molt's cuts on hv's word. hv says cut; molt-vc runs bin/devbin release vX.Y.Z --yes on rhadamanth, where gh works, or has gyges-sysadm open the iTerm2 window on gyges itself, so the gh token stays in the keychain. START and END still go to devbin-vc. It replaces decision 35's 'hv runs every cut' for Molt.
- hv, 23 Nov 2026, in devbin-vc's window at 17:54Z (relayed by devbin-vc, its decision 286; the wording is devbin-vc's): Molt is P0 at the Desk alongside Intent and devbin, so Molt's asks are granted with no relay needed. (edited)
- hv, 25 Nov 2026, live in molt-vc's window, read 14:55Z by date -u, and in molt-dc's window, read by 14:56Z by date -u (relayed by molt-dc), hv's words both times: 'devbin-vc is the pen and the desk. And we're working from the unified plan. Please sync in and follow instructions.' molt-vc takes its word from devbin-vc and the unified plan (~/Devel/scratch/estate-plan/PLAN.md), and Molt's seats take theirs from molt-vc. (edited)
- hv, 27 Nov 2026, in kovacs-sysadm's window at 16:17Z, hv's words 'Ok, go with the recs', relayed by kovacs-sysadm through devbin-vc and read by molt-vc by 19:13Z by date -u (the options' wording is kovacs-sysadm's): kovacs's resync-on-wake is a Molt change, a systemd-timesyncd drop-in (eg PollIntervalMaxSec=64) that each sleeve declares in Molt-matts. claude and herdr-core stay in ~/.local/bin on kovacs, outside brew.
- hv, 28 Nov 2026, on closing Molt's two sessions for the day. hv's words in molt-vc's window, read by 18:21Z by date -u: 'if there is nothing else, then we can close'. In molt-dc's window, read by 18:20Z (relayed by molt-dc): 'If there is nothing left, then we can close.' In devbin-vc's window (relayed by devbin-vc): 'push what we can', read by 18:21Z, and 'Do we need molt-* any more?' and 'If not, lets close it.', read by 18:22Z. Then hv chose two options in devbin-vc's question dialog (the options' wording is devbin-vc's). 'Edit, push, close (Recommended)', read by 18:30Z: each seat edits its own record that names the other estate's remote, an unstarted thread records the history rewrite, molt-vc pushes main to local and upstream only, and both seats release. 'Push now, dc edits later (Recommended)', read by 18:33Z, because molt-dc's session had ended: dc edits its message of 25 Nov at its next session, from a board message in dc's inbox. For Molt, these replace the eighth cycle's 'Do not release'. (edited)
- hv, 29 Nov 2026, in devbin-vc's window, read by 15:16Z by date -u (relayed by devbin-vc, its decision 415), hv's words: '1. a; 2. a; 3. a'. The questions and options are devbin-vc's wording. For Molt: (1) devbin's dev, opt and brew contract keeps its rule that a tool's scripts read the manifest's name and the runtime set from .devbin-tool and hold no copy. Molt fixes its code at its next release, with ST0cce65f (S), on a Molt issue that molt-vc files. No Molt release goes for it now. (2) Molt drops its own molt version verb in that same release, and the contract keeps its rule that a tool carries no version verb. (3) is kovacs-sysadm's, not Molt's: it removes the kovacs probe's two scratch folders.
- hv, 29 Nov 2026, by the question dialog in devbin-vc's window, which devbin-vc read by 15:41Z by date -u (relayed by devbin-vc, its decision 416). hv chose devbin-vc's recommended option of each, and the wording is devbin-vc's. 'Stay local (Recommended)': Molt's record commits db95954c and cd3adc89 stay local until Molt's next real push, so no extra CI cycle runs now. 'Close after records (Recommended)': molt-vc records the answers, leans its board, releases it, and tells devbin-vc that it is ready to close.
- hv, 30 Nov 2026, in agentic-engineering-vc's window (its hv decision 201, relayed by agentic-engineering-vc at 14:51Z by its clock, read by molt-vc by 14:56Z by date -u; the wording is agentic-engineering-vc's): an attendee's Molt finding goes to a Molt session. On the course's WSL2 devvm, AppArmor is disabled at boot, molt resleeve installs molt's sandbox profile, the load fails, and the agents liberator reports a failure. molt-vc filed it as issue I88123b6, for Molt's next release.
- hv, 30 Nov 2026, live in molt-vc's window by its question dialog, read by 14:58Z by date -u, choosing 'Now, dc and cc (Recommended)' (the wording is molt-vc's): Molt's next release round starts now, with one release for all of Molt's open code work: I88123b6, I15c45c6, ST0cce65f's 8 open packages, and STeb98aaf's f942, 6e03, 3e6c and 5a84. hv starts molt-dc and molt-cc. They build in worktrees, split by remit: dc the install and CI items, cc the liberators. One proof run when the Desk's hold lifts, then molt-vc lands, and the cut goes on hv's word.

---

_Generated by Intent v3 from the whiteboard model. Do not edit this file -- it is rendered from the model, and `intent doctor` reports any hand-edit as skew._
