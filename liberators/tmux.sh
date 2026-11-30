#!/usr/bin/env bash
# tmux.sh — Liberator: terminal multiplexer
# Frees you from single-pane terminal life.

# The link tmux_install makes, as a "source<TAB>target" line. check, install
# and verify all read it, so a ~/.tmux.conf that links to the wrong file is a
# fault, not a pass (ST0cce65f/8e26).
_tmux_links() {
  printf '%s\t%s\n' "$1/config/tmux/tmux.conf" "$HOME/.tmux.conf"
}

tmux_check() {
  local ok=0

  if ! command -v tmux &>/dev/null; then
    molt_info "tmux: not installed"
    return 1
  fi

  local user_repo
  user_repo="$(molt_find_user_repo 2>/dev/null || echo "")"
  if [[ -n "$user_repo" ]]; then
    molt_report_link_faults molt_info "tmux: " "$(_tmux_links "$user_repo")" || ok=1
  fi

  return $ok
}

tmux_install() {
  if ! command -v tmux &>/dev/null; then
    molt_error "tmux not found. Install it (eg apt install tmux, brew install tmux) then re-run."
    return 1
  fi

  local user_repo
  user_repo="$(molt_find_user_repo)" || return 1
  molt_link_all "$(_tmux_links "$user_repo")" || return 1

  molt_info "Liberator complete: tmux"
}

tmux_verify() {
  local errors=0

  if ! command -v tmux &>/dev/null; then
    molt_error "VERIFY FAIL: tmux not installed"
    errors=1
  fi

  local user_repo
  user_repo="$(molt_find_user_repo 2>/dev/null || echo "")"
  if [[ -z "$user_repo" ]]; then
    molt_error "VERIFY FAIL: user config repo not found, so ~/.tmux.conf was not checked"
    errors=1
  else
    molt_report_link_faults molt_error "VERIFY FAIL: " "$(_tmux_links "$user_repo")" || errors=1
  fi

  if [[ $errors -eq 0 ]]; then
    molt_info "Verified: tmux liberator is fully operational"
  fi
  return $errors
}
