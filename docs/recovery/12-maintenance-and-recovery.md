# 12 - Maintenance and Recovery

## Purpose

This document records the mechanisms available for maintaining, restoring, and rebuilding the system.

It documents recovery capabilities rather than configuration details.

---

# Package Management

Primary package manager

- pacman

AUR helper

- paru

The system supports rebuilding installed software through package lists and an automated bootstrap process.

---

# Bootstrap Process

A bootstrap script is maintained alongside the configuration repository.

The script performs the following verified actions:

- verifies the repository is located at ~/.config
- installs official Arch packages
- installs paru automatically if absent
- installs AUR packages
- provides post-install instructions after completion

The bootstrap process is intended to restore the software environment on a fresh Arch installation without manually reinstalling packages.

(Source: bootstrap.sh) :chatgpt-content-reference{index="0"}

---

# Configuration Recovery

User configuration is maintained separately from this documentation.

Configuration files are stored in a Git repository under:

~/.config

This documentation intentionally does not duplicate those files.

---

# Filesystem Recovery

Filesystem

- Btrfs

Recovery mechanism

- Snapper

Configured Snapper configuration

- root

Snapshots are stored in the dedicated Btrfs subvolume:

@snapshots

At the time of audit multiple filesystem snapshots were present.

---

# Boot Recovery

Boot Mode

- UEFI

Boot Loader

- Limine

The system boots using a Unified Kernel Image (UKI).

---

# Snapshot Layout

Documented Btrfs subvolumes

- @
- @home
- @var
- @snapshots

Additional internal system subvolumes

- @var/lib/machines
- @var/lib/portables

---

# Package Database Integrity

Package database was verified.

No database errors were present during the audit.

---

# Time Synchronization

Automatic system time synchronization is enabled through:

- systemd-timesyncd

System clock was synchronized during the audit.

---

# Recovery Scope

The available recovery mechanisms include:

- reinstall software packages
- restore user configuration from Git
- restore filesystem snapshots using Snapper
- boot through Limine UKI
- synchronize system time automatically

---

# Exclusions

This document intentionally excludes:

- individual configuration files
- package inventory
- AUR package lists
- desktop customization
- application settings

Those are maintained independently.
