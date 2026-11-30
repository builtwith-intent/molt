#!/usr/bin/env bash
# vscode.sh — Liberator: Visual Studio Code
# Frees you from unconfigured editors with a consistent cross-platform setup.

_vscode_settings_dir() {
  case "$(molt_platform)" in
    linux) echo "$HOME/.config/Code/User" ;;
    macos) echo "$HOME/Library/Application Support/Code/User" ;;
  esac
}

# The 'code' CLI inside the macOS app bundle, there whether or not it is on PATH.
_vscode_app_bin() {
  echo "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"
}

_vscode_has_code() {
  command -v code &>/dev/null && return 0
  [[ -x "$(_vscode_app_bin)" ]] && return 0
  return 1
}

# The links vscode_install makes from the user repo $1, one
# "source<TAB>target" line each: settings.json and keybindings.json, each
# where the repo has it, in VS Code's user settings directory. check, install
# and verify all read this one list, so a settings file that links to the
# wrong file is a fault (ST0cce65f/8e26).
_vscode_links() {
  local vf settings_dir
  settings_dir="$(_vscode_settings_dir)"
  for vf in settings.json keybindings.json; do
    [[ -f "$1/config/vscode/$vf" ]] || continue
    printf '%s\t%s\n' "$1/config/vscode/$vf" "$settings_dir/$vf"
  done
}

vscode_check() {
  local ok=0

  if ! _vscode_has_code; then
    molt_info "vscode: not installed"
    ok=1
    return $ok
  fi

  local user_repo
  user_repo="$(molt_find_user_repo 2>/dev/null || echo "")"
  if [[ -n "$user_repo" ]]; then
    molt_report_link_faults molt_info "vscode: " "$(_vscode_links "$user_repo")" || ok=1
  fi

  # On Linux/GNOME, check VSCode is in dock favorites
  if [[ "$(molt_platform)" == "linux" ]]; then
    molt_gsettings_unreachable molt_info "" vscode || ok=1
    if molt_dock_lacks code.desktop; then
      molt_info "vscode: not in GNOME dock favorites"
      ok=1
    fi
  fi

  return $ok
}

vscode_install() {
  if ! _vscode_has_code; then
    molt_error "VS Code not found. Install it first:"
    molt_error "  Linux: https://code.visualstudio.com/docs/setup/linux"
    molt_error "  macOS: brew install --cask visual-studio-code"
    return 1
  fi

  # On macOS, put the app's 'code' CLI on PATH by linking it into
  # MOLT_LOCAL_BIN, where molt links itself (issue 0048).
  if [[ "$(molt_platform)" == "macos" ]] && ! command -v code &>/dev/null; then
    local app_bin
    app_bin="$(_vscode_app_bin)"
    if [[ -x "$app_bin" ]]; then
      if ! mkdir -p "$MOLT_LOCAL_BIN" || ! ln -sf "$app_bin" "$MOLT_LOCAL_BIN/code"; then
        molt_error "vscode: could not link 'code' into $(molt_tilde "$MOLT_LOCAL_BIN")"
        return 1
      fi
      molt_info "Symlinked 'code' CLI to $(molt_tilde "$MOLT_LOCAL_BIN/code")"
    fi
  fi

  local user_repo
  user_repo="$(molt_find_user_repo)" || return 1
  molt_link_all "$(_vscode_links "$user_repo")" || return 1

  # On Linux/GNOME, add to dock favorites
  if [[ "$(molt_platform)" == "linux" ]]; then
    molt_gsettings_unreachable molt_error "" vscode || return 1
    molt_dock_pin code.desktop "VS Code" vscode || return 1
  fi

  molt_info "Liberator complete: vscode"
}

vscode_verify() {
  local errors=0

  if ! _vscode_has_code; then
    molt_error "VERIFY FAIL: VS Code not installed"
    errors=1
  fi

  local user_repo
  user_repo="$(molt_find_user_repo 2>/dev/null || echo "")"
  if [[ -n "$user_repo" ]]; then
    molt_report_link_faults molt_error "VERIFY FAIL: " "$(_vscode_links "$user_repo")" || errors=1
  fi

  if [[ $errors -eq 0 ]]; then
    molt_info "Verified: vscode liberator is fully operational"
  fi
  return $errors
}
