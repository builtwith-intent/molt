#!/usr/bin/env bash
# install.sh — The trees Molt runs from, read (ST0008; issue I7892f34).
#
# A tree is a directory holding bin/molt, lib/, liberators/, templates/ and
# VERSION. dev is the git checkout; opt is what bin/devbin install publishes
# from a clean dev tree to install.prefix in bin/.devbin/config.yaml; brew is
# the same publish, run by the formula in its keg (devbin#0326). Molt publishes
# and switches nothing itself: bin/devbin install and bin/devbin use do, in the
# checkout. What stays here reads a tree, its manifest and the switch link, on
# a sleeve that has no bin/devbin. bin/molt finds MOLT_ROOT from its own
# resolved path in every tree, so nothing here reads MOLT_ROOT from the
# environment. Sourced by bin/molt after lib/molt.sh, whose helpers it uses.

# The tool's facts file (devbin's docs/dev-opt-brew.md T1, devbin I6b3b75f),
# which devbin writes from bin/.devbin/config.yaml's install: block: tracked in
# the dev checkout, and beside the manifest in each opt or brew tree it
# publishes. Molt reads its manifest's name and its runtime set from it, and
# holds no copy of either (T3): an opt or brew tree carries no bin/.devbin,
# and devbin's config reader needs bash 5. The name is the contract's.
MOLT_TOOL_FACTS=".devbin-tool"

# The formula, by its tap-qualified name, that the brew tree is the keg of.
MOLT_BREW_FORMULA="builtwith-intent/molt/molt"

# Each value of the key $2 in the facts file of the tree $1, one per line, in
# the file's order, read from its `key: value` lines. A line that starts with a
# hash is skipped (T1). Fails, printing nothing, when the tree has no facts
# file.
molt_tool_facts() {
  local facts="$1/$MOLT_TOOL_FACTS" line
  [[ -f "$facts" ]] || return 1
  while IFS= read -r line || [[ -n "$line" ]]; do
    case "$line" in
      '#'*) ;;
      "$2: "*) printf '%s\n' "${line#"$2: "}" ;;
    esac
  done < "$facts"
}

# The tree $1's manifest, by the name its facts file gives it (T3), whether or
# not the manifest is there: devbin's publish writes it at the root of the tree
# it makes, header lines of `# key: value`, then one line per file in the form
# `shasum -a 256 -c` reads, sorted by LC_ALL=C sort. Fails, printing nothing,
# when the tree has no facts file or the file names no manifest.
molt_install_manifest() {
  local name nl=$'\n'
  name="$(molt_tool_facts "$1" manifest)" || return 1
  name="${name%%"$nl"*}"
  [[ -n "$name" ]] || return 1
  echo "$1/$name"
}

# The runtime set's pathspecs of the tree $1, one per line, as its facts file
# names them (T1): git pathspecs such as :(literal)lib, with an
# :(exclude,glob) one for each exclude. What git names under them is the
# runtime set and nothing else: no test/, intent/, docs/ or board. Read here
# only to mark a dev tree +dirty and to name a published file the manifest
# lacks. Fails, printing nothing, when the tree has no facts file.
_molt_runtime_pathspecs() {
  molt_tool_facts "$1" set
}

# The path the pathspec $1 names, without its magic: lib for :(literal)lib.
_molt_pathspec_path() {
  case "$1" in
    ':('*')'*) echo "${1#*)}" ;;
    *) echo "$1" ;;
  esac
}

# The directories of the runtime set that Molt loads every file of, so that an
# untracked file there runs in dev: liberator_list sources each liberator it
# finds (lib/liberator.sh), and molt new-user copies templates/molt-user whole
# (lib/newuser.sh). bin/molt loads lib/ files by name, so an untracked file
# anywhere else in the set does not run (T1).
_molt_loaded_dirs() {
  printf '%s\n' liberators templates
}

# True when the path $1 is one of the directories Molt loads every file of.
_molt_is_loaded_dir() {
  local dir
  while IFS= read -r dir; do
    [[ "$dir" != "$1" ]] || return 0
  done < <(_molt_loaded_dirs)
  return 1
}

