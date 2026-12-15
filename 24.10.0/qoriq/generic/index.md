---
layout: default
title: "OpenWrt 24.10.0 qoriq/generic"
---

# AmneziaWG feed

Index of [(root)](https://2grey.github.io/awg-openwrt/) / [24.10.0](https://2grey.github.io/awg-openwrt/24.10.0/) / [qoriq](https://2grey.github.io/awg-openwrt/24.10.0/qoriq/)

- OpenWrt version: `24.10.0`
- Target: `qoriq`
- Subtarget: `generic`
- Package architecture: `powerpc64_e5500`
- Package format: `ipk`

## Upstream OpenWrt target

[https://downloads.openwrt.org/releases/24.10.0/targets/qoriq/generic/](https://downloads.openwrt.org/releases/24.10.0/targets/qoriq/generic/)


## Configure Feed

```sh
wget -O /tmp/awg-openwrt-feed.pub "https://2grey.github.io/awg-openwrt/keys/awg-openwrt-feed.pub"
opkg-key add /tmp/awg-openwrt-feed.pub
rm -f /tmp/awg-openwrt-feed.pub
echo "src/gz awg https://2grey.github.io/awg-openwrt/24.10.0/qoriq/generic" >> /etc/opkg/customfeeds.conf
```

## Install Packages

```sh
opkg update
opkg install amneziawg-tools kmod-amneziawg luci-proto-amneziawg
```


<script src="https://2grey.github.io/awg-openwrt/assets/copy-code.js?v=2"></script>

## Feed files

- [Packages](https://2grey.github.io/awg-openwrt/24.10.0/qoriq/generic/Packages)
- [Packages.gz](https://2grey.github.io/awg-openwrt/24.10.0/qoriq/generic/Packages.gz)
- [Packages.manifest](https://2grey.github.io/awg-openwrt/24.10.0/qoriq/generic/Packages.manifest)
- [Packages.sig](https://2grey.github.io/awg-openwrt/24.10.0/qoriq/generic/Packages.sig)
- [amneziawg-tools_v24.10.0_powerpc64_e5500_qoriq_generic.ipk](https://2grey.github.io/awg-openwrt/24.10.0/qoriq/generic/amneziawg-tools_v24.10.0_powerpc64_e5500_qoriq_generic.ipk)
- [feed.json](https://2grey.github.io/awg-openwrt/24.10.0/qoriq/generic/feed.json)
- [index.json](https://2grey.github.io/awg-openwrt/24.10.0/qoriq/generic/index.json)
- [kmod-amneziawg_v24.10.0_powerpc64_e5500_qoriq_generic.ipk](https://2grey.github.io/awg-openwrt/24.10.0/qoriq/generic/kmod-amneziawg_v24.10.0_powerpc64_e5500_qoriq_generic.ipk)
- [luci-i18n-amneziawg-ru_v24.10.0_powerpc64_e5500_qoriq_generic.ipk](https://2grey.github.io/awg-openwrt/24.10.0/qoriq/generic/luci-i18n-amneziawg-ru_v24.10.0_powerpc64_e5500_qoriq_generic.ipk)
- [luci-proto-amneziawg_v24.10.0_powerpc64_e5500_qoriq_generic.ipk](https://2grey.github.io/awg-openwrt/24.10.0/qoriq/generic/luci-proto-amneziawg_v24.10.0_powerpc64_e5500_qoriq_generic.ipk)
- [sha256sums.txt](https://2grey.github.io/awg-openwrt/24.10.0/qoriq/generic/sha256sums.txt)
