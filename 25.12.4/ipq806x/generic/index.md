---
layout: default
title: "OpenWrt 25.12.4 ipq806x/generic"
---

# AmneziaWG feed

Index of [(root)](https://2grey.github.io/awg-openwrt/) / [25.12.4](https://2grey.github.io/awg-openwrt/25.12.4/) / [ipq806x](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/)

- OpenWrt version: `25.12.4`
- Target: `ipq806x`
- Subtarget: `generic`
- Package architecture: `arm_cortex-a15_neon-vfpv4`
- Package format: `apk`

## Upstream OpenWrt target

[https://downloads.openwrt.org/releases/25.12.4/targets/ipq806x/generic/](https://downloads.openwrt.org/releases/25.12.4/targets/ipq806x/generic/)


## Configure Feed

```sh
mkdir -p /etc/apk/keys
wget -O /etc/apk/keys/awg-openwrt-feed.pem "https://2grey.github.io/awg-openwrt/keys/awg-openwrt-feed.pem"
echo "https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/packages.adb" >> /etc/apk/repositories.d/customfeeds.list
```

## Install Packages

```sh
apk update
apk add amneziawg-tools kmod-amneziawg luci-proto-amneziawg
```


<script src="https://2grey.github.io/awg-openwrt/assets/copy-code.js?v=2"></script>

## Feed files

- [amneziawg-tools-3.0.20260805-r1.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/amneziawg-tools-3.0.20260805-r1.apk)
- [amneziawg-tools-3.1.20260812-r1.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/amneziawg-tools-3.1.20260812-r1.apk)
- [amneziawg-tools_v25.12.4_arm_cortex-a15_neon-vfpv4_ipq806x_generic.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/amneziawg-tools_v25.12.4_arm_cortex-a15_neon-vfpv4_ipq806x_generic.apk)
- [feed.json](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/feed.json)
- [index.json](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/index.json)
- [kmod-amneziawg-6.12.87.3.0.20260731-r1.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/kmod-amneziawg-6.12.87.3.0.20260731-r1.apk)
- [kmod-amneziawg-6.12.87.3.1.20260812-r1.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/kmod-amneziawg-6.12.87.3.1.20260812-r1.apk)
- [kmod-amneziawg-6.12.87.3.1.20260828-r1.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/kmod-amneziawg-6.12.87.3.1.20260828-r1.apk)
- [kmod-amneziawg-6.12.87.3.1.20260906-r1.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/kmod-amneziawg-6.12.87.3.1.20260906-r1.apk)
- [kmod-amneziawg-6.12.87.3.1.20261113.02-r2.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/kmod-amneziawg-6.12.87.3.1.20261113.02-r2.apk)
- [kmod-amneziawg_v25.12.4_arm_cortex-a15_neon-vfpv4_ipq806x_generic.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/kmod-amneziawg_v25.12.4_arm_cortex-a15_neon-vfpv4_ipq806x_generic.apk)
- [luci-i18n-amneziawg-ru-0.260807.36796.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/luci-i18n-amneziawg-ru-0.260807.36796.apk)
- [luci-i18n-amneziawg-ru-0.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/luci-i18n-amneziawg-ru-0.apk)
- [luci-i18n-amneziawg-ru_v25.12.4_arm_cortex-a15_neon-vfpv4_ipq806x_generic.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/luci-i18n-amneziawg-ru_v25.12.4_arm_cortex-a15_neon-vfpv4_ipq806x_generic.apk)
- [luci-proto-amneziawg-3.0.0-r1.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/luci-proto-amneziawg-3.0.0-r1.apk)
- [luci-proto-amneziawg-3.1.0-r1.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/luci-proto-amneziawg-3.1.0-r1.apk)
- [luci-proto-amneziawg-3.1.1-r1.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/luci-proto-amneziawg-3.1.1-r1.apk)
- [luci-proto-amneziawg-3.1.1-r2.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/luci-proto-amneziawg-3.1.1-r2.apk)
- [luci-proto-amneziawg_v25.12.4_arm_cortex-a15_neon-vfpv4_ipq806x_generic.apk](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/luci-proto-amneziawg_v25.12.4_arm_cortex-a15_neon-vfpv4_ipq806x_generic.apk)
- [packages.adb](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/packages.adb)
- [sha256sums.txt](https://2grey.github.io/awg-openwrt/25.12.4/ipq806x/generic/sha256sums.txt)
