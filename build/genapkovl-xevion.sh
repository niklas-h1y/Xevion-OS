#!/bin/sh
# Build the first-boot overlay for the Xevion live desktop.
set -eu

HOSTNAME="${1:-xevion}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp"/etc/runlevels/default "$tmp"/etc/runlevels/boot \
  "$tmp"/etc/init.d "$tmp"/etc/lightdm "$tmp"/etc/skel/Desktop \
  "$tmp"/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml \
  "$tmp"/etc/skel/.config/xfce4/terminal \
  "$tmp"/usr/share/backgrounds "$tmp"/etc/gtk-3.0

rc_add() {
  mkdir -p "$tmp/etc/runlevels/$2"
  ln -sf "/etc/init.d/$1" "$tmp/etc/runlevels/$2/$1"
}

# Add the normal live-system services explicitly. We intentionally omit
# Alpine's firstboot service so a desktop boot never drops into setup prompts.
printf '%s\n' "$HOSTNAME" > "$tmp/etc/hostname"
rc_add devfs sysinit
rc_add dmesg sysinit
rc_add mdev sysinit
rc_add hwdrivers sysinit
rc_add modloop sysinit
rc_add modules boot
rc_add sysctl boot
rc_add hostname boot
rc_add bootmisc boot
rc_add syslog boot
rc_add mount-ro shutdown
rc_add killprocs shutdown
rc_add savecache shutdown

# Create a normal, unprivileged desktop account before LightDM starts.
cat > "$tmp/etc/init.d/xevion-user" <<'SERVICE'
#!/sbin/openrc-run
description="Prepare the Xevion desktop account"

depend() {
  need localmount
  before lightdm
}

start() {
  ebegin "Preparing Xevion desktop user"
  if ! id xevion >/dev/null 2>&1; then
    adduser -D -h /home/xevion -s /bin/ash xevion
  fi
  for group in audio video input plugdev netdev wheel; do
    addgroup xevion "$group" >/dev/null 2>&1 || true
  done
  mkdir -p /home/xevion/Desktop
  cp -Rn /etc/skel/. /home/xevion/ 2>/dev/null || true
  chown -R xevion:xevion /home/xevion
  eend 0
}
SERVICE
chmod 0755 "$tmp/etc/init.d/xevion-user"

rc_add xevion-user default
rc_add dbus default
rc_add elogind default
rc_add lightdm default

cat > "$tmp/etc/lightdm/lightdm.conf" <<'LIGHTDM'
[LightDM]
minimum-display-number=0

[Seat:*]
greeter-session=lightdm-gtk-greeter
user-session=xfce
autologin-user=xevion
autologin-user-timeout=0
allow-guest=false
LIGHTDM

cat > "$tmp/etc/lightdm/lightdm-gtk-greeter.conf" <<'GREETER'
[greeter]
theme-name=Adwaita
icon-theme-name=Papirus
background=/usr/share/backgrounds/xevion.svg
indicators=~host;~spacer;~clock;~session;~power
GREETER

cat > "$tmp/usr/share/backgrounds/xevion.svg" <<'WALLPAPER'
<svg xmlns="http://www.w3.org/2000/svg" width="1920" height="1080" viewBox="0 0 1920 1080">
  <defs>
    <linearGradient id="bg" x2="1" y2="1"><stop stop-color="#081426"/><stop offset=".55" stop-color="#102b48"/><stop offset="1" stop-color="#211b43"/></linearGradient>
    <radialGradient id="glow"><stop stop-color="#21c7c8" stop-opacity=".42"/><stop offset="1" stop-color="#21c7c8" stop-opacity="0"/></radialGradient>
    <linearGradient id="ribbon" x2="1"><stop stop-color="#18c6c8" stop-opacity=".05"/><stop offset=".5" stop-color="#67e8f9" stop-opacity=".48"/><stop offset="1" stop-color="#8b5cf6" stop-opacity=".12"/></linearGradient>
  </defs>
  <rect width="1920" height="1080" fill="url(#bg)"/>
  <circle cx="1420" cy="320" r="620" fill="url(#glow)"/>
  <path d="M-100 850 C360 460 670 1110 1130 700 S1660 220 2020 430" fill="none" stroke="url(#ribbon)" stroke-width="190"/>
  <path d="M-100 930 C360 540 670 1190 1130 780 S1660 300 2020 510" fill="none" stroke="#67e8f9" stroke-opacity=".16" stroke-width="2"/>
  <circle cx="1450" cy="300" r="170" fill="none" stroke="#a5f3fc" stroke-opacity=".12" stroke-width="1"/>
  <circle cx="1450" cy="300" r="230" fill="none" stroke="#a5f3fc" stroke-opacity=".08" stroke-width="1"/>
  <text x="112" y="790" fill="#f1f5f9" font-family="sans-serif" font-size="68" font-weight="600" letter-spacing="8">XEVION</text>
  <text x="118" y="842" fill="#a5c4d8" font-family="sans-serif" font-size="20" letter-spacing="7">A CLEARER WAY TO COMPUTE</text>
</svg>
WALLPAPER

