# 04 - Operating System

> **Status:** Verified
>
> **Last Verified:** YYYY-MM-DD
>
> **Scope:** Documents the operating system identity, release model, kernel, locale, time configuration, package management, shell environment, and core system characteristics. This document describes the operating system itself; installed software, desktop configuration, services, and storage are documented separately.

---

# Purpose

This document defines the operating system environment of the machine.

Its purpose is to provide a reproducible reference for the core operating system configuration, ensuring that a future installation can match the same platform characteristics before additional software or customizations are applied.

---

# Operating System Overview

| Property | Value |
|----------|-------|
| Distribution | Arch Linux |
| Release Model | Rolling Release |
| Architecture | x86_64 |
| Init System | systemd |
| Default Session Type | Wayland |

### Overview

The system is built on Arch Linux's rolling-release model using the official repositories. It follows a minimal base installation philosophy, with additional software installed intentionally as required.

---

# Design Decisions

The operating system follows these guiding principles:

- Rolling-release distribution for continuous updates.
- Minimal base installation with only required software added.
- Native Wayland session.
- Official Arch repositories only.
- Fish used as the default interactive shell.
- Locale optimized for Indian regional settings while using British time formatting.
- Preference for reproducibility over distribution defaults.

---

# System Identity

| Property | Value |
|----------|-------|
| Hostname | `alokkk` |
| Operating System | Arch Linux |
| Kernel | Linux 7.2.14-arch1-1 |
| Architecture | x86_64 |

### Hardware Identity

| Property | Value |
|----------|-------|
| Vendor | HP |
| Model | HP Pavilion Gaming Laptop 15-ec1xxx |
| SKU | 183J5PA#ACJ |
| Firmware Version | F.35 |

---

# Locale Configuration

| Setting | Value |
|---------|-------|
| LANG | `en_IN.UTF-8` |
| LC_TIME | `en_GB.UTF-8` |

### Keyboard

| Setting | Value |
|---------|-------|
| Virtual Console | us |
| X11 Layout | us |
| Keyboard Model | pc105+inet |

### Design Decisions

- General locale uses Indian English.
- Time formatting follows British English conventions.
- 24-hour time is preferred.
- Standard US keyboard layout is used across the system.

---

# Time Configuration

| Property | Value |
|----------|-------|
| Time Zone | Asia/Kolkata |
| RTC | UTC |
| NTP | Enabled |
| Clock Synchronization | Enabled |

### Observations

- System clock is synchronized automatically.
- Hardware clock stores UTC time.
- Automatic time synchronization is enabled through systemd.

---

# Package Management

## Package Manager

| Property | Value |
|----------|-------|
| Manager | pacman |
| Repository Model | Official repositories |
| Package Format | pkg.tar.zst |

## Enabled Repositories

- core
- extra
- multilib

## pacman Configuration

Verified configuration includes:

- Colored output
- Parallel downloads (`5`)
- Download user (`alpm`)
- Disk space verification
- Package signature verification

### Design Decisions

- Only official repositories are enabled globally.
- Default package manager configuration remains close to upstream.
- Security features remain enabled.

---

# Shell Environment

| Property | Value |
|----------|-------|
| Default Login Shell | Fish |
| Version | 4.9.3 |

### Design Decisions

- Fish is the primary interactive shell.
- System configuration and automation scripts are written with Fish compatibility in mind.

---

# Session Environment

| Variable | Value |
|----------|-------|
| Desktop | niri |
| Session | niri |
| Session Type | Wayland |

### Observations

The operating system runs a native Wayland session using the Niri compositor.

---

# Resource Limits

The system currently uses the default user resource limits supplied by the operating system.

Notable values include:

| Resource | Value |
|----------|-------|
| Open Files | 1024 |
| Processes | 60714 |
| Stack Size | 8192 KB |
| Locked Memory | 8192 KB |

Unless intentionally modified, these limits should remain at their verified defaults.

---

# System Characteristics

## Strengths

- Rolling-release software availability.
- Minimal operating system installation.
- Native Wayland environment.
- Clean package management configuration.
- Consistent locale and time configuration.
- Official repositories only.

## Administrative Philosophy

The operating system is maintained with emphasis on:

- reproducibility
- documentation
- simplicity
- recovery
- privacy where practical
- stability while remaining current

---

# Related Documents

- `01-hardware.md`
- `02-firmware-boot.md`
- `03-storage.md`
- `05-packages.md`
- `06-desktop.md`
- `08-security.md`
- `09-services.md`

---

# Maintenance Policy

This document records the verified operating system configuration.

It should be updated whenever the operating system identity, kernel family, package management configuration, locale, time configuration, login shell, or session environment changes. Changes should always be based on verified system state rather than planned configuration.
