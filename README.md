# EglantineOS (Steam Deck)

Boots straight into Eglantine 1.3.0. **Not yet built or boot-tested.**

## Build
Run `./build.sh` on x86_64 Linux (about 40 GB free; the first build takes hours).
It fetches and checksums the AppImage. Downloads and compiler output are kept in
`.cache/`, so later builds are much faster.

## GitHub Actions
Push to `main` or run the workflow by hand to get the image as an artifact.
Push a `v*` tag to create a draft release with the image and license sources.
The cache is saved even when a build fails, so a re-run picks up from it.

## Install (microSD, 16 GB or more)
    sudo dd if=output/images/eglantineos.img of=/dev/sdX bs=4M conv=fsync status=progress
Check `/dev/sdX` carefully. On the Deck: power off, hold Volume Down + Power,
choose the card. SteamOS stays untouched.

## Your files
The first boot creates an exFAT partition `EGLDATA` from the free space.
The emulator's home folder is `home/` on it. Copy your own keys, firmware and
game dumps there and import them from the app. For Wi-Fi, add `wifi.txt`
(line 1 network name, line 2 password).

## Check on real hardware
- Screen rotation: see `/etc/xdg/weston/weston.ini`.
- Speakers and headphones: the riskiest part. Mainline support may need
  SteamOS's ALSA UCM profiles (and SOF firmware on OLED). USB audio is the fallback.
- No on-screen keyboard. Secure Boot must allow unsigned loaders.
- Logs: `home/weston.log`.

## License
GPL-3.0-or-later. See `LICENSE` and `THIRD_PARTY_NOTICES.md`.