# git status --porcelain in the tree $1 for the pathspecs after $2, with $2 as
# its --untracked-files mode. Fails with status 2, printing why, when git
# cannot say. git's stderr is kept out of the changes, so a warning git prints
# is never read as a changed file.
_molt_status_porcelain() {
  local root="$1" mode="$2" out
  shift 2
  if ! out="$(git -C "$root" status --porcelain --untracked-files="$mode" -- "$@" 2>/dev/null)"; then
    out="$(git -C "$root" status --porcelain --untracked-files="$mode" -- "$@" 2>&1 >/dev/null)"
    echo "git status failed in $root: $out"
    return 2
  fi
  printf '%s' "$out"
}

# Prints the runtime set's changes in the dev tree $1, as git status --porcelain
# shows them, and fails when there are none (T1 and T4). Each pathspec its facts
# file names is asked with --untracked-files=no, but one of a directory that
# Molt loads every file of is asked with --untracked-files=all: git does not
# name an untracked file there, so it would not publish, yet it runs in dev.
# Fails with status 2, printing why, when git cannot say, or when the tree has
# no facts file or the file names no runtime set.
molt_runtime_set_dirty() {
  local root="$1" spec all=() tracked=() excludes=() out="" part nl=$'\n'
  if [[ ! -f "$root/$MOLT_TOOL_FACTS" ]]; then
    molt_install_form_fault "$root"
    return 2
  fi
  while IFS= read -r spec; do
    case "$spec" in
      ':('*exclude*')'*) excludes+=("$spec") ;;
      *)
        if _molt_is_loaded_dir "$(_molt_pathspec_path "$spec")"; then
          all+=("$spec")
        else
          tracked+=("$spec")
        fi ;;
    esac
  done < <(_molt_runtime_pathspecs "$root")
  if [[ ${#all[@]} -eq 0 && ${#tracked[@]} -eq 0 ]]; then
    echo "$(molt_tilde "$root/$MOLT_TOOL_FACTS") names no runtime set; bin/devbin upgrade in $(molt_tilde "$root") writes it again"
    return 2
  fi
  if [[ ${#tracked[@]} -gt 0 ]]; then
    part="$(_molt_status_porcelain "$root" no "${tracked[@]}" ${excludes[@]+"${excludes[@]}"})" || { echo "$part"; return 2; }
    out="$part"
  fi
  if [[ ${#all[@]} -gt 0 ]]; then
    part="$(_molt_status_porcelain "$root" all "${all[@]}" ${excludes[@]+"${excludes[@]}"})" || { echo "$part"; return 2; }
    [[ -z "$part" ]] || out="${out:+$out$nl}$part"
  fi
  [[ -n "$out" ]] || return 1
  printf '%s\n' "$out"
}

# The value of the header key $2 in the manifest of the tree $1, read from its
# `# key: value` line, or nothing.
molt_install_field() {
  local manifest
  manifest="$(molt_install_manifest "$1")" || return 0
  [[ -f "$manifest" ]] || return 0
  awk -v k="# $2:" 'index($0, k) == 1 { v = substr($0, length(k) + 1); sub(/^[[:space:]]+/, "", v); print v; exit }' "$manifest"
}

# The form of the tree $1's manifest: current when it carries both the
# `# tool:` and the `# line:` header, old when it lacks either (T3), as one from
# before the contract, with bare `key: value` headers, does, and so does one
# written before T3 fixed `line`, eg rhadamanth's opt tree of molt 1.0.0. none
# when there is no manifest, and nofacts when the tree has no facts file to
# name it by. The old form is not read as a second format (T3): it is named,
# with its remedy.
molt_install_form() {
  local manifest
  if ! manifest="$(molt_install_manifest "$1")"; then
    echo nofacts
  elif [[ ! -f "$manifest" ]]; then
    echo none
  elif grep -q '^# tool:' "$manifest" 2>/dev/null && grep -q '^# line:' "$manifest" 2>/dev/null; then
    echo current
  else
    echo old
  fi
}

# True when the tree $1 lands in a Homebrew keg of molt, Cellar/molt/<ver>/libexec,
# which makes it the brew tree whatever its manifest says (T3 as amended by
# decision 58: an old-form or manifest-less keg still answers brew).
_molt_in_keg() {
  [[ "$(_molt_realpath "$1")" == */Cellar/molt/*/libexec ]]
}

# Names what an old-form or missing manifest, or a missing facts file, means
# in the tree $1, and its remedy, or prints nothing when its manifest is
# current or it is a dev tree with its facts file. In brew it is a note, and
# elsewhere a fault (T3, decision 58); the doctor says which. A keg with no
# facts file is still brew by its resolved path (_molt_in_keg).
molt_install_form_fault() {
  local root="$1" manifest facts
  case "$(molt_install_form "$root")" in
    current) ;;
    nofacts)
      facts="$(molt_tilde "$root/$MOLT_TOOL_FACTS")"
      case "$(molt_tree "$root")" in
        brew) echo "$facts is missing, so the keg's manifest is not named; brew upgrade $MOLT_BREW_FORMULA writes it" ;;
        dev) echo "$facts is missing; bin/devbin upgrade in $(molt_tilde "$root") writes it" ;;
        *) echo "$facts is missing, so the tree's manifest is not named; republish with bin/devbin install --force in the dev tree" ;;
      esac ;;
    old)
      manifest="$(molt_tilde "$(molt_install_manifest "$root")")"
      if [[ "$(molt_tree "$root")" == brew ]]; then
        echo "$manifest is an old manifest, from before the dev/opt/brew contract; brew upgrade $MOLT_BREW_FORMULA writes a current one"
      else
        echo "$manifest is an old manifest, from before the dev/opt/brew contract; republish with bin/devbin install --force in the dev tree"
      fi ;;
    none)
      [[ "$(molt_tree "$root")" != brew ]] \
        || echo "$(molt_tilde "$root") is Homebrew's keg with no manifest; brew upgrade $MOLT_BREW_FORMULA writes one" ;;
  esac
}

# True when $1 is the top of a git work tree.
_molt_is_work_tree_top() {
  local top
  top="$(git -C "$1" rev-parse --show-toplevel 2>/dev/null)" || return 1
  molt_same_file "$top" "$1"
}

# Names the tree $1 (MOLT_ROOT by default), in T4's order: brew when its
# manifest says managed_by: brew, opt when its manifest's tool is molt, dev when
# it is a git work tree with no manifest, and unknown otherwise. A Homebrew keg
# of molt is brew whatever its manifest, old or missing (decision 58), and with
# no facts file; an old-form manifest anywhere else is unknown, and
# molt_install_form_fault names its remedy, as it does for a missing facts
# file. Every caller that needs to know which tree is running asks this.
molt_tree() {
  local root="${1:-$MOLT_ROOT}" form
  form="$(molt_install_form "$root")"
  case "$form" in
    current)
      if [[ "$(molt_install_field "$root" managed_by)" == brew ]]; then
        echo brew
      elif [[ "$(molt_install_field "$root" tool)" == molt ]]; then
        echo opt
      else
        echo unknown
      fi ;;
    *)
      if _molt_in_keg "$root"; then
        echo brew
      elif [[ "$form" != old ]] && _molt_is_work_tree_top "$root"; then
        echo dev
      else
        echo unknown
      fi ;;
  esac
}

# The commit the tree $1 was made from, in full: HEAD in dev, and the
# manifest's source commit in opt and brew. Fails, printing nothing, when it
# cannot be read. Every reader of a tree's commit asks this.
molt_tree_source_commit() {
  local root="$1" commit=""
  case "$(molt_tree "$root")" in
    dev) commit="$(git -C "$root" rev-parse HEAD 2>/dev/null)" || commit="" ;;
    opt|brew) commit="$(molt_install_field "$root" source_commit)" ;;
  esac
  [[ -n "$commit" ]] || return 1
  echo "$commit"
}

# The commit the tree $1 runs, as T4's version line shows it: twelve digits,
# with +dirty when it is a dev tree whose runtime set has changes. Prints
# unknown when it cannot be read, a dev tree's git refusing it included; the
# doctor says why.
molt_tree_commit() {
  local root="$1" commit dirty_status=1
  commit="$(molt_tree_source_commit "$root")" || commit=""
  if [[ -n "$commit" && "$(molt_tree "$root")" == dev ]]; then
    dirty_status=0
    molt_runtime_set_dirty "$root" >/dev/null || dirty_status=$?
  fi
  if [[ -z "$commit" ]]; then
    echo unknown
    return 0
  fi
  case "$dirty_status" in
    0) echo "${commit:0:12}+dirty" ;;
    1) echo "${commit:0:12}" ;;
    *) echo unknown ;;
  esac
}

# Why a dev tree's commit reads unknown, or nothing when it reads: what git
# said when it could not read HEAD or the runtime set's status.
molt_tree_commit_fault() {
  local root="$1" out
  [[ "$(molt_tree "$root")" == dev ]] || return 0
  if ! out="$(git -C "$root" rev-parse HEAD 2>&1 >/dev/null)"; then
    echo "git cannot read HEAD in $root: $out"
    return 0
  fi
  out="$(molt_runtime_set_dirty "$root")" && return 0
  [[ $? -eq 1 ]] || echo "$out"
}

# The version line for the tree $1 (MOLT_ROOT by default), in T4's one shape
# as A3 amends it, eg `molt 0.3.0 (opt, 905305c1a2b3)`, or `molt 0.3.0 (dev,
# unknown)`. It names no path: `command -v molt` says where the running copy
# lives, and a check that fails about a path names that path itself. Molt is
# a script tool, so nothing follows the parenthesis (issue 0063). molt
# --version and the doctor print it, and molt carries no version verb (T4).
molt_version_line() {
  local root="${1:-$MOLT_ROOT}" version
  version="$(cat "$root/VERSION" 2>/dev/null)" || version="unknown version"
  echo "molt ${version} ($(molt_tree "$root"), $(molt_tree_commit "$root"))"
}

# Names each file in the opt or brew tree $1 that differs from its manifest:
# changed, missing, or under a directory the runtime set's pathspecs start in
# without being listed. Prints nothing when the tree is what the manifest says.
# Fails, printing why, when the manifest cannot be read.
molt_install_drift() {
  local root="$1" manifest sum path actual
  if ! manifest="$(molt_install_manifest "$root")"; then
    echo "$(molt_tilde "$root/$MOLT_TOOL_FACTS") is missing, so the manifest is not named"
    return 1
  fi
  if [[ ! -r "$manifest" ]]; then
    echo "$(molt_tilde "$manifest") cannot be read"
    return 1
  fi
  local listed=""
  while IFS= read -r line; do
    [[ "$line" =~ ^([0-9a-f]{64})\ \ (.+)$ ]] || continue
    sum="${BASH_REMATCH[1]}" path="${BASH_REMATCH[2]}"
    listed+="$path"$'\n'
    if [[ ! -f "$root/$path" ]]; then
      echo "$path is missing"
    elif ! actual="$(molt_hash < "$root/$path")"; then
      echo "$path cannot be hashed"
    elif [[ "$actual" != "$sum" ]]; then
      echo "$path has changed"
    fi
  done < "$manifest"
  # Each pathspec's first directory, once: bin/molt scans all of bin/. An
  # exclude names no directory to scan.
  local spec dir f scanned=$'\n'
  while IFS= read -r spec; do
    case "$spec" in ':('*exclude*')'*) continue ;; esac
    spec="$(_molt_pathspec_path "$spec")"
    dir="${spec%%/*}"
    [[ "$scanned" != *$'\n'"$dir"$'\n'* && -d "$root/$dir" ]] || continue
    scanned+="$dir"$'\n'
    while IFS= read -r f; do
      f="${f#"$root"/}"
      [[ $'\n'"$listed" == *$'\n'"$f"$'\n'* ]] || echo "$f is not in the manifest"
    done < <(find "$root/$dir" -type f -o -type l)
  done < <(_molt_runtime_pathspecs "$root")
}

# --- the switch ---

# The per-user link bin/devbin use sets, from install.links in
# bin/.devbin/config.yaml, the whole of Molt's link set (T5): one link, named
# here once. Every reader of the switch asks this.
molt_switch_link() {
  echo "$MOLT_LOCAL_BIN/molt"
}

# The root this sleeve declares for the tree $1 (dev or brew), whether or not
# anything is there: the checkout under MOLT_PRJ_DIR, or the formula's opt link.
# Fails, printing why instead, when the sleeve declares none. opt has no root
# a sleeve declares: devbin reads it from the checkout's config.
molt_tree_root() {
  local root
  case "$1" in
    dev)
      if [[ -z "${MOLT_PRJ_DIR:-}" ]]; then
        echo "MOLT_PRJ_DIR is not set, so this sleeve has no dev tree"
        return 1
      fi
      echo "$MOLT_PRJ_DIR/Molt" ;;
    brew)
      if ! root="$(HOMEBREW_NO_AUTO_UPDATE=1 brew --prefix 2>/dev/null)" || [[ -z "$root" ]]; then
        echo "brew is not on PATH, so this sleeve has no brew tree"
        return 1
      fi
      echo "$root/opt/molt/libexec" ;;
  esac
}

# The root of the tree the switch link serves. Fails, printing why instead,
# when there is no link, it is broken, or it leads to a bin/molt that is no
# dev, opt or brew tree's. The doctor and the local-bin liberator ask this.
molt_served_tree() {
  local link target root
  link="$(molt_switch_link)"
  if ! molt_link_healthy "$link"; then
    echo "$(molt_tilde "$link") $(molt_link_fault "$link")"
    return 1
  fi
  target="$(_molt_realpath "$link")"
  root="${target%/bin/molt}"
  if [[ "$root" == "$target" ]] || [[ "$(molt_tree "$root")" == unknown ]]; then
    echo "$(molt_tilde "$link") leads to $(molt_tilde "$target"), which is no dev, opt or brew tree's bin/molt"
    return 1
  fi
  echo "$root"
}

# The root of the brew tree the first molt on PATH resolves into, when there
# is no switch link: no link means brew (T5). Fails, printing why instead,
# when PATH runs no molt, or one that is no brew tree's.
molt_brew_on_path() {
  local first target root
  first="$(type -ap molt 2>/dev/null | head -n 1)" || first=""
  if [[ -z "$first" ]]; then
    echo "there is no $(molt_tilde "$(molt_switch_link)") and no molt on PATH; install it with brew install $MOLT_BREW_FORMULA, or run bin/devbin use dev or opt in the checkout"
    return 1
  fi
  target="$(_molt_realpath "$first")"
  root="${target%/bin/molt}"
  if [[ "$root" == "$target" ]] || [[ "$(molt_tree "$root")" != brew ]]; then
    echo "there is no $(molt_tilde "$(molt_switch_link)"), so brew should serve molt, but PATH runs $(molt_tilde "$first"), which is no brew tree's"
    return 1
  fi
  echo "$root"
}

# Refuses, naming the dev tree to run it in, the verb $1 anywhere but a dev
# tree: molt test and its lint have no test/ to run in opt or brew.
molt_require_dev_tree() {
  local tree dev
  tree="$(molt_tree)"
  [[ "$tree" != dev ]] || return 0
  if dev="$(molt_tree_root dev)"; then
    molt_error "$1 runs in a dev tree, and this is the $tree tree at $(molt_tilde "$MOLT_ROOT"); run it in $(molt_tilde "$dev")"
  else
    molt_error "$1 runs in a dev tree, and this is the $tree tree at $(molt_tilde "$MOLT_ROOT"); $dev"
  fi
  return 1
}

# Names what runs for molt instead of the switch, and prints nothing when the
# switch answers (T5). With a link, it must be the first molt on PATH: any other
# molt ahead of it, a brew link included, takes bin/devbin use's choice away (on
# rhadamanth a ~/.local/bin/molt from March once ran instead). With no link,
# brew serves molt, so the first molt on PATH must resolve into the brew tree.
# Directories are compared where they resolve, never as strings, since
# rhadamanth's ~/bin is a link to ~/.local/bin. The doctor asks this. Molt's link set is one link, so it cannot be split across trees.
molt_path_shadow() {
  local link first
  link="$(molt_switch_link)"
  if [[ ! -e "$link" && ! -L "$link" ]]; then
    local brew_fault
    brew_fault="$(molt_brew_on_path)" || echo "$brew_fault"
    return 0
  fi
  first="$(type -ap molt 2>/dev/null | head -n 1)" || first=""
  if [[ -z "$first" ]]; then
    echo "no molt is on PATH, so $(molt_tilde "$link") does not run; put $(molt_tilde "$MOLT_LOCAL_BIN") on PATH"
  elif ! molt_same_file "$(dirname "$first")" "$MOLT_LOCAL_BIN"; then
    if [[ "$(molt_tree "$(dirname "$(dirname "$(_molt_realpath "$first")")")")" == brew ]]; then
      echo "PATH runs Homebrew's $(molt_tilde "$first") ahead of $(molt_tilde "$link"); put $(molt_tilde "$MOLT_LOCAL_BIN") ahead of Homebrew's bin on PATH, or run bin/devbin use brew in the checkout"
    else
      echo "PATH runs $(molt_tilde "$first") ahead of $(molt_tilde "$link"), so bin/devbin use does not change what runs"
    fi
  fi
}
