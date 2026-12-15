---
layout: default
title: "OpenWrt 24.10.1 bmips/bcm63268"
---

# AmneziaWG feed

Index of [(root)](https://2grey.github.io/awg-openwrt/) / [24.10.1](https://2grey.github.io/awg-openwrt/24.10.1/) / [bmips](https://2grey.github.io/awg-openwrt/24.10.1/bmips/)

- OpenWrt version: `24.10.1`
- Target: `bmips`
- Subtarget: `bcm63268`
- Package architecture: `mips_mips32`
- Package format: `ipk`

## Upstream OpenWrt target

[https://downloads.openwrt.org/releases/24.10.1/targets/bmips/bcm63268/](https://downloads.openwrt.org/releases/24.10.1/targets/bmips/bcm63268/)


## Configure Feed

```sh
wget -O /tmp/awg-openwrt-feed.pub "https://2grey.github.io/awg-openwrt/keys/awg-openwrt-feed.pub"
opkg-key add /tmp/awg-openwrt-feed.pub
rm -f /tmp/awg-openwrt-feed.pub
echo "src/gz awg https://2grey.github.io/awg-openwrt/24.10.1/bmips/bcm63268" >> /etc/opkg/customfeeds.conf
```

## Install Packages

```sh
opkg update
opkg install amneziawg-tools kmod-amneziawg luci-proto-amneziawg
```


<script src="https://2grey.github.io/awg-openwrt/assets/copy-code.js?v=2"></script>

## Feed files

- [Packages](https://2grey.github.io/awg-openwrt/24.10.1/bmips/bcm63268/Packages)
- [Packages.gz](https://2grey.github.io/awg-openwrt/24.10.1/bmips/bcm63268/Packages.gz)
- [Packages.manifest](https://2grey.github.io/awg-openwrt/24.10.1/bmips/bcm63268/Packages.manifest)
- [Packages.sig](https://2grey.github.io/awg-openwrt/24.10.1/bmips/bcm63268/Packages.sig)
- [amneziawg-tools_v24.10.1_mips_mips32_bmips_bcm63268.ipk](https://2grey.github.io/awg-openwrt/24.10.1/bmips/bcm63268/amneziawg-tools_v24.10.1_mips_mips32_bmips_bcm63268.ipk)
- [feed.json](https://2grey.github.io/awg-openwrt/24.10.1/bmips/bcm63268/feed.json)
- [index.json](https://2grey.github.io/awg-openwrt/24.10.1/bmips/bcm63268/index.json)
- [kmod-amneziawg_v24.10.1_mips_mips32_bmips_bcm63268.ipk](https://2grey.github.io/awg-openwrt/24.10.1/bmips/bcm63268/kmod-amneziawg_v24.10.1_mips_mips32_bmips_bcm63268.ipk)
- [luci-i18n-amneziawg-ru_v24.10.1_mips_mips32_bmips_bcm63268.ipk](https://2grey.github.io/awg-openwrt/24.10.1/bmips/bcm63268/luci-i18n-amneziawg-ru_v24.10.1_mips_mips32_bmips_bcm63268.ipk)
- [luci-proto-amneziawg_v24.10.1_mips_mips32_bmips_bcm63268.ipk](https://2grey.github.io/awg-openwrt/24.10.1/bmips/bcm63268/luci-proto-amneziawg_v24.10.1_mips_mips32_bmips_bcm63268.ipk)
- [sha256sums.txt](https://2grey.github.io/awg-openwrt/24.10.1/bmips/bcm63268/sha256sums.txt)
