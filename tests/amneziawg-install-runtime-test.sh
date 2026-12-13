#!/bin/sh
set -e

SCRIPT_DIR=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
TEST_DIR=$(mktemp -d "${TMPDIR:-/tmp}/amneziawg-runtime.XXXXXX")
trap 'rm -rf "$TEST_DIR"' EXIT

# Either installer can be downloaded alone. Check the same runtime code runs in both.
for script in amneziawg-feed-install.sh amneziawg-install.sh; do
    sed -n '/^# Both installers run standalone/,/^# End standalone installation checks/p' \
        "$SCRIPT_DIR/$script" > "$TEST_DIR/$script"
done
cmp "$TEST_DIR/amneziawg-feed-install.sh" "$TEST_DIR/amneziawg-install.sh"

SYS_MODULE_DIR="$TEST_DIR/sys"
MODULES_D_DIR="$TEST_DIR/modules.d"
LUCI_PROTOCOL_FILE="$TEST_DIR/amneziawg.js"
mkdir -p "$MODULES_D_DIR"
printf 'amneziawg\n' > "$MODULES_D_DIR/amneziawg"
printf 'validateUint16Range\n' > "$LUCI_PROTOCOL_FILE"

uname() { printf '6.12.112\n'; }
awg() { printf 'amneziawg-tools v3.1.20260812\n'; }
dmesg() { printf 'amneziawg: AmneziaWG 3.1.20261113.02 loaded.\n'; }
apk() {
    case "$1" in
        list) printf 'kmod-amneziawg-6.12.112.3.1.20261113.02-r2 aarch64_cortex-a53 [installed]\n' ;;
        info) return 0 ;;
        add) printf '%s\n' "$*" > "$TEST_DIR/install" ;;
        *) exit 1 ;;
    esac
}
opkg() { printf 'Version: 6.12.112.3.1.20261113.02-r2\n'; }
modprobe() {
    [ "$1" = amneziawg ]
    mkdir -p "$SYS_MODULE_DIR/amneziawg"
    printf 'modprobe\n' >> "$TEST_DIR/actions"
}
HANDLERS='{}'
ubus() {
    case "$*" in
        'call system board') printf '{}\n' ;;
        'list luci.amneziawg') printf 'luci.amneziawg\n' ;;
        'call network get_proto_handlers')
            printf 'netifd\n' >> "$TEST_DIR/actions"
            printf '%s\n' "$HANDLERS"
            ;;
        *) exit 1 ;;
    esac
}
jsonfilter() {
    cat >/dev/null
    case "$2" in
        '@.release.target') printf 'mediatek/filogic\n' ;;
        '@.release.version') printf '25.12.6\n' ;;
    esac
}

(
    AMNEZIAWG_FEED_INSTALL_SOURCE_ONLY=1
    . "$SCRIPT_DIR/amneziawg-feed-install.sh"
    id() { printf '0\n'; }
    wget() { exit 1; }
    remove_legacy_feeds() { :; }
    install_with_apk() { install_feed_packages; }
    main -m
) > "$TEST_DIR/minimal"
grep -qx 'add --upgrade --latest amneziawg-tools kmod-amneziawg' "$TEST_DIR/install"
grep -q 'No router reboot needed' "$TEST_DIR/minimal"
grep -q 'support AWG 3.1' "$TEST_DIR/minimal"
[ "$(cat "$TEST_DIR/actions")" = modprobe ]
printf 'ok - minimal feed install loads module and skips netifd\n'

(
    AMNEZIAWG_INSTALL_SOURCE_ONLY=1
    . "$SCRIPT_DIR/amneziawg-install.sh"
    check_existing_awg_feeds() { :; }
    check_repo() { :; }
    get_pkgarch() { printf 'aarch64_cortex-a53\n'; }
    install_release_package() { printf '%s\n' "$1" >> "$TEST_DIR/packages"; }
    remove_conflicting_luci_package() { exit 1; }
    ask_yes_no() { exit 1; }
    main -m
) > "$TEST_DIR/release"
printf 'kmod-amneziawg\namneziawg-tools\n' | cmp - "$TEST_DIR/packages"
grep -q 'No router reboot needed' "$TEST_DIR/release"
[ "$(cat "$TEST_DIR/actions")" = modprobe ]
printf 'ok - minimal release install skips LuCI, translation and interface setup\n'

AMNEZIAWG_FEED_INSTALL_SOURCE_ONLY=1
. "$SCRIPT_DIR/amneziawg-feed-install.sh"
trap 'rm -rf "$TEST_DIR"' EXIT
restart_network() {
    printf 'restart\n' >> "$TEST_DIR/actions"
    HANDLERS='{"amneziawg":{}}'
}
(
    remember_loaded_module opkg
    printf '3.1.20260906\n' > "$MODULE_PATH/version"
    check_awg_runtime opkg
    confirm_network_restart() { exit 1; }
    check_network_protocol 0
) > "$TEST_DIR/upgrade"
grep -q 'Reboot the router to activate AmneziaWG 3.1.20261113.02' "$TEST_DIR/upgrade"
printf 'ok - older resident module requires reboot without network restart\n'

(
    check_network_protocol 0 </dev/null
    confirm_network_restart() { return 0; }
    check_network_protocol 0
    check_network_protocol 0
) > "$TEST_DIR/network"
grep -q 'run /etc/init.d/network restart' "$TEST_DIR/network"
grep -q 'registered in netifd after restart' "$TEST_DIR/network"
[ "$(grep -c '^restart$' "$TEST_DIR/actions")" = 1 ]
printf 'ok - noninteractive restart deferred, confirmed restart rechecked exactly once\n'

(
    HANDLERS='{"amneziawg":{}}'
    confirm_network_restart() { return 1; }
    check_network_protocol 1
) > "$TEST_DIR/saved"
grep -q 'Interface settings saved' "$TEST_DIR/saved"
grep -q 'run /etc/init.d/network restart' "$TEST_DIR/saved"
[ "$(grep -c '^restart$' "$TEST_DIR/actions")" = 1 ]
printf 'ok - saved settings with a registered protocol still require restart consent\n'

(
    ubus() { return 1; }
    confirm_network_restart() { exit 1; }
    check_network_protocol 0
) > "$TEST_DIR/unavailable"
grep -q 'Cannot query netifd' "$TEST_DIR/unavailable"
printf 'ok - failed ubus query does not trigger a restart\n'

if (
    MINIMAL=1
    MODULE_PATH="$TEST_DIR/missing"
    modprobe() { printf 'invalid module format\n' >&2; return 1; }
    check_awg_runtime apk
) > "$TEST_DIR/error" 2>&1; then
    exit 1
fi
grep -q 'invalid module format' "$TEST_DIR/error"
grep -q 'failed to load' "$TEST_DIR/error"
printf 'ok - kernel load failure preserves the original error\n'
