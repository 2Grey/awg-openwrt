---
layout: default
title: "OpenWrt 25.12.5 loongarch64/generic"
---

# AmneziaWG feed

Index of [(root)](https://2grey.github.io/awg-openwrt/) / [25.12.5](https://2grey.github.io/awg-openwrt/25.12.5/) / [loongarch64](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/)

- OpenWrt version: `25.12.5`
- Target: `loongarch64`
- Subtarget: `generic`
- Package architecture: `loongarch64_generic`
- Package format: `apk`

## Upstream OpenWrt target

[https://downloads.openwrt.org/releases/25.12.5/targets/loongarch64/generic/](https://downloads.openwrt.org/releases/25.12.5/targets/loongarch64/generic/)


## Configure Feed

```sh
mkdir -p /etc/apk/keys
wget -O /etc/apk/keys/awg-openwrt-feed.pem "https://2grey.github.io/awg-openwrt/keys/awg-openwrt-feed.pem"
echo "https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/packages.adb" >> /etc/apk/repositories.d/customfeeds.list
```

## Install Packages

```sh
apk update
apk add amneziawg-tools kmod-amneziawg luci-proto-amneziawg
```


<script src="https://2grey.github.io/awg-openwrt/assets/copy-code.js?v=2"></script>

## Feed files

- [amneziawg-tools-3.0.20260805-r1.apk](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/amneziawg-tools-3.0.20260805-r1.apk)
- [amneziawg-tools-3.1.20260812-r1.apk](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/amneziawg-tools-3.1.20260812-r1.apk)
- [feed.json](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/feed.json)
- [index.json](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/index.json)
- [kmod-amneziawg-6.12.94.3.0.20260731-r1.apk](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/kmod-amneziawg-6.12.94.3.0.20260731-r1.apk)
- [kmod-amneziawg-6.12.94.3.1.20260812-r1.apk](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/kmod-amneziawg-6.12.94.3.1.20260812-r1.apk)
- [kmod-amneziawg-6.12.94.3.1.20260828-r1.apk](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/kmod-amneziawg-6.12.94.3.1.20260828-r1.apk)
- [kmod-amneziawg-6.12.94.3.1.20260906-r1.apk](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/kmod-amneziawg-6.12.94.3.1.20260906-r1.apk)
- [kmod-amneziawg-6.12.94.3.1.20261113.02-r2.apk](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/kmod-amneziawg-6.12.94.3.1.20261113.02-r2.apk)
- [luci-i18n-amneziawg-ru-0.260807.66442.apk](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/luci-i18n-amneziawg-ru-0.260807.66442.apk)
- [luci-i18n-amneziawg-ru-0.apk](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/luci-i18n-amneziawg-ru-0.apk)
- [luci-proto-amneziawg-3.0.0-r1.apk](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/luci-proto-amneziawg-3.0.0-r1.apk)
- [luci-proto-amneziawg-3.1.0-r1.apk](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/luci-proto-amneziawg-3.1.0-r1.apk)
- [luci-proto-amneziawg-3.1.1-r1.apk](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/luci-proto-amneziawg-3.1.1-r1.apk)
- [luci-proto-amneziawg-3.1.1-r2.apk](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/luci-proto-amneziawg-3.1.1-r2.apk)
- [packages.adb](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/packages.adb)
- [sha256sums.txt](https://2grey.github.io/awg-openwrt/25.12.5/loongarch64/generic/sha256sums.txt)
