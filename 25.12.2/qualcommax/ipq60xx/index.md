---
layout: default
title: "OpenWrt 25.12.2 qualcommax/ipq60xx"
---

# AmneziaWG feed

Index of [(root)](https://2grey.github.io/awg-openwrt/) / [25.12.2](https://2grey.github.io/awg-openwrt/25.12.2/) / [qualcommax](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/)

- OpenWrt version: `25.12.2`
- Target: `qualcommax`
- Subtarget: `ipq60xx`
- Package architecture: `aarch64_cortex-a53`
- Package format: `apk`

## Upstream OpenWrt target

[https://downloads.openwrt.org/releases/25.12.2/targets/qualcommax/ipq60xx/](https://downloads.openwrt.org/releases/25.12.2/targets/qualcommax/ipq60xx/)


## Configure Feed

```sh
mkdir -p /etc/apk/keys
wget -O /etc/apk/keys/awg-openwrt-feed.pem "https://2grey.github.io/awg-openwrt/keys/awg-openwrt-feed.pem"
echo "https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/packages.adb" >> /etc/apk/repositories.d/customfeeds.list
```

## Install Packages

```sh
apk update
apk add amneziawg-tools kmod-amneziawg luci-proto-amneziawg
```


<script src="https://2grey.github.io/awg-openwrt/assets/copy-code.js?v=2"></script>

## Feed files

- [amneziawg-tools-3.0.20260805-r1.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/amneziawg-tools-3.0.20260805-r1.apk)
- [amneziawg-tools-3.1.20260812-r1.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/amneziawg-tools-3.1.20260812-r1.apk)
- [amneziawg-tools_v25.12.2_aarch64_cortex-a53_qualcommax_ipq60xx.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/amneziawg-tools_v25.12.2_aarch64_cortex-a53_qualcommax_ipq60xx.apk)
- [feed.json](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/feed.json)
- [index.json](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/index.json)
- [kmod-amneziawg-6.12.74.3.0.20260731-r1.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/kmod-amneziawg-6.12.74.3.0.20260731-r1.apk)
- [kmod-amneziawg-6.12.74.3.1.20260812-r1.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/kmod-amneziawg-6.12.74.3.1.20260812-r1.apk)
- [kmod-amneziawg-6.12.74.3.1.20260828-r1.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/kmod-amneziawg-6.12.74.3.1.20260828-r1.apk)
- [kmod-amneziawg-6.12.74.3.1.20260906-r1.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/kmod-amneziawg-6.12.74.3.1.20260906-r1.apk)
- [kmod-amneziawg-6.12.74.3.1.20261113.02-r2.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/kmod-amneziawg-6.12.74.3.1.20261113.02-r2.apk)
- [kmod-amneziawg_v25.12.2_aarch64_cortex-a53_qualcommax_ipq60xx.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/kmod-amneziawg_v25.12.2_aarch64_cortex-a53_qualcommax_ipq60xx.apk)
- [luci-i18n-amneziawg-ru-0.260808.29765.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/luci-i18n-amneziawg-ru-0.260808.29765.apk)
- [luci-i18n-amneziawg-ru-0.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/luci-i18n-amneziawg-ru-0.apk)
- [luci-i18n-amneziawg-ru_v25.12.2_aarch64_cortex-a53_qualcommax_ipq60xx.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/luci-i18n-amneziawg-ru_v25.12.2_aarch64_cortex-a53_qualcommax_ipq60xx.apk)
- [luci-proto-amneziawg-3.0.0-r1.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/luci-proto-amneziawg-3.0.0-r1.apk)
- [luci-proto-amneziawg-3.1.0-r1.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/luci-proto-amneziawg-3.1.0-r1.apk)
- [luci-proto-amneziawg-3.1.1-r1.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/luci-proto-amneziawg-3.1.1-r1.apk)
- [luci-proto-amneziawg-3.1.1-r2.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/luci-proto-amneziawg-3.1.1-r2.apk)
- [luci-proto-amneziawg_v25.12.2_aarch64_cortex-a53_qualcommax_ipq60xx.apk](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/luci-proto-amneziawg_v25.12.2_aarch64_cortex-a53_qualcommax_ipq60xx.apk)
- [packages.adb](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/packages.adb)
- [sha256sums.txt](https://2grey.github.io/awg-openwrt/25.12.2/qualcommax/ipq60xx/sha256sums.txt)
