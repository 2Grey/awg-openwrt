---
layout: default
title: "OpenWrt 25.12.3 siflower/sf21"
---

# AmneziaWG feed

Index of [(root)](https://2grey.github.io/awg-openwrt/) / [25.12.3](https://2grey.github.io/awg-openwrt/25.12.3/) / [siflower](https://2grey.github.io/awg-openwrt/25.12.3/siflower/)

- OpenWrt version: `25.12.3`
- Target: `siflower`
- Subtarget: `sf21`
- Package architecture: `riscv64_generic`
- Package format: `apk`

## Upstream OpenWrt target

[https://downloads.openwrt.org/releases/25.12.3/targets/siflower/sf21/](https://downloads.openwrt.org/releases/25.12.3/targets/siflower/sf21/)


## Configure Feed

```sh
mkdir -p /etc/apk/keys
wget -O /etc/apk/keys/awg-openwrt-feed.pem "https://2grey.github.io/awg-openwrt/keys/awg-openwrt-feed.pem"
echo "https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/packages.adb" >> /etc/apk/repositories.d/customfeeds.list
```

## Install Packages

```sh
apk update
apk add amneziawg-tools kmod-amneziawg luci-proto-amneziawg
```


<script src="https://2grey.github.io/awg-openwrt/assets/copy-code.js?v=2"></script>

## Feed files

- [amneziawg-tools-3.0.20260805-r1.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/amneziawg-tools-3.0.20260805-r1.apk)
- [amneziawg-tools-3.1.20260812-r1.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/amneziawg-tools-3.1.20260812-r1.apk)
- [amneziawg-tools_v25.12.3_riscv64_generic_siflower_sf21.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/amneziawg-tools_v25.12.3_riscv64_generic_siflower_sf21.apk)
- [feed.json](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/feed.json)
- [index.json](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/index.json)
- [kmod-amneziawg-6.12.85.3.0.20260731-r1.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/kmod-amneziawg-6.12.85.3.0.20260731-r1.apk)
- [kmod-amneziawg-6.12.85.3.1.20260812-r1.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/kmod-amneziawg-6.12.85.3.1.20260812-r1.apk)
- [kmod-amneziawg-6.12.85.3.1.20260828-r1.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/kmod-amneziawg-6.12.85.3.1.20260828-r1.apk)
- [kmod-amneziawg-6.12.85.3.1.20260906-r1.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/kmod-amneziawg-6.12.85.3.1.20260906-r1.apk)
- [kmod-amneziawg-6.12.85.3.1.20261113.02-r2.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/kmod-amneziawg-6.12.85.3.1.20261113.02-r2.apk)
- [kmod-amneziawg_v25.12.3_riscv64_generic_siflower_sf21.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/kmod-amneziawg_v25.12.3_riscv64_generic_siflower_sf21.apk)
- [luci-i18n-amneziawg-ru-0.260808.23534.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/luci-i18n-amneziawg-ru-0.260808.23534.apk)
- [luci-i18n-amneziawg-ru-0.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/luci-i18n-amneziawg-ru-0.apk)
- [luci-i18n-amneziawg-ru_v25.12.3_riscv64_generic_siflower_sf21.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/luci-i18n-amneziawg-ru_v25.12.3_riscv64_generic_siflower_sf21.apk)
- [luci-proto-amneziawg-3.0.0-r1.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/luci-proto-amneziawg-3.0.0-r1.apk)
- [luci-proto-amneziawg-3.1.0-r1.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/luci-proto-amneziawg-3.1.0-r1.apk)
- [luci-proto-amneziawg-3.1.1-r1.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/luci-proto-amneziawg-3.1.1-r1.apk)
- [luci-proto-amneziawg-3.1.1-r2.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/luci-proto-amneziawg-3.1.1-r2.apk)
- [luci-proto-amneziawg_v25.12.3_riscv64_generic_siflower_sf21.apk](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/luci-proto-amneziawg_v25.12.3_riscv64_generic_siflower_sf21.apk)
- [packages.adb](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/packages.adb)
- [sha256sums.txt](https://2grey.github.io/awg-openwrt/25.12.3/siflower/sf21/sha256sums.txt)
