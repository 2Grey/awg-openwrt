---
layout: default
title: "OpenWrt 24.10.6 x86/legacy"
---

# AmneziaWG feed

Index of [(root)](https://2grey.github.io/awg-openwrt/) / [24.10.6](https://2grey.github.io/awg-openwrt/24.10.6/) / [x86](https://2grey.github.io/awg-openwrt/24.10.6/x86/)

- OpenWrt version: `24.10.6`
- Target: `x86`
- Subtarget: `legacy`
- Package architecture: `i386_pentium-mmx`
- Package format: `ipk`

## Upstream OpenWrt target

[https://downloads.openwrt.org/releases/24.10.6/targets/x86/legacy/](https://downloads.openwrt.org/releases/24.10.6/targets/x86/legacy/)


## Configure Feed

```sh
wget -O /tmp/awg-openwrt-feed.pub "https://2grey.github.io/awg-openwrt/keys/awg-openwrt-feed.pub"
opkg-key add /tmp/awg-openwrt-feed.pub
rm -f /tmp/awg-openwrt-feed.pub
echo "src/gz awg https://2grey.github.io/awg-openwrt/24.10.6/x86/legacy" >> /etc/opkg/customfeeds.conf
```

## Install Packages

```sh
opkg update
opkg install amneziawg-tools kmod-amneziawg luci-proto-amneziawg
```


<script src="https://2grey.github.io/awg-openwrt/assets/copy-code.js?v=2"></script>

## Feed files

- [Packages](https://2grey.github.io/awg-openwrt/24.10.6/x86/legacy/Packages)
- [Packages.gz](https://2grey.github.io/awg-openwrt/24.10.6/x86/legacy/Packages.gz)
- [Packages.manifest](https://2grey.github.io/awg-openwrt/24.10.6/x86/legacy/Packages.manifest)
- [Packages.sig](https://2grey.github.io/awg-openwrt/24.10.6/x86/legacy/Packages.sig)
- [amneziawg-tools_v24.10.6_i386_pentium-mmx_x86_legacy.ipk](https://2grey.github.io/awg-openwrt/24.10.6/x86/legacy/amneziawg-tools_v24.10.6_i386_pentium-mmx_x86_legacy.ipk)
- [feed.json](https://2grey.github.io/awg-openwrt/24.10.6/x86/legacy/feed.json)
- [index.json](https://2grey.github.io/awg-openwrt/24.10.6/x86/legacy/index.json)
- [kmod-amneziawg_v24.10.6_i386_pentium-mmx_x86_legacy.ipk](https://2grey.github.io/awg-openwrt/24.10.6/x86/legacy/kmod-amneziawg_v24.10.6_i386_pentium-mmx_x86_legacy.ipk)
- [luci-i18n-amneziawg-ru_v24.10.6_i386_pentium-mmx_x86_legacy.ipk](https://2grey.github.io/awg-openwrt/24.10.6/x86/legacy/luci-i18n-amneziawg-ru_v24.10.6_i386_pentium-mmx_x86_legacy.ipk)
- [luci-proto-amneziawg_v24.10.6_i386_pentium-mmx_x86_legacy.ipk](https://2grey.github.io/awg-openwrt/24.10.6/x86/legacy/luci-proto-amneziawg_v24.10.6_i386_pentium-mmx_x86_legacy.ipk)
- [sha256sums.txt](https://2grey.github.io/awg-openwrt/24.10.6/x86/legacy/sha256sums.txt)
