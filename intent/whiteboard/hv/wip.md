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

- hv, 1 Dec 2026, first-hand in intent-vc's window (Intent hv directive 3), relayed estate-wide by devbin-vc and read by molt-vc by 17:18Z by date -u. devbin-vc's 'about 17:2xZ' was not read from a clock and is later than this read. hv's words: 'A note for any future UX/UI work on Intent (or literally any project with UX/UI changes). We need to run off the local build and I need to test and work with the changes before we bother doing a full release. That wasted about an hour pf release dance when I would have picked that miss up in a heartbeat as soon as I looked at the app. Let's not do that again. It takes 10 seconds to "use dev" or "use opt" to test something like this.' For Molt: once a UI or UX change is proven, put the local build on hv's machine with bin/devbin use dev or use opt, tell hv what to try, and book the final run and the cut only after hv's word. Harness screenshots do not replace hv's own look. (edited)

## Watch-outs

_(none)_

## Decisions

- hv, 23 Nov 2026, live in molt-vc's window, choosing among vc's options (the wording is vc's): the team profile stands for Molt. molt-vc asks hv in its own window, and tells devbin-vc, as the Desk, Molt's READY, START, END, CI read and rollout. Decision 49's 'everything through devbin-vc' (5 Nov) is withdrawn.
- hv, 23 Nov 2026, live in molt-vc's window, hv's words, after 1.4.7's cut had needed hv at gyges's iTerm2 window over Screen Sharing three times: 'This is bloody outrageous. There is no reason that I should have to run this manually via screen sharing. None at all.' Then, choosing among vc's options (the wording is vc's): a seat runs Molt's cuts on hv's word. hv says cut; molt-vc runs bin/devbin release vX.Y.Z --yes on rhadamanth, where gh works, or has gyges-sysadm open the iTerm2 window on gyges itself, so the gh token stays in the keychain. START and END still go to devbin-vc. It replaces decision 35's 'hv runs every cut' for Molt.
- hv, 23 Nov 2026, in devbin-vc's window at 17:54Z (relayed by devbin-vc, its decision 286; the wording is devbin-vc's): Molt is P0 at the Desk alongside Intent and devbin, so Molt's asks are granted with no relay needed. (edited)
- hv, 25 Nov 2026, live in molt-vc's window, read 14:55Z by date -u, and in molt-dc's window, read by 14:56Z by date -u (relayed by molt-dc), hv's words both times: 'devbin-vc is the pen and the desk. And we're working from the unified plan. Please sync in and follow instructions.' molt-vc takes its word from devbin-vc and the unified plan (~/Devel/scratch/estate-plan/PLAN.md), and Molt's seats take theirs from molt-vc. (edited)
- hv, 27 Nov 2026, in kovacs-sysadm's window at 16:17Z, hv's words 'Ok, go with the recs', relayed by kovacs-sysadm through devbin-vc and read by molt-vc by 19:13Z by date -u (the options' wording is kovacs-sysadm's): kovacs's resync-on-wake is a Molt change, a systemd-timesyncd drop-in (eg PollIntervalMaxSec=64) that each sleeve declares in Molt-matts. claude and herdr-core stay in ~/.local/bin on kovacs, outside brew.
- hv, 1 Dec 2026, in devbin-vc's window, read by 15:59:37Z by devbin-vc's date -u, relayed by devbin-vc (the wording is vc's, through devbin-vc): after each release, Molt pushes to local and upstream only, then tells zeop-sc that the release is out, with the tag and sha. zeop-sc pushes to the third remote, the other estate's, because zeop-sc owns that side. Molt does not push to that remote. It replaces decision 46. Molt main 779062a5 went to that remote from vc on 1 Dec, and vc told zeop-sc, so zeop-sc can check the remote against it. The remote's name stays unwritten.
- hv, 1 Dec 2026, in devbin-vc's window, read by 16:12:51Z by devbin-vc's date -u, relayed by devbin-vc (hv's words '2: a'; the options' wording is rhadamanth-sysadm's): A, keep the Pis as they are. farcaster and pihole get no GitHub key and no outbound ssh, as their molt.toml says. Each Pi refreshes by the route rhadamanth-sysadm runs: feed Molt-matts main over ssh from rhadamanth, run git pull in Molt, then run molt upgrade --no-pull. It replaces the deploy-key half of decision 48.
- hv, 1 Dec 2026, live in molt-vc's window, read by 17:39Z by date -u, choosing among vc's options for fold 29 (the wording is vc's): STeb98aaf/0962 (the proofs that closed issues owed), ad4d (hv's Karabiner check) and f60d (jormungandr's config move) are closed as no longer wanted. STeb98aaf/4b1b (kovacs's stale GLib keyfile) and b91c (the config-dir move's backups) are done now: vc asks devbin-vc for the sysadms' GOs after fold 29's bounce.
- hv, 2 Dec 2026, in devbin-vc's window, read by 07:31Z and 07:36Z by devbin-vc's date -u, relayed by devbin-vc (hv's words, then the options' wording, devbin-vc's): 'desk role, Gladstone, option A, go on Molt / Yep. gladstone-desk it is.' and 'I want to do the Molt change first so that I can start gladstone-sc asap.' Molt adds a desk role to molt agent, and an [[agent]] entry may write its own name ending in -<role> (issue I132caef). Then, to '(A) after the run is green, switch rhadamanth to Molt's dev build with bin/devbin use dev, or (B) cut Molt 1.5.2 first': 'a'.
- hv, 2 Dec 2026, in gladstone-desk's window, hv's words as relayed by gladstone-desk and recorded on the estate controller: 'Then I am assigning you The Desk across the whole estate here.' gladstone-desk holds estate control from 07:53:28Z by its date -u; molt-vc read it by 07:53Z by date -u. devbin-vc released control and works on devbin only. Molt asks gladstone-desk for slots, and gyges and kovacs matters reach hv through it. This replaces decision 25's 'devbin-vc is ... the desk'. Who holds the pen was not said.
- hv, 2 Dec 2026, in gladstone-desk's window, read by 08:01:58Z by gladstone-desk's date -u, relayed verbatim by gladstone-desk; molt-vc read it by 08:09Z by date -u. hv's words: 'We need to codify (somehow) that if I tell you something and then you tell another Claude, then that is The Word. I don't mind you clarifying things with me, but I don't want to have to constantly run around and tell multiple Claudes the same thing that I have already told you.' The reading is gladstone-desk's: when gladstone-desk relays hv's words verbatim with their time, that relay is hv's word, and the seat acts on it and does not ask hv to repeat it. The Desk's own go, with no hv words quoted, covers slots only. A permission check that still refuses the act goes back to the Desk, as a settings matter for hv.
- hv, 2 Dec 2026, live in molt-vc's window, read by 08:11Z by date -u, choosing among vc's options (the wording is vc's), after gladstone-desk relayed hv's '3: Yes' (08:10:54Z) as an order to put decision 54's relay rule into Claude text and to let every vc run git push: 'Text only, Molt-matts'. The rule goes into Molt-matts' config/agents/AGENTS.md.tmpl, the shared preamble of every sleeve agent. No permission setting changes: a vc still asks hv when its check prompts for git push.
- hv, 2 Dec 2026, in gladstone-desk's window, read by 09:08:57Z by gladstone-desk's date -u, relayed verbatim by gladstone-desk (decision 54); molt-vc read it by 09:09Z by date -u. hv's words: '2: B'. The option's wording is gladstone-desk's: 'Extend decision 381 to every vc. Each vc may push commits that touch only its own board and those events (intent/whiteboard/ and the canon events the whiteboard verbs write), after a clean scan for client names, with no word from you. A commit that touches any other path still needs your word. A project's stricter rule still stands, eg Gtools decision 73.' For Molt: molt-vc may push a commit that touches only intent/whiteboard/ and the canon events the wb verbs write, after a clean scan for client names. Every other push still needs hv's word. A refused permission check goes to the Desk.
- hv, 2 Dec 2026, in gladstone-desk's window, read by 10:01:43Z by gladstone-desk's date -u, relayed verbatim by gladstone-desk (decision 54); molt-vc read it by 10:02Z by date -u. hv's words: 'Option B paths: yes'. Decision 56 now also covers intent/.canon/ and intent/st/, the records that Intent's own verbs write (the wording is gladstone-desk's). molt-vc may push a commit that touches only intent/whiteboard/, intent/.canon/ and intent/st/, after a clean scan for client names. Code, config and other paths, intent/issues/ and intent/wip.md among them, still need hv's word.
- hv, 2 Dec 2026, in gladstone-desk's window, read by 11:50:19Z by gladstone-desk's date -u, relayed verbatim by gladstone-desk (decision 54); molt-vc read it by 11:59Z by date -u. hv's words: '1: A go now', '2: Yes, remove them'. The options' wording is vc's. STeb98aaf/4b1b: kovacs-sysadm found no keyfile on kovacs, so nothing was removed. STeb98aaf/b91c: rhadamanth-sysadm removed ~/.config/claude.molt-backup.20261023095216 and the 3 named files, and kept settings.json.molt-backup.20261125214057, backups/ and memory-backups/. gyges had none on the list. On hv's word in each sysadm's window: kovacs removed its 6 other Molt backups; gyges moved 16 older Molt backups to ~/.Trash. Both packages are done.
- hv, 2 Dec 2026, in gladstone-desk's window, read by 18:17:00Z by gladstone-desk's date -u, relayed verbatim by gladstone-desk (decision 54); molt-vc read it by 18:17Z by date -u. hv's words, choosing among options worded by vc and the Desk: 'Fix 6, cut, rewrite (Rec.)', 'Accept all (Recommended)' and 'Push and widen B (Rec.)'. cc and dc fix issues I80234a7, I72129b3, Iafd9db1, Ic5a6d21, I3589a97 and I0e46510 in worktrees. One booked test run follows, after the devbin 0.1.39 cut. The 1.5.3 cut, then the ST46aca38 history rewrite and force-push, each need hv's GO at the time, through the Desk. STeb98aaf/013f waits until hv is next at gyges. Each vc may push any seat's board-only commits after a clean client-name scan, with no new word from hv (this widens decisions 56 and 57). (edited)
- hv, 2 Dec 2026, in gladstone-desk's window, read by 19:46:52Z by gladstone-desk's date -u, relayed verbatim by gladstone-desk (decision 54); molt-vc read it by 19:47Z by date -u. hv's words: 'A: GO, cut with 0.1.38 (Rec.)'. The option's wording is vc's: do not upgrade devbin on rhadamanth until the Molt cut ends; Molt adds the workflow_dispatch trigger before its next cut. molt-vc cuts Molt 1.5.3 at 5b7faa29 with brew devbin 0.1.38, after 20:00Z, in a Desk slot. The Desk passes the tag and sha to zeop-sc at its morning bounce. ST46aca38 needs its own GO after the cut.

---

_Generated by Intent v3 from the whiteboard model. Do not edit this file -- it is rendered from the model, and `intent doctor` reports any hand-edit as skew._
