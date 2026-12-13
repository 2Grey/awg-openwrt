#!/bin/sh

# Install AmneziaWG from the signed awg-openwrt package feed.
# Keep this script compatible with BusyBox ash used by OpenWrt.

FEED_ROOT="https://2grey.github.io/awg-openwrt"
LEGACY_FEED_PATTERN="slava-shchipunov.github.io/awg-openwrt"
LEGACY_FEED_SED_PATTERN="slava-shchipunov\.github\.io/awg-openwrt"
INSTALL_TRANSLATION=0
MINIMAL=0
TEMP_KEY=""

APK_REPOSITORIES_FILE=${APK_REPOSITORIES_FILE:-/etc/apk/repositories}
APK_REPOSITORIES_DIR=${APK_REPOSITORIES_DIR:-/etc/apk/repositories.d}
APK_KEY_DIR=${APK_KEY_DIR:-/etc/apk/keys}
OPKG_FEED_CONFIG=${OPKG_FEED_CONFIG:-/etc/opkg/customfeeds.conf}
LUCI_PROTOCOL_FILE=${LUCI_PROTOCOL_FILE:-/www/luci-static/resources/protocol/amneziawg.js}

info() {
    printf '\033[32;1m%s\033[0m\n' "$*"
}

error() {
    printf '\033[31;1m%s\033[0m\n' "$*" >&2
}

die() {
    error "$1"
    exit 1
}

usage() {
    cat <<EOF
Usage: ${0##*/} [-r | -m] [-h]
    -r    also install the Russian LuCI translation
    -m    install only the kernel module and tools (e.g. for splify2)
    -h    show this help

The script detects the exact OpenWrt version and target, configures the
signed awg-openwrt feed, and installs AmneziaWG packages from it.
EOF
}

cleanup() {
    if [ -n "$TEMP_KEY" ] && [ -f "$TEMP_KEY" ]; then
        rm -f "$TEMP_KEY"
    fi
}

is_package_installed() {
    case "$PACKAGE_MANAGER" in
        apk) apk info -e "$1" >/dev/null 2>&1 ;;
        opkg) opkg status "$1" 2>/dev/null | grep -q '^Status: .* installed$' ;;
        *) return 1 ;;
    esac
}

remove_package() {
    case "$PACKAGE_MANAGER" in
        apk) apk del "$1" ;;
        opkg) opkg remove "$1" ;;
        *) return 1 ;;
    esac
}

remove_legacy_feed_from_file() {
    LEGACY_CONFIG_FILE=$1
    [ -f "$LEGACY_CONFIG_FILE" ] || return 0
    grep -F -q "$LEGACY_FEED_PATTERN" "$LEGACY_CONFIG_FILE" 2>/dev/null || return 0

    if [ "${LEGACY_FEED_NOTICE_SHOWN:-0}" -eq 0 ]; then
        info "Legacy awg-openwrt feed detected. It will be removed to avoid package and signing-key conflicts:"
        LEGACY_FEED_NOTICE_SHOWN=1
    fi
    printf '  %s\n' "$LEGACY_CONFIG_FILE"
    LEGACY_TEMP_FILE="${LEGACY_CONFIG_FILE}.awg-migrate.$$"
    if ! sed "\\|$LEGACY_FEED_SED_PATTERN|d" "$LEGACY_CONFIG_FILE" > "$LEGACY_TEMP_FILE" ||
        ! cat "$LEGACY_TEMP_FILE" > "$LEGACY_CONFIG_FILE"; then
        rm -f "$LEGACY_TEMP_FILE"
        die "Unable to remove the legacy feed from $LEGACY_CONFIG_FILE."
    fi
    rm -f "$LEGACY_TEMP_FILE"
}

