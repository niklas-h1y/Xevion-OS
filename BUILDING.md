# Building Xevion OS

Xevion OS is an experimental x86_64 Linux distribution based on Alpine Linux.

## Bootable desktop ISO

The supported automated build is the GitHub Actions workflow on `main`. It produces both 32-bit x86 and 64-bit x86_64 variants.
Every push to `main` builds an Alpine-based hybrid ISO using Alpine's official
`aports/scripts/mkimage.sh`, the project profile in
`build/mkimg.xevion.sh`, and the first-boot desktop overlay in
`build/genapkovl-xevion.sh`.

The ISO is configured to start LightDM and log into a dedicated unprivileged
`xevion` account, opening an XFCE desktop with a custom Xevion wallpaper,
Papirus icons, a bottom taskbar, application menu, system tray, audio control,
clock, desktop launchers and Xfce Terminal. Use `Super+Enter` for Terminal
and `Super+E` for Files.

After a successful run:

- Download the raw `.iso` from the GitHub Release created for that commit.
- Verify it with the accompanying `SHA256SUMS` file.
- The Actions artifact is also available, but GitHub wraps Actions artifacts
  in a ZIP. That artifact contains only the ISO and checksum, not the source
  repository. Use the Release asset to download the ISO directly.

The 32-bit x86 image targets legacy BIOS and 32-bit UEFI systems; the x86_64 image targets standard 64-bit BIOS/UEFI PCs and virtual machines. It is an
experimental Alpine live image, not an installer. The live desktop is
ephemeral unless persistent storage is configured. The build checks the
hybrid boot catalog, but the desktop still needs an end-to-end QEMU/KVM or
physical boot test. The build uses a temporary CI key for its local APK index;
the ISO is not signed with a persistent Xevion release key.

## Browser preview

Open `index.html` directly, or run:

```sh
python3 -m http.server 8000
```

Then visit `http://localhost:8000`. This remains a separate browser mockup,
not the native Linux desktop session.

## Xevion Core emulator

On a Linux or other POSIX development host with a C compiler:

```sh
make -C cpu
./cpu/xevion-core cpu/programs/hello.xvm
```

Xevion Core is an educational virtual CPU emulator, not a physical CPU design
or Linux kernel architecture port.

## Current limitations

- The native desktop uses XFCE components, customized for Xevion; it is not
  yet a bespoke desktop environment or window manager.
- No installer, secure update system, persistent release-signing
  infrastructure or hardware compatibility matrix exists yet.