cat > "$tmp/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-panel.xml" <<'PANEL'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-panel" version="1.0">
  <property name="panels" type="array">
    <value type="int" value="1"/>
  </property>
  <property name="panel-1" type="empty">
    <property name="position" type="string" value="p=8;x=960;y=1040"/>
    <property name="length" type="uint" value="92"/>
    <property name="length-adjust" type="bool" value="true"/>
    <property name="position-locked" type="bool" value="true"/>
    <property name="size" type="uint" value="48"/>
    <property name="icon-size" type="uint" value="24"/>
    <property name="background-style" type="uint" value="1"/>
    <property name="background-color" type="array">
      <value type="double" value="0.035"/>
      <value type="double" value="0.075"/>
      <value type="double" value="0.14"/>
      <value type="double" value="0.94"/>
    </property>
    <property name="plugin-ids" type="array">
      <value type="int" value="1"/>
      <value type="int" value="2"/>
      <value type="int" value="3"/>
      <value type="int" value="4"/>
      <value type="int" value="5"/>
      <value type="int" value="6"/>
    </property>
  </property>
  <property name="plugins" type="empty">
    <property name="plugin-1" type="string" value="whiskermenu"/>
    <property name="plugin-2" type="string" value="tasklist"/>
    <property name="plugin-3" type="string" value="separator">
      <property name="style" type="uint" value="0"/>
      <property name="expand" type="bool" value="true"/>
    </property>
    <property name="plugin-4" type="string" value="systray"/>
    <property name="plugin-5" type="string" value="pulseaudio"/>
    <property name="plugin-6" type="string" value="clock"/>
  </property>
</channel>
PANEL

cat > "$tmp/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml" <<'DESKTOP'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-desktop" version="1.0">
  <property name="backdrop" type="empty">
    <property name="screen0" type="empty">
      <property name="monitor0" type="empty">
        <property name="image-path" type="string" value="/usr/share/backgrounds/xevion.svg"/>
        <property name="image-style" type="int" value="5"/>
        <property name="last-image" type="string" value="/usr/share/backgrounds/xevion.svg"/>
      </property>
    </property>
  </property>
  <property name="desktop-icons" type="empty">
    <property name="style" type="int" value="2"/>
    <property name="icon-size" type="int" value="48"/>
  </property>
</channel>
DESKTOP

cat > "$tmp/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xsettings.xml" <<'XSETTINGS'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xsettings" version="1.0">
  <property name="Net" type="empty">
    <property name="ThemeName" type="string" value="Adwaita-dark"/>
    <property name="IconThemeName" type="string" value="Papirus-Dark"/>
  </property>
  <property name="Gtk" type="empty">
    <property name="FontName" type="string" value="Noto Sans 10"/>
    <property name="CursorThemeName" type="string" value="Adwaita"/>
  </property>
</channel>
XSETTINGS

cat > "$tmp/etc/skel/.config/xfce4/terminal/terminalrc" <<'TERMINAL'
[Configuration]
FontName=Monospace 11
MiscMenubarDefault=FALSE
MiscToolbarDefault=FALSE
MiscBordersDefault=TRUE
ColorForeground=#dce8f5
ColorBackground=#0b1424
ColorCursor=#67e8f9
ColorSelection=#254563
ColorSelectionUseDefault=FALSE
ColorPalette=#172335;#fb7185;#5eead4;#fbbf24;#60a5fa;#c084fc;#67e8f9;#dce8f5;#52657c;#fda4af;#99f6e4;#fde68a;#93c5fd;#d8b4fe;#a5f3fc;#ffffff
TERMINAL

cat > "$tmp/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-keyboard-shortcuts.xml" <<'SHORTCUTS'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-keyboard-shortcuts" version="1.0">
  <property name="commands" type="empty">
    <property name="&lt;Super&gt;Return" type="string" value="xfce4-terminal"/>
    <property name="&lt;Super&gt;e" type="string" value="thunar"/>
    <property name="&lt;Super&gt;d" type="string" value="xfdesktop --toggle-desktop"/>
  </property>
</channel>
SHORTCUTS

make_desktop() {
  name="$1" file="$2" exec_cmd="$3" icon="$4"
  cat > "$tmp/etc/skel/Desktop/$file" <<EOF
[Desktop Entry]
Type=Application
Name=$name
Exec=$exec_cmd
Icon=$icon
Terminal=false
Categories=System;
EOF
  chmod 0755 "$tmp/etc/skel/Desktop/$file"
}

make_desktop "Terminal" "Terminal.desktop" "xfce4-terminal" "utilities-terminal"
make_desktop "Files" "Files.desktop" "thunar" "system-file-manager"
make_desktop "Settings" "Settings.desktop" "xfce4-settings-manager" "preferences-system"
make_desktop "Task Manager" "Task-Manager.desktop" "xfce4-taskmanager" "utilities-system-monitor"
make_desktop "Screenshot" "Screenshot.desktop" "xfce4-screenshooter" "applets-screenshooter"

# Keep the visual language consistent for GTK applications and the panel.
cat > "$tmp/etc/gtk-3.0/gtk.css" <<'GTK'
@define-color xevion_accent #22c7c9;
@define-color xevion_surface #0b1424;
@define-color xevion_text #e2e8f0;
window, dialog { background-color: #111d30; color: @xevion_text; }
headerbar { background-image: linear-gradient(to right, #10243b, #172b49); }
button:checked, button.suggested-action { background-color: @xevion_accent; color: #071521; }
GTK

# The default live services are populated by initramfs because of the marker.
# These additions provide networking, the desktop account and graphical login.
rc_add networking default

tar -czf "$HOSTNAME.apkovl.tar.gz" -C "$tmp" etc usr
