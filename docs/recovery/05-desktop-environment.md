# 05 — Desktop Environment

Version: 1.0
Status: Production
Owner: alokkk
Last Verified: 2026-11-02

---

# Purpose

Documents the graphical desktop environment, compositor, session configuration, user interface components, appearance, and user services.

This workstation intentionally avoids a traditional desktop environment in favor of a modular Wayland-based desktop assembled from independent components.

---

# Session Overview

| Component | Value |
|-----------|------|
| Session Type | Wayland |
| Desktop | Niri |
| Login Manager | SDDM |
| Seat | seat0 |
| Virtual Terminal | tty2 |

---

# Window Compositor

| Item | Value |
|------|------|
| Compositor | Niri |
| Version | 26.04 |
| Session | Wayland |
| Display Layout | Single Display |

---

# Display Configuration

## Internal Display

| Property | Value |
|----------|------|
| Resolution | 1920 × 1080 |
| Refresh Rate | 144.003 Hz |
| Scale | 1.0 |
| Rotation | Normal |
| VRR | Not Supported |
| Physical Size | 340 × 190 mm |

---

# Login Manager

| Component | Value |
|----------|------|
| Display Manager | SDDM |
| Session Started | Niri |

---

# Appearance

## GTK

| Setting | Value |
|---------|------|
| Theme | Catppuccin Mocha Blue |
| Icons | Tela Circle Dark |
| Cursor | macOS |
| Font | Open Sans 14 |
| Dark Mode | Enabled |

---

## Qt

| Setting | Value |
|---------|------|
| Theme Engine | Kvantum |
| Color Scheme | Catppuccin Mocha Blue |
| Icons | Tela Circle Dark |
| Font | Open Sans 14 |

---

## Fonts

| Usage | Font |
|-------|------|
| UI | Open Sans 14 |
| GTK | Open Sans 14 |
| Qt | Open Sans 14 |

---

# XDG Environment

| Variable | Value |
|----------|------|
| XDG_CURRENT_DESKTOP | niri |
| XDG_SESSION_DESKTOP | niri |
| XDG_SESSION_TYPE | wayland |

---

# Desktop Components

| Component | Implementation |
|-----------|---------------|
| Status Bar | Waybar |
| Notifications | Mako |
| Idle Manager | swayidle |
| Screen Lock | Hyprlock |
| Audio | PipeWire + WirePlumber |
| OSD | SwayOSD |
| Automount | Udiskie |
| Policy Agent | polkit-gnome |
| Clipboard History | Cliphist |
| Application Launcher | Fuzzel |
| Wallpaper | Awww + Waypaper |

---

# User Services

The following user services are expected to be active during a normal desktop session:

- Niri
- Waybar
- Mako
- PipeWire
- WirePlumber
- PipeWire Pulse
- Udiskie
- Polkit Agent
- swayidle
- SwayOSD
- xdg-desktop-portal
- xdg-desktop-portal-gtk
- NetworkManager Applet
- Blueman Applet
- Nirius
- niri-float-sticky

---

# Display Characteristics

- Single internal display
- Native resolution operation
- High refresh rate operation (144 Hz)
- Integer scaling (1.0)
- No variable refresh rate support

---

# Configuration Layout

Primary configuration directory:

```

~/.config/niri/

```

Configuration is organized into:

- Modular KDL configuration files
- Separate keybinding modules
- Window rule modules
- Startup modules
- Service configuration
- Utility scripts
- Documentation
- WireGuard profiles

This modular structure improves maintainability, reproducibility, and recovery.

---

# Design Notes

Desktop design goals:

- Wayland-native
- Modular architecture
- Minimal dependencies
- Consistent GTK and Qt appearance
- Keyboard-first workflow
- High refresh rate operation
- Recovery-friendly configuration layout
- Declarative configuration where practical

---

# Verification

Desktop configuration should satisfy the following:

- Wayland session starts successfully
- Niri launches automatically
- Waybar loads
- Mako receives notifications
- PipeWire audio functions
- Portals operate correctly
- GTK and Qt themes are consistent
- Fonts render correctly
- All user services start without failure

