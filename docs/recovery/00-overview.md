# 00 - Overview

> **Status:** Verified
>
> **Last Verified:** YYYY-MM-DD
>
> **Scope:** High-level overview of the machine, its purpose, guiding principles, and major components. This document intentionally avoids implementation details, which are covered in the referenced documents.

---

## Purpose

This machine serves as my primary personal computer and daily driver.

It is designed to provide a reliable environment for everyday computing while also acting as a platform for learning, experimentation, and continuous improvement. New software, workflows, and technologies are regularly evaluated while maintaining system stability and recoverability.

Whenever practical, preference is given to open-source, lightweight, privacy-respecting, and well-maintained software. Proprietary software is used only when it provides a clear practical benefit or when no suitable open-source alternative exists.

---

## System Philosophy

The system is maintained according to the following principles:

- Daily-driver first
- Reproducibility
- Recovery-first
- Documentation-first
- Privacy-conscious
- Prefer open-source software whenever practical
- Simplicity over unnecessary complexity
- Stability through deliberate change
- Continuous experimentation without compromising recoverability

---

## Machine at a Glance

| Component | Summary |
|-----------|---------|
| Hardware | HP Pavilion Gaming Laptop 15-ec1xxx |
| Operating System | Arch Linux |
| Desktop | Niri (Wayland) |
| Shell | Fish |
| Filesystem | Btrfs |
| Snapshot Management | Snapper |
| Swap | zram |
| Network Management | NetworkManager |
| Remote Access | Tailscale |
| Graphics | Hybrid AMD + NVIDIA |

---

## Design Goals

The long-term objectives of this system are:

- Maintain a reliable daily-driver.
- Keep the system fully reproducible from documentation.
- Make disaster recovery straightforward.
- Document not only *what* is configured but also *why*.
- Prefer native Linux tooling wherever practical.
- Keep the operating system and user configuration organized and understandable.
- Minimize unnecessary software and complexity.
- Preserve flexibility for experimentation while maintaining a stable working environment.

---

## Major Components

### Desktop Environment

A Wayland-based desktop built around Niri with supporting applications selected for performance, consistency, and a keyboard-driven workflow.

See:
- `06-desktop.md`

### Storage

A Btrfs-based storage layout with dedicated subvolumes, snapshot support, and recovery-oriented organization.

See:
- `03-storage.md`

### Networking

NetworkManager manages networking together with supporting services such as Tailscale and Bluetooth.

See:
- `07-network.md`

### Security

Security emphasizes practical protection through sensible defaults, least privilege, privacy-conscious configuration, and documented recovery procedures.

See:
- `08-security.md`

### Development

The machine also serves as a Linux development and experimentation environment.

See:
- `12-development.md`

### Self-hosted Services

Selected self-hosted services are deployed locally where appropriate.

See:
- `15-self-hosted.md`

---

## Documentation Structure

| Document | Description |
|----------|-------------|
| `01-hardware.md` | Hardware inventory and specifications |
| `02-firmware-boot.md` | Firmware, bootloader, kernel, and initramfs |
| `03-storage.md` | Storage layout, filesystems, snapshots, and mounts |
| `04-operating-system.md` | Core operating system configuration |
| `05-packages.md` | Installed software and package rationale |
| `06-desktop.md` | Desktop environment and graphical configuration |
| `07-network.md` | Networking configuration and connectivity |
| `08-security.md` | Security, privacy, authentication, and permissions |
| `09-services.md` | System and user services |
| `10-users.md` | Users, shell, SSH, Git, and account configuration |
| `11-backups.md` | Backup and synchronization strategy |
| `12-development.md` | Development tools and programming environment |
| `13-media.md` | Multimedia software and configuration |
| `14-virtualization.md` | Containers and virtualization |
| `15-self-hosted.md` | Local services and infrastructure |
| `16-recovery.md` | Recovery procedures and disaster restoration |
| `17-post-install-checklist.md` | Fresh installation and rebuild checklist |
| `18-change-log.md` | Chronological record of significant system changes |

---

## Maintenance Policy

This documentation represents the verified state of the system.

Configuration changes should be documented only after they have been verified on the running system. Historical configurations, assumptions, and planned changes should not replace verified observations.

The running system is the authoritative source of truth. This documentation exists to accurately describe that verified state and to enable reliable maintenance, troubleshooting, and complete system reconstruction.
