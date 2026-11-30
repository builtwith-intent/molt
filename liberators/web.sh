#!/usr/bin/env bash
# web.sh — Liberator: web scraper for LLMs
# Frees you from copy-pasting web content.

# Locate the web repo by a repo marker (not a built binary — those are
# platform-specific and may not exist on a fresh clone).
_web_find_repo() {
  local web_dir="${MOLT_OPT_DIR}/web"
  if [[ -d "$web_dir" ]] && { [[ -f "$web_dir/go.mod" ]] || [[ -d "$web_dir/.git" ]]; }; then
    echo "$web_dir"
    return 0
  fi
  return 1
}

# Resolve the binary to link: a locally built ./web if present, otherwise the
# prebuilt platform binary web-<os>-<arch> shipped in the repo. Echoes the
# path, or returns 1 if none is usable.
_web_binary() {
  local repo="$1"
  if [[ -x "$repo/web" ]]; then
    echo "$repo/web"
    return 0
  fi
  local os
  case "$(molt_platform)" in
    macos) os="darwin" ;;
    linux) os="linux" ;;
    *)     return 1 ;;
  esac
  local arch candidate
  arch="$(molt_arch)"
  candidate="$repo/web-${os}-${arch}"
  if [[ -x "$candidate" ]]; then
    echo "$candidate"
    return 0
  fi
  return 1
}

web_repo() { _web_find_repo; }
web_repo_git_commands() { echo "pull status log diff fetch"; }

# The link web_install makes, as a "source<TAB>target" line: the binary that
# _web_binary picks in the repo $1, linked as MOLT_LOCAL_BIN/web. check,
# install and verify all read it, so a link to another binary is a fault
# (ST0cce65f/8e26). Fails when the repo has no usable binary.
_web_links() {
  local bin
  bin="$(_web_binary "$1")" || return 1
  printf '%s\t%s\n' "$bin" "$MOLT_LOCAL_BIN/web"
}

web_check() {
  local ok=0 repo links

  if ! repo="$(_web_find_repo)"; then
    molt_info "web: repo not found"
    return 1
  fi

  if ! links="$(_web_links "$repo")"; then
    molt_info "web: no usable binary in $repo"
    return 1
  fi
  molt_report_link_faults molt_info "web: " "$links" || ok=1

  return $ok
}

web_install() {
  local repo
  if ! repo="$(_web_find_repo)"; then
    molt_error "web repo not found at: ${MOLT_OPT_DIR}/web"
    molt_error "Clone it: git clone <web-repo-url> ${MOLT_OPT_DIR}/web"
    return 1
  fi

  local bin
  if ! bin="$(_web_binary "$repo")"; then
    molt_error "web: no usable binary in $repo"
    molt_error "Expected a built ./web or a prebuilt web-<os>-<arch> for this platform."
    molt_error "Build it (eg 'make build' in $repo) then re-run."
    return 1
  fi

  molt_info "Found web binary: $bin"

  mkdir -p "$MOLT_LOCAL_BIN"
  molt_link_all "$(_web_links "$repo")" || return 1

  molt_info "Liberator complete: web"
}

web_verify() {
  local errors=0 repo links

  if ! repo="$(_web_find_repo)"; then
    molt_error "VERIFY FAIL: web repo not found"
    errors=1
  elif ! links="$(_web_links "$repo")"; then
    molt_error "VERIFY FAIL: web: no usable binary in $repo"
    errors=1
  else
    molt_report_link_faults molt_error "VERIFY FAIL: " "$links" || errors=1
  fi

  if [[ $errors -eq 0 ]]; then
    molt_info "Verified: web liberator is fully operational"
  fi
  return $errors
}

web_upgrade() {
  local repo pulled=0
  if ! repo="$(_web_find_repo)"; then
    molt_error "web repo not found — cannot upgrade"
    return 1
  fi

  molt_info "Pulling web repo..."
  molt_git_pull "$repo" "web" || pulled=$?
  [[ $pulled -ne 0 ]] || molt_info "web repo updated."
  # Updated, or skipped for want of an upstream; anything else failed (issue 0037).
  [[ $pulled -eq 0 || $pulled -eq 2 ]]
}
