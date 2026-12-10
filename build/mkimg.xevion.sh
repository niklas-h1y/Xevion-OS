# Xevion OS image profile for Alpine's official mkimage tooling.
# This creates a bootable x86_64 hybrid ISO with an auto-starting XFCE desktop.
profile_xevion() {
  profile_standard
  title="Xevion OS"
  desc="Xevion OS experimental x86_64 live desktop based on Alpine Linux."
  image_name="xevion-os"
  profile_abbrev="xevion"
  # The same profile can target both 32-bit x86 and 64-bit x86_64.
  arch="x86 x86_64"

  # CI does not hold a persistent release-signing key. The modloop is
  # unsigned; the temporary local APK index is signed with an ephemeral CI
  # key generated during the build. Do not treat this experimental ISO as
  # signed by the Xevion project.
  modloop_sign=no

  # Do not stop at an interactive Syslinux "boot:" prompt. The generated
  # config should boot the default LTS kernel automatically.
  syslinux_prompt=0
  syslinux_timeout=30

  # Generate an Alpine apkovl that enables LightDM, creates a regular desktop
  # user on boot, and seeds XFCE with the Xevion panel, icons and terminal.
  apkovl="genapkovl-xevion.sh"
  hostname="xevion"

  apks="$apks
    xfce4
    xfce4-terminal
    xfce4-taskmanager
    xfce4-screenshooter
    xfce4-whiskermenu-plugin
    xfce4-pulseaudio-plugin
    xfce4-power-manager
    xfce4-notifyd
    thunar
    thunar-volman
    gvfs
    papirus-icon-theme
    adwaita-icon-theme
    xorg-server
    xf86-input-libinput
    mesa-dri-gallium
    dbus
    dbus-openrc
    dbus-x11
    elogind
    elogind-openrc
    polkit-elogind
    lightdm
    lightdm-openrc
    lightdm-gtk-greeter
  "
}
