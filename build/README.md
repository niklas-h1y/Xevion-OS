# Xevion OS image build

The image is built with Alpine Linux's official `aports/scripts/mkimage.sh`
and a project-specific profile in `mkimg.xevion.sh`.

## Output

The build produces a bootable x86_64 hybrid ISO named similar to:

`xevion-os-<date>-x86_64.iso`

The image uses Alpine's standard live boot infrastructure (kernel, initramfs,
Syslinux/EFI boot support and SquashFS root filesystem) and adds an XFCE/Xorg
desktop package set. This is an experimental live image, not an installer or
a finished distribution. The browser-based desktop in the repository is still
a prototype and is not yet the native XFCE session.

## Reproduce locally

Use an Alpine edge build environment with Docker or a native Alpine Linux host.
The GitHub Actions workflow installs the mkimage prerequisites, checks out
Alpine's aports scripts, installs this profile, and invokes:

```sh
scripts/mkimage.sh --arch x86_64 --profile xevion --outdir dist --workdir /tmp/xevion-mkimage
```

The workflow checks that the ISO exists and is non-empty, asks xorriso to
inspect its El Torito boot catalog, calculates SHA-256, uploads an ISO-only
workflow artifact, and attaches the raw `.iso` plus checksum file to a
GitHub Release. GitHub Actions artifacts are ZIP-wrapped by GitHub; use the
Release asset for a direct `.iso` download.

Alpine's aports build scripts and Alpine packages retain their own licenses.
