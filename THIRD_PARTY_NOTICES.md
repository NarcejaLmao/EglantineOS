# Third-party software

EglantineOS's own scripts and configuration are GPL-3.0-or-later (see `LICENSE`).
Everything it downloads or ships keeps its own license.

| Component | License | Source |
|---|---|---|
| Eglantine 1.3.0 | GPL-3.0-or-later (includes yuzu/Sudachi code) | https://github.com/Eglantine-Community/Eglantine/tree/v1.3.0 |
| Buildroot | GPL-2.0-or-later | https://buildroot.org |
| Linux | GPL-2.0-only with syscall exception | https://kernel.org |
| GRUB | GPL-3.0-or-later | https://gnu.org/software/grub |
| systemd | LGPL-2.1-or-later, parts GPL-2.0 | https://systemd.io |
| glibc | LGPL-2.1-or-later | https://gnu.org/software/libc |
| Mesa | MIT and others | https://mesa3d.org |
| Weston, PipeWire, WirePlumber | MIT | https://freedesktop.org |
| NetworkManager | GPL-2.0-or-later / LGPL-2.1-or-later | https://networkmanager.dev |
| Qt 6 (inside the AppImage) | LGPL-3.0 / GPL | https://code.qt.io |

This table covers the main parts only. `./build.sh legal-info` writes the full
list, license texts and sources to `output/legal-info/`. It does not cover the
libraries bundled inside the AppImage.

**Firmware is not FOSS.** AMD, Realtek, Qualcomm and Cirrus firmware from
linux-firmware is redistributable under vendor terms.

No console keys, system firmware or games are included.
Steam Deck and SteamOS are Valve trademarks; Nintendo Switch is a Nintendo
trademark. This project is not endorsed by either company.
