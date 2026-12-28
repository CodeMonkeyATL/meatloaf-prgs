# Meatloaf WiFi setup programs

Programs that show and change the Meatloaf's WiFi settings from the computer itself: the current network and IP address, a scan of nearby networks, and joining one.

## Which program

Load `wifi` on any of the machines below: it works out the machine and loads the right program.

| Machine | Program |
|---|---|
| C64, C64DTV (and a MEGA65 in C64 mode) | `wifi-c64` |
| VIC-20, unexpanded or expanded | `wifi-vic20` |
| C16, Plus/4 | `wifi-c16` |
| C128 | `wifi-c128` |
| MEGA65 in native mode | `wifi-mega65-loader`, which loads `wifi-mega65` |
| Commander X16 | `wifi-x16` (load it directly) |

The built programs are in `prg_files/` (and `prg_files.zip`); the sources in `src/`.

## Firmware

The programs use the Meatloaf's `WIFI` command on device 30, added in the firmware of 2026-12-23 (`20261223.05`). On older firmware they say so and stop before changing anything; update the Meatloaf at https://flash.meatloaf.cc.

## Building

`build_config.bat` builds every program with petcat (from VICE). `wifi-c64` is packed together with its title screen (`src/meatloaf-c64-screen-sys49152.prg`) by exomizer, so that one also needs exomizer.
