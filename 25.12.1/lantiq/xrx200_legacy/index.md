---
layout: default
title: "OpenWrt 25.12.1 lantiq/xrx200_legacy"
---

# AmneziaWG feed

Index of [(root)](https://2grey.github.io/awg-openwrt/) / [25.12.1](https://2grey.github.io/awg-openwrt/25.12.1/) / [lantiq](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/)

- OpenWrt version: `25.12.1`
- Target: `lantiq`
- Subtarget: `xrx200_legacy`
- Package architecture: `mips_24kc`
- Package format: `apk`

## Upstream OpenWrt target

[https://downloads.openwrt.org/releases/25.12.1/targets/lantiq/xrx200_legacy/](https://downloads.openwrt.org/releases/25.12.1/targets/lantiq/xrx200_legacy/)


## Configure Feed

```sh
mkdir -p /etc/apk/keys
wget -O /etc/apk/keys/awg-openwrt-feed.pem "https://2grey.github.io/awg-openwrt/keys/awg-openwrt-feed.pem"
echo "https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/packages.adb" >> /etc/apk/repositories.d/customfeeds.list
```

## Install Packages

```sh
apk update
apk add amneziawg-tools kmod-amneziawg luci-proto-amneziawg
```


<script src="https://2grey.github.io/awg-openwrt/assets/copy-code.js?v=2"></script>

## Feed files

- [amneziawg-tools-3.0.20260805-r1.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/amneziawg-tools-3.0.20260805-r1.apk)
- [amneziawg-tools-3.1.20260812-r1.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/amneziawg-tools-3.1.20260812-r1.apk)
- [amneziawg-tools_v25.12.1_mips_24kc_lantiq_xrx200_legacy.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/amneziawg-tools_v25.12.1_mips_24kc_lantiq_xrx200_legacy.apk)
- [feed.json](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/feed.json)
- [index.json](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/index.json)
- [kmod-amneziawg-6.12.74.3.0.20260731-r1.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/kmod-amneziawg-6.12.74.3.0.20260731-r1.apk)
- [kmod-amneziawg-6.12.74.3.1.20260812-r1.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/kmod-amneziawg-6.12.74.3.1.20260812-r1.apk)
- [kmod-amneziawg-6.12.74.3.1.20260828-r1.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/kmod-amneziawg-6.12.74.3.1.20260828-r1.apk)
- [kmod-amneziawg-6.12.74.3.1.20260906-r1.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/kmod-amneziawg-6.12.74.3.1.20260906-r1.apk)
- [kmod-amneziawg-6.12.74.3.1.20261113.02-r2.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/kmod-amneziawg-6.12.74.3.1.20261113.02-r2.apk)
- [kmod-amneziawg_v25.12.1_mips_24kc_lantiq_xrx200_legacy.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/kmod-amneziawg_v25.12.1_mips_24kc_lantiq_xrx200_legacy.apk)
- [luci-i18n-amneziawg-ru-0.260808.36966.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/luci-i18n-amneziawg-ru-0.260808.36966.apk)
- [luci-i18n-amneziawg-ru-0.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/luci-i18n-amneziawg-ru-0.apk)
- [luci-i18n-amneziawg-ru_v25.12.1_mips_24kc_lantiq_xrx200_legacy.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/luci-i18n-amneziawg-ru_v25.12.1_mips_24kc_lantiq_xrx200_legacy.apk)
- [luci-proto-amneziawg-3.0.0-r1.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/luci-proto-amneziawg-3.0.0-r1.apk)
- [luci-proto-amneziawg-3.1.0-r1.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/luci-proto-amneziawg-3.1.0-r1.apk)
- [luci-proto-amneziawg-3.1.1-r1.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/luci-proto-amneziawg-3.1.1-r1.apk)
- [luci-proto-amneziawg-3.1.1-r2.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/luci-proto-amneziawg-3.1.1-r2.apk)
- [luci-proto-amneziawg_v25.12.1_mips_24kc_lantiq_xrx200_legacy.apk](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/luci-proto-amneziawg_v25.12.1_mips_24kc_lantiq_xrx200_legacy.apk)
- [packages.adb](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/packages.adb)
- [sha256sums.txt](https://2grey.github.io/awg-openwrt/25.12.1/lantiq/xrx200_legacy/sha256sums.txt)
