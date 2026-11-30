#!/usr/bin/env bats
# tmux.bats — tmux liberator: the ~/.tmux.conf link (ST0cce65f/8e26)

load "../test_helper.bash"

# tmux on PATH, and a user repo with a tmux.conf.
_tmux_env() {
    load_liberator tmux
    local root="$BATS_TEST_TMPDIR"
    mkdir -p "$root/bin" "$root/repo/config/tmux"
    printf '#!/bin/sh\nexit 0\n' > "$root/bin/tmux"
    chmod +x "$root/bin/tmux"
    export PATH="$root/bin:$PATH"
    echo "set -g mouse on" > "$root/repo/config/tmux/tmux.conf"
    MOLT_USER_REPO_SEARCH_PATHS=("$root/repo")
    REPO="$root/repo"
}

@test "a ~/.tmux.conf that links to the wrong file fails check and verify, naming where it points, and install links it to the user repo's (ST0cce65f/8e26)" {
    # AT-8e26b748.1 (ST0cce65f AC-8e26b748.1).
    _tmux_env
    echo "somebody's conf" > "$BATS_TEST_TMPDIR/other.conf"
    ln -s "$BATS_TEST_TMPDIR/other.conf" "$HOME/.tmux.conf"
    run tmux_check
    assert_failure
    assert_output_contains "tmux: ~/.tmux.conf points at $BATS_TEST_TMPDIR/other.conf, not $REPO/config/tmux/tmux.conf"
    run tmux_verify
    assert_failure
    assert_output_contains "VERIFY FAIL: ~/.tmux.conf points at $BATS_TEST_TMPDIR/other.conf, not $REPO/config/tmux/tmux.conf"
    run tmux_install
    assert_success
    [ "$(readlink "$HOME/.tmux.conf")" = "$REPO/config/tmux/tmux.conf" ]
    run tmux_check
    assert_success
}