remove_legacy_feeds() {
    LEGACY_FEED_NOTICE_SHOWN=0

    remove_legacy_feed_from_file "$OPKG_FEED_CONFIG"
    remove_legacy_feed_from_file "$APK_REPOSITORIES_FILE"
    for LEGACY_CONFIG_FILE in "$APK_REPOSITORIES_DIR"/*.list; do
        remove_legacy_feed_from_file "$LEGACY_CONFIG_FILE"
    done
}

remove_conflicting_luci_package() {
    DESIRED_LUCI_PACKAGE=$1
    case "$DESIRED_LUCI_PACKAGE" in
        luci-proto-amneziawg) CONFLICTING_LUCI_PACKAGE="luci-app-amneziawg" ;;
        luci-app-amneziawg) CONFLICTING_LUCI_PACKAGE="luci-proto-amneziawg" ;;
        *) die "Unsupported LuCI package: $DESIRED_LUCI_PACKAGE" ;;
    esac

    if is_package_installed "$CONFLICTING_LUCI_PACKAGE"; then
        info "$CONFLICTING_LUCI_PACKAGE conflicts with $DESIRED_LUCI_PACKAGE and will be removed before installation."
        remove_package "$CONFLICTING_LUCI_PACKAGE" ||
            die "Unable to remove conflicting package $CONFLICTING_LUCI_PACKAGE."
    fi
}

verify_luci_parser() {
    if [ ! -r "$LUCI_PROTOCOL_FILE" ]; then
        die "Installed LuCI parser was not found at $LUCI_PROTOCOL_FILE."
    fi

    # LuCI minifies packaged JavaScript, so do not depend on whitespace or
    # the exact call expression used in the source file.
    if ! grep -q 'validateUint16Range' "$LUCI_PROTOCOL_FILE"; then
        die "The LuCI parser on disk is outdated and does not accept AWG 3.x PersistentKeepalive ranges. Reinstall luci-proto-amneziawg and run this installer again."
    fi

    info "Verified the installed AWG 3.x LuCI parser."
}

# Both installers run standalone via wget. Keep this block identical.
SYS_MODULE_DIR=${SYS_MODULE_DIR:-/sys/module}
MODULES_D_DIR=${MODULES_D_DIR:-/etc/modules.d}
MODULE_PATH="$SYS_MODULE_DIR/amneziawg"
MODULE_WAS_LOADED=0
REBOOT_REQUIRED=0

installed_module_release() {
    # OpenWrt prefixes the module release with the kernel version and
    # appends the packaging revision, e.g. 6.12.112.3.1.20261113.02-r2.
    case "$1" in
        apk) apk list -I kmod-amneziawg 2>/dev/null |
            awk '/^kmod-amneziawg-[0-9]/ { sub(/^kmod-amneziawg-/, "", $1); print $1; exit }' ;;
        opkg) opkg status kmod-amneziawg 2>/dev/null |
            awk '/^Version: / { print $2; exit }' ;;
    esac | awk -v prefix="$(uname -r)." '
        index($0, prefix) == 1 { sub(/-r[0-9]+$/, ""); print substr($0, length(prefix) + 1) }
    '
}

remember_loaded_module() {
    if [ -d "$MODULE_PATH" ]; then
        MODULE_WAS_LOADED=1
        PREVIOUS_MODULE_RELEASE=$(installed_module_release "$1")
    fi
}

extract_last_awg_release_from_log() {
    sed -n 's/.*amneziawg: AmneziaWG \([^[:space:]]*\) loaded\..*/\1/p' |
        tail -n 1
}

loaded_module_release() {
    if [ -r "$MODULE_PATH/version" ] && IFS= read -r release < "$MODULE_PATH/version" && [ -n "$release" ]; then
        printf '%s\n' "$release"
    else
        dmesg 2>/dev/null | extract_last_awg_release_from_log
    fi
}

