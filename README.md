# Armbian build framework: T95 H616 TV box (WIP)

![T95 H616 TV box and remote](t95.jpg)

This branch adds Armbian support for the T95 TV box with the Allwinner H616 SoC.
It is a work in progress. The upstream pull requests are not open yet.

Supported:

- SD card and eMMC boot
- WiFi (XR819) and 100 Mbit/s Ethernet (AC300)
- USB
- Front panel clock (FD6551)
- IR remote
- Factory MAC addresses from the eMMC secure storage

Suspend is disabled, because nothing can wake the box again.
HDMI and audio are not tested.

## Build

```sh
./compile.sh t95-h616
```

The image is in `output/images/`.

## Local changes

`userpatches/` is not for upstream. It patches `armbian-install` so that the
eMMC install keeps the factory MAC addresses. Remove it when the
[armbian/configng](https://github.com/armbian/configng) fix is released.

The original README of the Armbian build framework is [README.orig.md](README.orig.md).
