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
- hv, 1 Dec 2026, live in molt-vc's window, read 05:18Z by date -u, choosing among vc's options (the wording is vc's): Molt stops publishing PATH to launchd. com.molt.env.plist carries no PATH, and the env check stops comparing PATH; the other variables stay. cc builds it (S, STeb98aaf/ccdb) for the next Molt release.
- hv, 1 Dec 2026, in devbin-vc's window, read by 06:04Z by devbin-vc's date -u, relayed by devbin-vc (hv's words): 'B on rustup, GO on de4b, and yes, build the skill'. STeb98aaf/cce5 (option B, vc's wording): rustup goes on rhadamanth and gyges at the evening close, once devbin-vc says the Desk is quiet for the day. STeb98aaf/de4b: GO, run by the sysadm when farcaster and pihole can be reached. The skill is devbin-vc's estate-fold, with its source in Molt-matts config/claude/skills/estate-fold/.
- hv, 1 Dec 2026, live in molt-vc's window, read by 07:21Z by date -u, hv's words on the claude upgrade failure on rhadamanth: 'This is not acceptable something needs fixing.' Then, choosing among vc's options (the wording is vc's): cut 1.5.1 after 0776. cc builds STeb98aaf/0776, so an empty ~/.claude is not a fault. When it lands, vc pushes Molt to local and upstream and runs bin/devbin release v1.5.1 --yes on rhadamanth, with the Desk's slot and START and END through devbin-vc. 1.5.1 carries ccdb, 9a18 and 0776. (edited)
- hv, 1 Dec 2026, live in molt-vc's window, read by 09:50Z by date -u, hv's words: 'Ok, proceeed, but definitely fix that estate-fold problem.' Issue Ic25b945 is fixed now, not later: compact-cycle.zsh waits for the compact's own end line before it sends /in-session. dc builds it in Molt-matts.
- hv, 1 Dec 2026, live in molt-vc's window, read by 12:39Z by date -u, choosing among vc's options (the wording is vc's): 'Yes, it is my rule.' Molt's main goes to the other estate's remote as well as to local and upstream. zeop-sc renamed that remote on hv's word and pushed main to it at 12:33Z (bea2fab..d34d60e4). Its name stays unwritten on Molt's boards.
- hv, 1 Dec 2026, in devbin-vc's window, read by 14:40:22Z by devbin-vc's date -u, relayed by devbin-vc (hv's words 'A and A'; the second A is de4b, the options' wording is rhadamanth-sysadm's): STeb98aaf/de4b goes by the sysadm's local route. On farcaster and pihole, reset Molt to v1.5.1, push Molt-matts main over ssh from rhadamanth into each Pi's clone with no GitHub push, then run plain molt upgrade. The intent step is skipped, because the Pis have no brew, intent or claude. Turning dev-tools on stays a later Molt-matts edit on hv's word.
- hv, 1 Dec 2026, live in molt-vc's window, choosing all four of vc's options (the wording is vc's), hv's words 'Ok, do it.': (1) Pi deploy keys: rhadamanth-sysadm makes a key on farcaster and pihole, vc adds each to Molt-matts as a read-only deploy key with gh on rhadamanth, then each Pi runs a plain molt upgrade. (2) vc pushes Molt's main to local, upstream and the other estate's remote. (3) dc pushes Molt-matts ef5d68d. (4) STeb98aaf/cce5 runs now, not at the evening close: rustup on rhadamanth and gyges, with a Desk slot through devbin-vc. It replaces decision 43's timing for cce5.
- hv, 1 Dec 2026, in devbin-vc's window, read by 15:59:37Z by devbin-vc's date -u, relayed by devbin-vc (the wording is vc's, through devbin-vc): after each release, Molt pushes to local and upstream only, then tells zeop-sc that the release is out, with the tag and sha. zeop-sc pushes to the third remote, the other estate's, because zeop-sc owns that side. Molt does not push to that remote. It replaces decision 46. Molt main 779062a5 went to that remote from vc on 1 Dec, and vc told zeop-sc, so zeop-sc can check the remote against it. The remote's name stays unwritten.
- hv, 1 Dec 2026, in devbin-vc's window, read by 16:12:51Z by devbin-vc's date -u, relayed by devbin-vc (hv's words '2: a'; the options' wording is rhadamanth-sysadm's): A, keep the Pis as they are. farcaster and pihole get no GitHub key and no outbound ssh, as their molt.toml says. Each Pi refreshes by the route rhadamanth-sysadm runs: feed Molt-matts main over ssh from rhadamanth, run git pull in Molt, then run molt upgrade --no-pull. It replaces the deploy-key half of decision 48.

---

_Generated by Intent v3 from the whiteboard model. Do not edit this file -- it is rendered from the model, and `intent doctor` reports any hand-edit as skew._