check_awg_runtime() {
    printf '\nAmneziaWG installation check\n'
    INSTALLED_MODULE_RELEASE=$(installed_module_release "$1")
    printf '[OK] kmod-amneziawg installed (%s).\n' "${INSTALLED_MODULE_RELEASE:-version unknown}"
    if grep -Eq '^[[:space:]]*amneziawg([[:space:]]|$)' "$MODULES_D_DIR"/* 2>/dev/null; then
        printf '[OK] Kernel module autoload configured.\n'
    else
        printf '[!] No autoload entry in %s. After reboot, run modprobe amneziawg if needed.\n' "$MODULES_D_DIR"
    fi

    AWG_TOOLS_VERSION=$(awg --version) || die "Unable to run awg --version. Check amneziawg-tools."
    [ -n "$AWG_TOOLS_VERSION" ] || die "awg --version returned no version."
    printf '[OK] %s\n' "$AWG_TOOLS_VERSION"
    if [ ! -d "$MODULE_PATH" ]; then
        modprobe amneziawg || printf '[!] modprobe amneziawg failed.\n' >&2
    fi
    if [ ! -d "$MODULE_PATH" ]; then
        dmesg 2>/dev/null | grep -i amneziawg | tail -n 5 >&2
        if [ "$MINIMAL" -eq 0 ] && command -v amneziawg-go >/dev/null 2>&1; then
            printf '[!] Kernel module unavailable. Using the installed amneziawg-go fallback.\n'
            RUNNING_AWG_RELEASE=""
            return 0
        fi
        die "AmneziaWG failed to load. Check kmod-amneziawg for kernel $(uname -r) and the errors above."
    fi

    RUNNING_AWG_RELEASE=$(loaded_module_release)
    printf '[OK] Kernel module loaded (%s).\n' "${RUNNING_AWG_RELEASE:-version unknown}"
    # The old module can stay resident across a package upgrade. If the
    # kernel log has rotated, compare the pre/post package releases instead.
    previous=${RUNNING_AWG_RELEASE:-${PREVIOUS_MODULE_RELEASE:-}}
    if [ "$MODULE_WAS_LOADED" -eq 1 ] && [ -n "$previous" ] &&
        [ -n "$INSTALLED_MODULE_RELEASE" ] && [ "$previous" != "$INSTALLED_MODULE_RELEASE" ]; then
        REBOOT_REQUIRED=1
        printf '[!] Reboot the router to activate AmneziaWG %s. The module was already loaded before installation.\n' "$INSTALLED_MODULE_RELEASE"
    elif [ "$MODULE_WAS_LOADED" -eq 1 ] &&
        { [ -z "$RUNNING_AWG_RELEASE" ] || [ -z "$INSTALLED_MODULE_RELEASE" ]; }; then
        printf '[!] Unable to compare the loaded and installed module versions.\n'
    else
        printf '[OK] Kernel module ready. No router reboot needed.\n'
    fi
    case "$RUNNING_AWG_RELEASE/$AWG_TOOLS_VERSION" in
        3.1.*/*'amneziawg-tools v3.1.'*) printf '[OK] Kernel module and tools support AWG 3.1.\n' ;;
    esac
}

network_protocol_state() {
    handlers=$(ubus call network get_proto_handlers 2>/dev/null) || return 2
    [ -n "$handlers" ] || return 2
    printf '%s\n' "$handlers" | grep -Eq '"amneziawg"[[:space:]]*:'
}

confirm_network_restart() {
    [ -t 0 ] || return 1
    printf 'Restarting the network may disconnect SSH and LuCI.\nRestart network now? [y/N] '
    IFS= read -r answer || return 1
    case "$answer" in
        y | Y | yes | YES) return 0 ;;
        *) return 1 ;;
    esac
}

restart_network() {
    /etc/init.d/network restart
}

check_network_protocol() {
    settings_saved=$1
    if ubus list luci.amneziawg 2>/dev/null | grep -qx 'luci\.amneziawg'; then
        printf '[OK] LuCI AmneziaWG RPC service available.\n'
    else
        printf '[!] LuCI AmneziaWG RPC service unavailable. Check /etc/init.d/rpcd status.\n'
    fi
    state=0
    network_protocol_state || state=$?
    if [ "$state" -eq 0 ]; then
        printf '[OK] AmneziaWG registered in netifd.\n'
        [ "$settings_saved" -eq 1 ] || return 0
    elif [ "$state" -eq 2 ]; then
        printf '[!] Cannot query netifd. Check ubus call network get_proto_handlers.\n'
        [ "$settings_saved" -eq 1 ] || return 0
    else
        printf '[!] AmneziaWG is missing from netifd.\n'
    fi

    if [ "$settings_saved" -eq 1 ]; then
        printf 'Interface settings saved.\n'
    fi
    [ "$REBOOT_REQUIRED" -eq 0 ] || return 0
    if ! confirm_network_restart; then
        printf 'To apply the network changes later, run /etc/init.d/network restart\n'
        return 0
    fi

    restart_network || die "Network restart failed. Check /etc/init.d/network status."
    attempts=5
    until network_protocol_state; do
        [ "$attempts" -gt 0 ] ||
            die "Could not verify AmneziaWG after restart. Check ubus call network get_proto_handlers and logread -e netifd."
        attempts=$((attempts - 1))
        sleep 1
    done
    printf '[OK] AmneziaWG registered in netifd after restart.\n'
}
# End standalone installation checks.

