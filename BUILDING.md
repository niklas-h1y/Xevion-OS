# Building Xevion OS (experimental)

Xevion OS is currently a project scaffold, not a finished installable distribution.

## Browser preview

Open `index.html` directly, or run:

```sh
python3 -m http.server 8000
```

Then visit `http://localhost:8000`.

## Xevion Core emulator

On a Linux or other POSIX development host with a C compiler:

```sh
make -C cpu
./cpu/xevion-core cpu/programs/hello.xvm
```

## Alpine image direction

The intended base is Alpine Linux x86_64. The image build work lives in `build/`. A real release requires selecting and validating a bootloader, kernel, init system, desktop stack, firmware policy, package set and installer. Those choices are deliberately documented rather than pretending that a prototype script already produces a production-ready OS.

For safe experimentation, use a disposable virtual machine (QEMU/KVM or another hypervisor), take snapshots, and test the ISO before considering physical installation.

## Current limitations

- The desktop in `index.html` is a browser mockup, not a native Wayland/X11 shell.
- Xevion Core is an educational virtual CPU emulator, not a physical CPU design or Linux CPU architecture port.
- The Alpine image recipe is a development starting point and has not been validated as a release pipeline.
- No installer, secure update system, signing infrastructure or hardware compatibility matrix exists yet.
