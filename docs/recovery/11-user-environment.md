# 10 - User Environment

## Purpose

This document records the desktop environment, user session, default applications, user services, and major runtime components.

Configuration files themselves are intentionally excluded from this documentation because they are version-controlled separately.

---

# Desktop Session

Session Type
- Wayland

Compositor
- Niri

---

# Default Applications

| Category | Application |
|----------|-------------|
| Web Browser | Firefox |
| PDF Viewer | Evince |
| File Manager | Thunar |
| Image Viewer | qimgv |
| Video Player | mpv |
| Audio Player | mpv |
| Text Editor | Neovim |

---

# User Services

The following user services were active during the audit.

Desktop Environment

- niri
- nirius
- niri-float-sticky
- waybar
- mako
- swayosd

Authentication

- polkit-agent

Audio

- pipewire
- pipewire-pulse
- wireplumber

Storage

- udiskie
- gvfs
- gvfs-udisks2-volume-monitor
- gvfs-mtp-volume-monitor

Desktop Portals

- xdg-desktop-portal
- xdg-desktop-portal-gtk
- xdg-document-portal
- xdg-permission-store

Networking

- NetworkManager Applet
- Blueman

System Infrastructure

- dbus-broker
- dconf
- at-spi accessibility services

---

# User Timers

No user timers were active at the time of audit.

---

# Desktop Portals

The following desktop portal services were active.

- xdg-desktop-portal
- xdg-desktop-portal-gtk

These provide desktop integration for sandboxed applications and Wayland features such as:

- file chooser
- screenshots
- screen sharing
- permission handling

---

# Runtime Versions

Browser

- Mozilla Firefox 159.0

Git

- 2.56.0

Python

- 3.14.9

Node.js

- 26.13.0

Java Runtime

- Not installed

Flatpak

- Not installed

---

# Notes

This document intentionally excludes:

- package inventory
- AUR package list
- configuration files
- dotfiles
- application-specific settings

Those are maintained separately within the package audit and configuration repository.