parse_options() {
    while getopts ":hmr" OPTION; do
        case "$OPTION" in
            h)
                usage
                exit 0
                ;;
            r) INSTALL_TRANSLATION=1 ;;
            m) MINIMAL=1 ;;
            \?)
                error "Unknown option: -$OPTARG"
                usage >&2
                exit 1
                ;;
        esac
    done
    shift "$((OPTIND - 1))"
    [ "$#" -eq 0 ] || die "Unexpected positional arguments."
    [ "$MINIMAL" -eq 0 ] || [ "$INSTALL_TRANSLATION" -eq 0 ] ||
        die "Options -m and -r cannot be used together."
}

detect_release() {
    VERSION=""
    RELEASE_TARGET=""

    if command -v ubus >/dev/null 2>&1 && command -v jsonfilter >/dev/null 2>&1; then
        BOARD_INFO=$(ubus call system board 2>/dev/null)
        if [ -n "$BOARD_INFO" ]; then
            VERSION=$(printf '%s\n' "$BOARD_INFO" | jsonfilter -e '@.release.version' 2>/dev/null)
            RELEASE_TARGET=$(printf '%s\n' "$BOARD_INFO" | jsonfilter -e '@.release.target' 2>/dev/null)
        fi
    fi

    if [ -f /etc/openwrt_release ]; then
        if [ -z "$VERSION" ]; then
            VERSION=$(sed -n "s/^DISTRIB_RELEASE=['\"]\{0,1\}\([^'\"]*\)['\"]\{0,1\}$/\1/p" /etc/openwrt_release | head -n 1)
        fi
        if [ -z "$RELEASE_TARGET" ]; then
            RELEASE_TARGET=$(sed -n "s/^DISTRIB_TARGET=['\"]\{0,1\}\([^'\"]*\)['\"]\{0,1\}$/\1/p" /etc/openwrt_release | head -n 1)
        fi
    fi

    [ -n "$VERSION" ] || die "Unable to detect the OpenWrt version."
    [ -n "$RELEASE_TARGET" ] || die "Unable to detect the OpenWrt target."

    case "$VERSION" in
        *[!0-9A-Za-z._-]*) die "Unsafe OpenWrt version value: $VERSION" ;;
    esac

    case "$RELEASE_TARGET" in
        */*) ;;
        *) die "Unexpected OpenWrt target value: $RELEASE_TARGET" ;;
    esac

    TARGET=${RELEASE_TARGET%%/*}
    SUBTARGET=${RELEASE_TARGET#*/}
    case "$TARGET/$SUBTARGET" in
        ''/* | */'' | *[!0-9A-Za-z_/-]*) die "Unsafe OpenWrt target value: $RELEASE_TARGET" ;;
        */*/*) die "Unexpected OpenWrt target value: $RELEASE_TARGET" ;;
    esac

    FEED_URL="$FEED_ROOT/$VERSION/$TARGET/$SUBTARGET"
    info "OpenWrt: $VERSION, target: $TARGET/$SUBTARGET"
    info "Feed: $FEED_URL"
}

detect_package_manager() {
    if command -v apk >/dev/null 2>&1; then
        PACKAGE_MANAGER="apk"
    elif command -v opkg >/dev/null 2>&1; then
        PACKAGE_MANAGER="opkg"
    else
        die "No supported package manager found (apk or opkg)."
    fi
}

install_with_opkg() {
    command -v opkg-key >/dev/null 2>&1 || die "opkg-key is required to add the feed signing key."

    TEMP_KEY="/tmp/awg-openwrt-feed.$$.pub"
    info "Downloading and installing the feed signing key..."
    wget -q -O "$TEMP_KEY" "$FEED_ROOT/keys/awg-openwrt-feed.pub" ||
        die "Unable to download the feed signing key."
    [ -s "$TEMP_KEY" ] || die "The downloaded feed signing key is empty."
    opkg-key add "$TEMP_KEY" >/dev/null || die "Unable to install the feed signing key."

    mkdir -p "${OPKG_FEED_CONFIG%/*}" || die "Unable to create the opkg configuration directory."
    [ -f "$OPKG_FEED_CONFIG" ] || : > "$OPKG_FEED_CONFIG"
    sed -i '\|^[[:space:]]*src/gz[[:space:]][[:space:]]*awg[[:space:]]|d' "$OPKG_FEED_CONFIG" ||
        die "Unable to update $OPKG_FEED_CONFIG."
    printf 'src/gz awg %s\n' "$FEED_URL" >> "$OPKG_FEED_CONFIG" ||
        die "Unable to write $OPKG_FEED_CONFIG."

    info "Updating package indexes..."
    opkg update || die "Unable to update package indexes. Check that a feed exists for this exact OpenWrt build."

    install_feed_packages
}

install_with_apk() {
    REPOSITORY_CONFIG="$APK_REPOSITORIES_DIR/customfeeds.list"
    TEMP_KEY="/tmp/awg-openwrt-feed.$$.pem"

    mkdir -p "$APK_KEY_DIR" "$APK_REPOSITORIES_DIR" || die "Unable to create APK configuration directories."
    info "Downloading and installing the feed signing key..."
    wget -q -O "$TEMP_KEY" "$FEED_ROOT/keys/awg-openwrt-feed.pem" ||
        die "Unable to download the feed signing key."
    [ -s "$TEMP_KEY" ] || die "The downloaded feed signing key is empty."
    mv "$TEMP_KEY" "$APK_KEY_DIR/awg-openwrt-feed.pem" || die "Unable to install the feed signing key."
    TEMP_KEY=""

    [ -f "$REPOSITORY_CONFIG" ] || : > "$REPOSITORY_CONFIG"
    sed -i '\|^[[:space:]]*https://2grey\.github\.io/awg-openwrt/.*packages\.adb[[:space:]]*$|d' "$REPOSITORY_CONFIG" ||
        die "Unable to update $REPOSITORY_CONFIG."
    printf '%s/packages.adb\n' "$FEED_URL" >> "$REPOSITORY_CONFIG" ||
        die "Unable to write $REPOSITORY_CONFIG."

    info "Updating package indexes..."
    apk update || die "Unable to update package indexes. Check that a feed exists for this exact OpenWrt build."

    install_feed_packages
}

install_feed_packages() {
    set -- amneziawg-tools kmod-amneziawg
    if [ "$MINIMAL" -eq 0 ]; then
        remove_conflicting_luci_package "luci-proto-amneziawg"
        set -- "$@" luci-proto-amneziawg
        if [ "$INSTALL_TRANSLATION" -eq 1 ]; then
            set -- "$@" luci-i18n-amneziawg-ru
        fi
    fi
    info "Installing AmneziaWG packages..."
    # Adding named repository packages updates only their world constraints,
    # including identity-hash pins left by local APK file installations.
    # Do not use apk upgrade: OpenWrt does not support package-wide upgrades.
    case "$PACKAGE_MANAGER" in
        apk) apk add --upgrade --latest "$@" ;;
        opkg) opkg install "$@" ;;
    esac || die "Unable to install AmneziaWG packages."
}

main() {
    parse_options "$@"
    [ "$(id -u)" -eq 0 ] || die "Run this script as root."
    command -v wget >/dev/null 2>&1 || die "wget is required."

    detect_release
    detect_package_manager
    remember_loaded_module "$PACKAGE_MANAGER"
    # Remove the old source before replacing its identically named public key.
    remove_legacy_feeds

    case "$PACKAGE_MANAGER" in
        opkg) install_with_opkg ;;
        apk) install_with_apk ;;
    esac

    is_package_installed kmod-amneziawg || die "kmod-amneziawg is missing after installation."
    check_awg_runtime "$PACKAGE_MANAGER"
    if [ "$MINIMAL" -eq 0 ]; then
        verify_luci_parser
        check_network_protocol 0
        info "If LuCI shows an old version, hard-refresh the page (Ctrl+F5)."
    fi
    info "AmneziaWG packages installed successfully."
    info "The feed remains configured and will be used for package updates."
}

trap cleanup EXIT
trap 'exit 1' HUP INT TERM

if [ "${AMNEZIAWG_FEED_INSTALL_SOURCE_ONLY:-0}" != "1" ]; then
    main "$@"
fi
