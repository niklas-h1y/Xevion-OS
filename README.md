# Xevion OS

**A fresh desktop experience, built on Alpine Linux.**

Xevion OS is an experimental x86_64 Linux distribution project. Its goal is a lightweight, modern desktop with a distinctive identity, plus an educational virtual CPU called **Xevion Core**.

> Current status: early prototype. The browser desktop is a visual/interaction preview, not the Linux desktop itself. The ISO build scripts are a starting point and must be tested on a Linux build host before release.

## Project goals

- Alpine Linux foundation and APK package management.
- x86_64 PCs and virtual machines.
- A modern, custom desktop shell prototype.
- Xevion Core: a small, documented virtual CPU/emulator (not a physical processor).
- Reproducible build tooling and clear install documentation.

## Preview

Open `index.html` in a browser, or serve this directory with any static web server. The preview includes a desktop, launcher, draggable-style app windows, settings, terminal mockup and file manager mockup.

## Xevion Core

The `cpu/` directory contains a tiny educational virtual machine implemented in C. It has its own registers, memory, instruction set and sample program. It runs as a userspace emulator on the host; it is not the machine's physical CPU and is not yet integrated into the Linux kernel.

## Build status

The `build/` directory contains an experimental Alpine-based image build plan. See [BUILDING.md](BUILDING.md) for prerequisites and current limitations. Do not install experimental images on a machine containing important data.

## Roadmap

- [x] Project identity and repository scaffold
- [x] Browser-based desktop concept
- [x] Initial Xevion Core virtual CPU prototype
- [ ] Native desktop shell
- [ ] Alpine image profile and reproducible ISO
- [ ] Hardware testing on real x86_64 systems
- [ ] Installer, updates and signed releases

## License

MIT for original project code. Alpine Linux and bundled third-party components remain under their respective licenses.
