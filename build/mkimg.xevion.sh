# Xevion OS image profile for Alpine's official mkimage tooling.
# This creates a bootable x86_64 hybrid ISO using Alpine's standard live system.
profile_xevion() {
  profile_standard
  title="Xevion OS"
  desc="Xevion OS experimental x86_64 live desktop based on Alpine Linux."
  image_name="xevion-os"
  profile_abbrev="xevion"
  arch="x86_64"

  # CI does not hold a persistent release-signing key. The modloop is
  # unsigned; the temporary local APK index is signed with an ephemeral CI
  # key generated during the build. Do not treat this experimental ISO as
  # signed by the Xevion project.
  modloop_sign=no

  # Keep the standard Alpine live boot/kernel/firmware setup and add an
  # XFCE/Xorg desktop package set. The browser desktop prototype remains separate.
  apks="$apks
    xfce4
    xfce4-terminal
    xorg-server
    xf86-input-libinput
    mesa-dri-gallium
    dbus
    elogind
    polkit-elogind
    lightdm
    lightdm-gtk-greeter
  "
}
