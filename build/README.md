# Xevion OS image build

The image is built with Alpine Linux's official `aports/scripts/mkimage.sh`
and a project-specific profile in `mkimg.xevion.sh`.

## Desktop experience

The ISO now boots into a preconfigured XFCE desktop instead of stopping at a
text login. LightDM starts automatically and signs into a dedicated, unprivileged
`xevion` account created on first boot. The live session includes:

- A dark, translucent-style bottom panel with the Whisker app menu, running
  window/task buttons, system tray, audio control and clock.
- Papirus icons, a custom Xevion wallpaper, and desktop launchers for Terminal,
  Files, Settings, Task Manager and Screenshot.
- Xfce Terminal with a dark color palette. `Super+Enter` opens the terminal;
  `Super+E` opens the file manager.
- Xorg, XFCE, LightDM, elogind and the required desktop services.

The desktop user is a regular user, not root. The live session is ephemeral:
changes made during a normal boot are not automatically persisted across
reboots unless the user configures persistent storage.

## Output

The build produces a bootable x86 and x86_64 hybrid ISOs named similar to:

`xevion-os-<date>-x86.iso` and `xevion-os-<date>-x86_64.iso`

Both images use Alpine's standard live boot infrastructure (kernel, initramfs,
Syslinux/EFI boot support and SquashFS root filesystem) with the Xevion XFCE
session overlay. This is an experimental live image, not an installer or a
finished distribution.

## Reproduce locally

Use an Alpine edge build environment with Docker or a native Alpine Linux host.
The GitHub Actions workflow installs the mkimage prerequisites, creates an
ephemeral local APK-index signing key, checks out Alpine's aports scripts,
installs both project image-profile and apkovl files, and invokes:

```sh
scripts/mkimage.sh --arch x86_64 --profile xevion --hostkeys \
  --repository https://dl-cdn.alpinelinux.org/alpine/edge/main \
  --repository https://dl-cdn.alpinelinux.org/alpine/edge/community \
  --outdir dist --workdir /tmp/xevion-mkimage
```

The workflow builds both 32-bit x86 and 64-bit x86_64 variants. It checks each ISO's El Torito boot catalog and extracts the Syslinux configuration to assert that the default LTS kernel is selected with the interactive `boot:` prompt disabled. It then calculates SHA-256, uploads the ISO files, and attaches the raw `.iso` files plus checksum file to a GitHub Release. GitHub Actions artifacts are ZIP-wrapped by GitHub; use the
Release asset for a direct `.iso` download.

The temporary CI signing key is not a persistent Xevion release-signing key.
The generated modloop is unsigned, and the experimental ISO is not presented
as a signed production release. The image's first-boot XFCE configuration is
included as an Alpine apkovl overlay. A successful image build and boot
catalog inspection do not replace testing on physical hardware or in QEMU.
Alpine's aports build scripts and Alpine packages retain their own licenses.
