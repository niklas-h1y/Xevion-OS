# Alpine image work area

Target: Alpine Linux, x86_64, APK package manager.

This directory records the planned image composition. It is not yet a tested ISO builder. Before producing a release image, choose and pin a supported Alpine release, bootloader and desktop stack; then build and test in a clean Linux VM. Avoid claiming hardware support until tested.

Initial package candidates to evaluate:
- linux-lts
- alpine-base
- seatd
- greetd
- wayland
- cage or a selected compositor
- mesa and required firmware packages
- xterm or foot

The final package list depends on the selected native shell and graphics stack. Xevion's browser preview is not a native desktop shell.
