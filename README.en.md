# AmneziaWG packages for routers running OpenWrt

English | [Russian](README.md)

![AmneziaWG2.0](https://img.shields.io/badge/AmneziaWG-2.0-green)
![AmneziaWG3.0](https://img.shields.io/badge/AmneziaWG-3.0-orange)
![AmneziaWG3.1](https://img.shields.io/badge/AmneziaWG-3.1-red)

![OpenWrt 24](https://img.shields.io/badge/OpenWrt-24.10.0_~_24.10.8-blue)
![OpenWrt 25](https://img.shields.io/badge/OpenWrt-25.12.0_~_25.12.7-teal)

[![AmneziaWG OpenWrt Feed](https://img.shields.io/badge/AmneziaWG-OpenWrt_Feed-yellow?style=for-the-badge&logo=openwrt)](https://2grey.github.io/awg-openwrt)

## AWG 3.1 Support

The `master` branch contains an aligned set of AWG 3.1 components:

- `kmod-amneziawg` — `v3.1.20261113-02`;
- `amneziawg-tools` — `v3.1.20260812`;
- `luci-proto-amneziawg` — `v3.1.1` — Web interface and import/export of AWG 3.1 configurations.

The netifd and LuCI support `HeaderProtectionKey`, `ContentPaddingAddition`,
`RekeyAfterTime`, `RekeyTimeout`, `RejectAfterTime`, `KeepaliveTimeout`,
`MaxHandshakeAttempts`, `RandomTrailers`, `DisableCookies`, the `H1-H4`
ranges, and the `PersistentKeepalive` range.

`RandomTrailers` and `DisableCookies` accept `on` or `off`. `RandomTrailers`
must have the same value on both sides. A 3.1 implementation remains compatible
with existing AWG 3.0 configurations when both new settings are absent or off.

Ranges are specified as `lower-upper` (for example, `20-30`) or as a single number.  
When using `HeaderProtectionKey`, the `S1-S4` parameters must be at least 12.

## Custom package feed (GitHub Pages)

This repository also publishes a full-featured [OpenWrt package feed](https://2grey.github.io/awg-openwrt/) with signed IPK repositories for OpenWrt 24.x and signed APK repositories for OpenWrt 25.x and later.

To update the feed from existing GitHub Releases, open **Actions → Build OpenWrt Feed (By Series) → Run workflow** and select `25.12` or `24.10`. Leave `targets` and `subtargets` empty for all platforms or set both filters. For a single version, use **Build OpenWrt Feed**.

[How to upgrade OpenWrt 24.10 or 25.12 using our ASU server](docs/attended-sysupgrade.en.md)

## Installation

### Minimal installation for splify2

If splify2 manages your tunnels, run this command over SSH:

```sh
sh <(wget -O - https://raw.githubusercontent.com/2Grey/awg-openwrt/refs/heads/master/amneziawg-feed-install.sh) -m
```

The `-m` option installs `kmod-amneziawg`, `amneziawg-tools` and their dependencies.
It preserves existing LuCI packages and skips interface setup and network restarts.
Once the module is ready, open **splify2 → Plugins** and install `awg`.
To manage interfaces in LuCI, use the full installation below.

### Via the custom package feed

1. Install the packages from the signed feed. The exact OpenWrt version and target platform are detected automatically:

   Add the `-r` option to install the Russian localization package.

   ```sh
   sh <(wget -O - https://raw.githubusercontent.com/2Grey/awg-openwrt/refs/heads/master/amneziawg-feed-install.sh)
   ```

   When migrating from `Slava-Shchipunov/awg-openwrt`, the installer removes
   the legacy feed, replaces identity-hash constraints only for AWG packages
   installed from local files.

   Before installing `luci-proto-amneziawg`, the script removes the conflicting
   `luci-app-amneziawg` package if it is installed. Existing interface
   configuration is not removed.

2. Review the installation report. Both installers check the tools, module autoload
   and running module version. They run `modprobe amneziawg` if needed.
   If an older module remains loaded after an upgrade, the installer recommends a reboot.
3. If `netifd` has yet to register AmneziaWG, enter `y` to restart the network.
   This may disconnect SSH or LuCI. The default answer and runs without a terminal
   defer the restart. You can run `/etc/init.d/network restart` later.
4. Open **Network → Interfaces → Add new interface** in LuCI and select
   `AmneziaWG VPN`. If LuCI shows a cached version, press `Ctrl+F5`.

### Via the setup script

The `amneziawg-install.sh` script downloads packages for your device from GitHub Releases
and offers to configure an AmneziaWG interface.

If another `awg-openwrt` feed is configured (including one for an older OpenWrt
version), the script shows its URL and offers to abort installation, overwrite
the feed with the current 2Grey URL and install its signing key, or continue
without changes. Installation is aborted by default. If you continue, all
configured feeds undergo the usual availability check.

If you agree to configure an interface, enter the configuration parameters requested by the script. The script creates the interface, configures its firewall rules, and enables routing for the addresses in `AllowedIPs`. By default, this routes all IPv4 and IPv6 traffic through the tunnel by enabling **Route Allowed IPs** in the peer settings.

To run the script, connect to the router via SSH, enter the following command, and follow the on-screen instructions:

```sh
sh <(wget -O - https://raw.githubusercontent.com/2Grey/awg-openwrt/refs/heads/master/amneziawg-install.sh)
```

If a GitHub Releases package download fails, the installer automatically tries
`ghproxy.net`, `ghfast.top`, `gh-proxy.com`, and `gh-proxy.org`, in that order.
For each package, all sources are tried with the current package manager's
extension (`.apk` or `.ipk`) before trying the alternate extension.
Each attempt has a 20-second response timeout.

Set the optional `AWG_GITHUB_PROXY` environment variable to an HTTP(S) URL prefix
to try your own mirror **before direct GitHub downloads**. If it fails, the
installer continues through the other sources. The full GitHub URL is appended
to the prefix, for example
`https://ghfast.top/https://github.com/2Grey/awg-openwrt/releases/download/...`.
This is a GitHub mirror service URL, rather than an HTTP CONNECT/SOCKS proxy.

For an already downloaded script:

```sh
AWG_GITHUB_PROXY='https://ghfast.top/' sh amneziawg-install.sh
```

If the script itself cannot be downloaded directly, fetch it through a mirror
and then run it with the variable:

```sh
wget -O /tmp/amneziawg-install.sh \
  'https://ghfast.top/https://raw.githubusercontent.com/2Grey/awg-openwrt/refs/heads/master/amneziawg-install.sh' &&
AWG_GITHUB_PROXY='https://ghfast.top/' sh /tmp/amneziawg-install.sh
```

The variable only affects this installer's GitHub Releases package downloads.
Feed checks by `apk`/`opkg` use their configured URLs. Public mirrors are operated
by third parties; availability depends on your network.

> [!IMPORTANT]
> After saving interface settings, including imports with `-c`, the script asks for
> confirmation before restarting the network. If you decline or run without a terminal,
> apply the settings later with `/etc/init.d/network restart`.
> If an older kernel module remains loaded after an upgrade, reboot the router and run the script again.
> After updating the packages, also clear the browser cache for LuCI JavaScript:
> hard-refresh the page (`Ctrl+F5`) or open LuCI in a private browser window.

Additional script options:

| Option | Description |
|--------|-------------|
| `-e` | Do not install the localization package |
| `-m` | Install only the module and tools for splify2. Incompatible with `-a`, `-c` and `-i` |
| `-n` | Do not configure the AmneziaWG interface |
| `-a` | Connection profile: 2.0, 3.0, 3.1, or auto (default: auto) |
| `-c` | Import connection settings from a `.conf` file |
| `-s` | Skip package installation and use the installed AmneziaWG packages |
| `-i` | OpenWrt interface name (default: `awg1`) |

The installer can configure AWG 2.0, 3.0, and 3.1 connection profiles.

The imported configuration must contain exactly one `[Peer]` section. Configure multiple peers through LuCI.

```sh
sh amneziawg-install.sh -e -a auto -c /root/client.conf
```

To enter settings interactively for a specific connection profile:

```sh
sh amneziawg-install.sh -a 2.0
sh amneziawg-install.sh -a 3.0
sh amneziawg-install.sh -a 3.1
```

> [!NOTE]
> The script checks the version reported by the installed `amneziawg-tools` and refuses to configure a newer profile when the installed version does not support it.
> If an older kernel module is still loaded after an upgrade, reboot the router and run the script again.

### Checking router information

The script prints the OpenWrt and LuCI versions, the `target` and `subtarget`,
both LuCI package variants, legacy feeds, AWG constraints from `/etc/apk/world`,
the actual LuCI parser status, and the loaded AmneziaWG kernel module version:

```sh
sh <(wget -O - https://raw.githubusercontent.com/2Grey/awg-openwrt/refs/heads/master/amneziawg-check.sh)
```

### Manual package installation

Download the three required packages for your platform from the [Releases](https://github.com/2Grey/awg-openwrt/releases) page: `amneziawg-tools_*`, `kmod-amneziawg_*`, and `luci-proto-amneziawg_*`. For Russian localization, also download the optional `luci-i18n-amneziawg-ru_*` package. OpenWrt 24.10 uses `.ipk` packages, while OpenWrt 25.12 uses `.apk` packages.

#### Selecting packages for your device

Follow the [Specify build variables](https://github.com/itdoginfo/domain-routing-openwrt/wiki/Amnezia-WG-Build#%D1%83%D0%BA%D0%B0%D0%B7%D1%8B%D0%B2%D0%B0%D0%B5%D0%BD%D0%BD%D1%8B%D0%B5-%D0%B4%D0%BB%D1%8F-%D1%81%D0%B1%D0%BE%D1%80%D0%BA%D0%B8) instructions to determine your device's `target` and `subtarget`.

Open the release page for your OpenWrt version and use your browser's page search (Ctrl+F) to find the three required packages for your device. Their names end in `target_subtarget.ipk` for OpenWrt 24.10 or `target_subtarget.apk` for OpenWrt 25.12.

#### Supported OpenWrt versions

1. [25.12.7](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.7) – AWG-3.1
2. [25.12.6](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.6) – AWG-3.1
3. [25.12.5](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.5) – AWG-3.1
4. [25.12.4](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.4) – AWG-3.1
5. [25.12.3](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.3) – AWG-3.1
6. [25.12.2](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.2) – AWG-3.1
7. [25.12.1](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.1) – AWG-3.1
8. [25.12.0](https://github.com/2Grey/awg-openwrt/releases/tag/v25.12.0) – AWG-3.1
9. [24.10.8](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.8) – AWG-3.1
10. [24.10.7](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.7) – AWG-3.1
11. [24.10.6](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.6) – AWG-3.1
12. [24.10.5](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.5) – AWG-3.1
13. [24.10.4](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.4) – AWG-3.1
14. [24.10.3](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.3) – AWG-3.1
15. [24.10.2](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.2) – AWG-3.1
16. [24.10.1](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.1) – AWG-3.1
17. [24.10.0](https://github.com/2Grey/awg-openwrt/releases/tag/v24.10.0) – AWG-3.1

## Building packages

This repository includes a script that retrieves the list of supported platforms from the OpenWrt website and automatically starts building AmneziaWG packages for all devices.

Builds for older OpenWrt versions are available in the [Slava-Shchipunov/awg-openwrt](https://github.com/Slava-Shchipunov/awg-openwrt) repository.

### Building for one OpenWrt release series

Open **Actions → Build OpenWrt Packages (By Series) → Run workflow** and select the source branch and OpenWrt release series (`25.12` or `24.10`). Leave both filters empty to build all platforms. To limit the build, set both filters, for example `targets` = `mediatek` and `subtargets` = `filogic`. Click **Run workflow**.

Start each series separately. Both series can run at the same time and share the available runners. Within each series, the workflow updates packages in every published stable release one version at a time, with platforms running in parallel. If a build fails, the remaining versions still run and the series run reports a failure. Feed and Snapshot run separately.

### Building for all supported devices

1. Create a fork of this repository.
2. Open the **Actions** tab and enable GitHub Actions. They are disabled by default in forks.
3. Open the **Code** tab, select **Releases** on the right side of the page, and click **Draft a new release**.
4. Click **Choose a tag** and create a tag in the `vX.X.X` format, where `X.X.X` is the required OpenWrt version, for example `v24.10.8`.
5. Select the `master` branch as the target.
6. Enter a release title.
7. Click **Publish release**. Creating the tag starts the package build.

GitHub provides free standard runners for public repositories. The existing workflows have run up to 20 jobs in parallel. Each job usually takes 10–15 minutes, while a complete build takes about 60 minutes.

### Building for a specific platform

Instructions for building AWG 1.0 packages for a specific platform are available in the [Wiki](https://github.com/itdoginfo/domain-routing-openwrt/wiki/Amnezia-WG-Build). Such a build takes about two hours.

The current AWG 3.1 stack, which is compatible with AWG 2.0 and 3.0 connection profiles, can be built for specific platforms as follows:

1. Create a fork of this repository.
2. Open the **Actions** tab and enable GitHub Actions. They are disabled by default in forks.
3. Select **Build OpenWrt Packages** from the workflow list on the left.
4. Click **Run workflow**.
5. Enter the OpenWrt version, for example `24.10.8`; a comma-separated list of `target` values, for example `stm32,ramips`; and a comma-separated list of `subtarget` values, for example `stm32mp1,mt7621`. Only existing `target/subtarget` pairs are built.
6. Click **Run workflow**. A build for one device usually takes 10–15 minutes; after it completes, a release is created for the specified OpenWrt version.

### Building for OpenWrt Snapshot

The **Build OpenWrt Snapshot** workflow checks the current OpenWrt Snapshot revision and kernel ABI, builds APK packages, and publishes them as a prerelease. If all four packages for that revision, platform, and ABI have already been published, the duplicate build is skipped.

To start it manually, open **Actions → Build OpenWrt Snapshot → Run workflow**. Leave `target` and `subtarget` empty to build every available platform. To run a selective build, provide both comma-separated lists.

Enable **force_rebuild** to rebuild packages even if they are already published for the current revision and ABI, for example after updating AmneziaWG. Existing APK assets in the matching prerelease will be replaced. This option is disabled by default; scheduled builds still skip already published package sets. For GL-MT6000, use `targets: mediatek` and `subtargets: filogic`.

The workflow also runs every third day of the month at `21:17 UTC` using the `17 21 */3 * *` schedule and checks every supported `target/subtarget` pair. `microchipsw/lan969x` is temporarily skipped because its Snapshot SDK cannot package `kmod-crypto-xxhash` while `xxhash.ko` is built into the kernel.

GitHub runs scheduled workflows only from the repository's default branch. GitHub Actions must also be enabled in forks.
