#!/usr/bin/env bash
# alacritty.sh — Liberator: Alacritty terminal emulator
# Frees you from default terminals with a GPU-accelerated alternative.

# The link alacritty_install makes for the static form, as a
# "source<TAB>target" line: the repo $1's alacritty.toml, where the repo
# carries no template. A rendered config is not a link.
_alacritty_links() {
  [[ -f "$1/config/alacritty/alacritty.toml.tmpl" ]] && return 0
  [[ -f "$1/config/alacritty/alacritty.toml" ]] || return 0
  printf '%s\t%s\n' "$1/config/alacritty/alacritty.toml" "$HOME/.config/alacritty/alacritty.toml"
}

# Reports, through $1 (molt_info or molt_error) after the prefix $2, what is
# wrong with the installed config, in whichever form the repo carries. Returns
# non-zero when it reported anything.
#
# A rendered config is a regular FILE, so a link check fails on it forever and
# the liberator reinstalls every run. A linked config has no digest, so
# molt_config_stale is meaningless for it. The right test depends on which form
# the repo carries, which is exactly what writing-a-liberator.md's rule on
# calling molt_config_stale in _check is about -- and the trap that switching
# to molt_install_config would otherwise have set for whoever first renamed
# this file to .tmpl. A link to the wrong file is a fault (ST0cce65f/8e26).
_alacritty_report_config() {
  local log="$1" prefix="$2" user_repo target="$HOME/.config/alacritty/alacritty.toml"
  user_repo="$(molt_find_user_repo 2>/dev/null || echo "")"
  [[ -n "$user_repo" ]] || return 0

  # molt_config_stale takes the repo-relative source WITHOUT .tmpl, like
  # molt_install_config. Passing the absolute .tmpl path made it look for
  # alacritty.toml.tmpl.tmpl and answer "not stale" forever (issue 0007).
  if [[ -f "$user_repo/config/alacritty/alacritty.toml.tmpl" ]]; then
    molt_config_stale "config/alacritty/alacritty.toml" "$target" || return 0
    "$log" "${prefix}$(molt_tilde "$target") differs from its template or instance vars -- re-rendering"
    return 1
  fi
  molt_report_link_faults "$log" "$prefix" "$(_alacritty_links "$user_repo")"
}

# True when the user repo carries an alacritty config in either form.
_alacritty_config_present() {
  local user_repo
  user_repo="$(molt_find_user_repo 2>/dev/null || echo "")"
  [[ -n "$user_repo" ]] || return 1
  [[ -f "$user_repo/config/alacritty/alacritty.toml" ]] \
    || [[ -f "$user_repo/config/alacritty/alacritty.toml.tmpl" ]]
}

alacritty_check() {
  local ok=0

  if ! command -v alacritty &>/dev/null; then
    molt_info "alacritty: not installed"
    ok=1
  fi

  local user_repo
  user_repo="$(molt_find_user_repo 2>/dev/null || echo "")"
  if [[ -n "$user_repo" ]] && _alacritty_config_present; then
    _alacritty_report_config molt_info "alacritty: " || ok=1
  fi

  # On Linux/GNOME, check Alacritty is in the dock favorites
  if [[ "$(molt_platform)" == "linux" ]]; then
    molt_gsettings_unreachable molt_info "" alacritty || ok=1
    if molt_dock_lacks Alacritty.desktop; then
      molt_info "alacritty: not in GNOME dock favorites"
      ok=1
    fi
  fi

  return $ok
}

alacritty_install() {
  if ! command -v alacritty &>/dev/null; then
    molt_error "Alacritty not found. Install it (eg apt install alacritty, brew install --cask alacritty) then re-run."
    return 1
  fi

  local user_repo
  user_repo="$(molt_find_user_repo)" || return 1
  if _alacritty_config_present; then
    mkdir -p "$HOME/.config/alacritty"
    # Via molt_install_config, not molt_link, so alacritty.toml.tmpl is possible.
    # Linking directly meant the liberator only ever looked for the literal
    # filename: renaming the config to .tmpl made it vanish rather than render.
    # That is why MOLT_FONT_FAMILY and MOLT_FONT_SIZE were declared in every
    # instance's vars.sh and read by nothing.
    molt_install_config "config/alacritty/alacritty.toml" "$HOME/.config/alacritty/alacritty.toml" || return 1
  fi

  # On Linux/GNOME, add Alacritty to dock favorites if not already there
  if [[ "$(molt_platform)" == "linux" ]]; then
    molt_gsettings_unreachable molt_error "" alacritty || return 1
    molt_dock_pin Alacritty.desktop Alacritty alacritty || return 1
  fi

  molt_info "Liberator complete: alacritty"
}

alacritty_verify() {
  local errors=0

  if ! command -v alacritty &>/dev/null; then
    molt_error "VERIFY FAIL: Alacritty not installed"
    errors=1
  fi

  local user_repo
  user_repo="$(molt_find_user_repo 2>/dev/null || echo "")"
  if [[ -n "$user_repo" ]] && _alacritty_config_present; then
    _alacritty_report_config molt_error "VERIFY FAIL: " || errors=1
  fi

  # On Linux/GNOME, verify Alacritty is in dock favorites
  if [[ "$(molt_platform)" == "linux" ]]; then
    molt_gsettings_unreachable molt_error "VERIFY FAIL: " alacritty || errors=1
    if molt_dock_lacks Alacritty.desktop; then
      molt_error "VERIFY FAIL: Alacritty not in GNOME dock favorites"
      errors=1
    fi
  fi

  if [[ $errors -eq 0 ]]; then
    molt_info "Verified: alacritty liberator is fully operational"
  fi
  return $errors
}
