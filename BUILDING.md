# Building Xevion OS

Xevion OS is an experimental x86_64 Linux distribution based on Alpine Linux.

## Bootable ISO

The supported automated build is the GitHub Actions workflow on `main`.
Every push to `main` builds an Alpine-based hybrid ISO using Alpine's official
`aports/scripts/mkimage.sh` and the project profile in `build/mkimg.xevion.sh`.

After a successful run:

- Download the raw `.iso` from the GitHub Release created for that commit.
- Verify it with the accompanying `SHA256SUMS` file.
- The Actions artifact is also available, but GitHub wraps Actions artifacts
  in a ZIP. That artifact contains only the ISO and checksum, not the source
  repository. Use the Release asset to download the ISO directly.

The image targets x86_64 BIOS/UEFI PCs and virtual machines. It is an
experimental Alpine live image with an XFCE/Xorg package set, not a finished
installer, and hardware compatibility has not yet been certified. Test it in
a disposable QEMU/KVM virtual machine before considering physical hardware.
The build uses a temporary CI key for its local APK index; the ISO is not
signed with a persistent Xevion release key.

## Browser preview

Open `index.html` directly, or run:

```sh
python3 -m http.server 8000
```

Then visit `http://localhost:8000`. This is a browser mockup, not the native
Linux desktop session.

## Xevion Core emulator

On a Linux or other POSIX development host with a C compiler:

```sh
make -C cpu
./cpu/xevion-core cpu/programs/hello.xvm
```

Xevion Core is an educational virtual CPU emulator, not a physical CPU design
or Linux kernel architecture port.

## Current limitations

- The browser desktop is a visual/interaction preview, not a native shell.
- The ISO is an experimental Alpine live image with desktop packages; an
  integrated Xevion-branded native shell and first-boot experience remain
  future work.
- No installer, secure update system, signing infrastructure or hardware
  compatibility matrix exists yet.
