#!/usr/bin/env bash
# timesyncd.sh — Liberator: systemd-timesyncd's drop-in, from the sleeve's repo
# Frees a guest VM from a clock that lags after its host sleeps (Molt hv
# decision 30, 27 Nov 2026; STeb98aaf/6e03).
#
# When rhadamanth sleeps, Parallels pauses kovacs, and the guest sees no
# suspend, so systemd-timesyncd lags by the time slept until its next poll, up
# to 34 min. A sleeve keeps its drop-in in the user repo, as
# instances/<host>/timesyncd.conf (eg [Time] and PollIntervalMaxSec=64), and
# molt puts it at molt.conf in MOLT_TIMESYNCD_DIR, root-owned, through sudo,
# then restarts systemd-timesyncd, which reads its drop-ins only as it starts.
# A sleeve that keeps no drop-in has nothing to install. Linux only:
# systemd-timesyncd runs on the Linux sleeves.

# The one file molt writes in timesyncd's drop-in directory.
_timesyncd_dropin() { echo "${MOLT_TIMESYNCD_DIR}/molt.conf"; }

# The sleeve's drop-in in its user repo, instances/<host>/timesyncd.conf.
# Fails, printing nothing, when the sleeve keeps none or has no user repo.
_timesyncd_source() {
  local f
  f="$(molt_instance_file timesyncd.conf)" || return 1
  [[ -f "$f" ]] || return 1
  echo "$f"
}

# What stands between the sleeve's drop-in $1 and systemd-timesyncd reading
# it, one fault per line. No output when the drop-in in place is the
# sleeve's, byte for byte, and the service is active.
_timesyncd_faults() {
  local src="$1" dropin
  dropin="$(_timesyncd_dropin)"
  if [[ ! -f "$dropin" ]]; then
    echo "$(molt_tilde "$dropin") is missing"
  elif ! cmp -s "$src" "$dropin"; then
    echo "$(molt_tilde "$dropin") differs from $(molt_tilde "$src")"
  fi
  if ! command -v systemctl &>/dev/null; then
    echo "systemctl is not installed, so no systemd-timesyncd reads the drop-in"
  elif ! systemctl is-active --quiet systemd-timesyncd; then
    echo "systemd-timesyncd is not active"
  fi
}

timesyncd_check() {
  local src
  if [[ "$(molt_platform)" != linux ]]; then
    molt_debug "timesyncd: only applicable on Linux"
    return 0
  fi
  if ! src="$(_timesyncd_source)"; then
    molt_info "timesyncd: this sleeve keeps no instances/<host>/timesyncd.conf, so there is nothing to install"
    return 0
  fi
  molt_report_faults molt_info "" timesyncd "$(_timesyncd_faults "$src")"
}

timesyncd_install() {
  local src dropin out
  if [[ "$(molt_platform)" != linux ]]; then
    molt_debug "timesyncd: only applicable on Linux"
    return 0
  fi
  if ! src="$(_timesyncd_source)"; then
    molt_info "timesyncd: this sleeve keeps no instances/<host>/timesyncd.conf, so there is nothing to install"
    return 0
  fi
  dropin="$(_timesyncd_dropin)"
  if ! out="$(molt_sudo_install "$src" "$dropin")"; then
    molt_error "timesyncd: $out"
    return 1
  fi
  if ! sudo systemctl restart systemd-timesyncd; then
    molt_error "timesyncd: systemctl could not restart systemd-timesyncd, so it has not read $(molt_tilde "$dropin")"
    return 1
  fi
  molt_report_faults molt_error "" timesyncd "$(_timesyncd_faults "$src")" || return 1
  molt_info "Liberator complete: timesyncd"
}

timesyncd_verify() {
  local src interval
  if [[ "$(molt_platform)" != linux ]]; then
    return 0
  fi
  src="$(_timesyncd_source)" || return 0
  molt_report_faults molt_error "VERIFY FAIL: " timesyncd "$(_timesyncd_faults "$src")" || return 1
  if interval="$(timedatectl show-timesync --property=PollIntervalMaxUSec --value 2>/dev/null)" && [[ -n "$interval" ]]; then
    molt_info "Verified: systemd-timesyncd reads $(molt_tilde "$(_timesyncd_dropin)"), and polls at most every $interval"
  else
    molt_info "Verified: systemd-timesyncd reads $(molt_tilde "$(_timesyncd_dropin)")"
  fi
}
