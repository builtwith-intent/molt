#!/usr/bin/env bats
# timesyncd.bats — timesyncd liberator: the sleeve's systemd-timesyncd drop-in,
# put in place through sudo, then systemd-timesyncd restarted (Molt hv decision
# 30; STeb98aaf/6e03).
#
# The sleeve is Linux, its user repo is the test's, MOLT_TIMESYNCD_DIR is in
# the test directory (setup puts it there), sudo runs the command it is given
# and logs it, and systemctl is a fake that logs each call, so nothing reaches
# the host's /etc or its services.

load "../test_helper.bash"

# A Linux sleeve whose user repo keeps the drop-in instances/<host>/timesyncd.conf,
# with a fake systemctl first on PATH: is-active answers FAKE_TIMESYNCD_STATE
# (active unless set), and restart exits FAKE_RESTART_STATUS (0 unless set).
_timesyncd_sleeve() {
    export TEST_USER_REPO="$BATS_TEST_TMPDIR/molt-testuser"
    export INSTANCE="$TEST_USER_REPO/instances/$(test_hostname)"
    export DROPIN="$MOLT_TIMESYNCD_DIR/molt.conf"
    mkdir -p "$INSTANCE" "$TEST_USER_REPO/config"
    printf '[Time]\nPollIntervalMaxSec=64\n' > "$INSTANCE/timesyncd.conf"
    load_liberator timesyncd
    eval "molt_find_user_repo() { echo \"$TEST_USER_REPO\"; }"
    eval 'molt_platform() { echo linux; }'
    install_fake_sudo
    cat > "$BATS_TEST_TMPDIR/bin/systemctl" <<'FAKE'
#!/usr/bin/env bash
echo "systemctl $*" >> "$BATS_TEST_TMPDIR/systemctl.log"
case "$1" in
  is-active) [ "${FAKE_TIMESYNCD_STATE:-active}" = active ] ;;
  restart) exit "${FAKE_RESTART_STATUS:-0}" ;;
  *) exit 1 ;;
esac
FAKE
    chmod +x "$BATS_TEST_TMPDIR/bin/systemctl"
}

@test "timesyncd: setup gives each test a drop-in directory of its own" {
    # Issue I3589a97: setup left MOLT_TIMESYNCD_DIR at the run-wide value.
    [[ "$MOLT_TIMESYNCD_DIR" == "$BATS_TEST_TMPDIR"/* ]]
}

@test "timesyncd: install puts the sleeve's drop-in in place through sudo, restarts systemd-timesyncd, and check then passes" {
    # AT-6e031a31.1 (STeb98aaf AC-6e031a31.1).
    # Molt hv decision 30: when rhadamanth sleeps, Parallels pauses kovacs, and
    # systemd-timesyncd lags by the time slept until its next poll, up to 34
    # min. The sleeve declares a drop-in in its user repo, and Molt installs it.
    _timesyncd_sleeve
    run timesyncd_check
    assert_failure
    assert_output_contains "timesyncd: $DROPIN is missing"
    run timesyncd_install
    assert_success
    assert_output_contains "Liberator complete: timesyncd"
    cmp -s "$INSTANCE/timesyncd.conf" "$DROPIN"
    grep -q "^sudo install -m 644 .* $DROPIN\$" "$BATS_TEST_TMPDIR/sudo.log"
    grep -qx "sudo systemctl restart systemd-timesyncd" "$BATS_TEST_TMPDIR/sudo.log"
    grep -qx "systemctl restart systemd-timesyncd" "$BATS_TEST_TMPDIR/systemctl.log"
    run timesyncd_check
    assert_success
    refute_output_contains "timesyncd: "
}

@test "timesyncd: check names a drop-in that differs from the sleeve's and a service that is not active, and install puts the drop-in right" {
    # AT-6e031a31.2 (STeb98aaf AC-6e031a31.1).
    _timesyncd_sleeve
    mkdir -p "$MOLT_TIMESYNCD_DIR"
    printf '[Time]\nPollIntervalMaxSec=2048\n' > "$DROPIN"
    FAKE_TIMESYNCD_STATE=inactive run timesyncd_check
    assert_failure
    assert_output_contains "timesyncd: $DROPIN differs from $INSTANCE/timesyncd.conf"
    assert_output_contains "timesyncd: systemd-timesyncd is not active"
    run timesyncd_install
    assert_success
    cmp -s "$INSTANCE/timesyncd.conf" "$DROPIN"
}

@test "timesyncd: a restart that fails fails the install, naming it" {
    # AT-6e031a31.3 (STeb98aaf AC-6e031a31.1).
    _timesyncd_sleeve
    FAKE_RESTART_STATUS=1 run timesyncd_install
    assert_failure
    assert_output_contains "timesyncd: systemctl could not restart systemd-timesyncd, so it has not read $DROPIN"
    refute_output_contains "Liberator complete: timesyncd"
}

@test "timesyncd: a sleeve that keeps no drop-in, or one on macOS, has nothing to install, and nothing is written" {
    # AT-6e031a31.4 (STeb98aaf AC-6e031a31.1).
    _timesyncd_sleeve
    rm "$INSTANCE/timesyncd.conf"
    run timesyncd_check
    assert_success
    assert_output_contains "timesyncd: this sleeve keeps no instances/<host>/timesyncd.conf, so there is nothing to install"
    run timesyncd_install
    assert_success
    printf '[Time]\nPollIntervalMaxSec=64\n' > "$INSTANCE/timesyncd.conf"
    eval 'molt_platform() { echo macos; }'
    run timesyncd_check
    assert_success
    run timesyncd_install
    assert_success
    [ ! -e "$DROPIN" ]
    [ ! -e "$BATS_TEST_TMPDIR/sudo.log" ]
    [ ! -e "$BATS_TEST_TMPDIR/systemctl.log" ]
}
