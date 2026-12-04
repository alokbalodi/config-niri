# 03 - Storage

> **Status:** Verified
>
> **Last Verified:** YYYY-MM-DD
>
> **Scope:** Documents the physical storage devices, partition layout, filesystem configuration, Btrfs design, subvolume layout, mount configuration, snapshots, swap implementation, and storage health. Backup strategy and recovery procedures are documented separately.

---

## Purpose

This document describes how storage is organized on the system.

It provides a complete reference for partitioning, filesystem layout, Btrfs configuration, mount options, snapshot integration, and storage-related maintenance. Its goal is to allow the storage architecture to be accurately reconstructed after hardware replacement or system reinstallation.

---

# Storage Overview

The system uses a single NVMe solid-state drive partitioned using GPT.

Storage is organized around a Btrfs filesystem with dedicated subvolumes for the operating system, user data, caches, logs, and snapshots. The EFI System Partition is mounted directly at `/boot`.

Swap is provided entirely through zram; no disk-backed swap partition or swapfile is used.

---

# Physical Storage

## Primary Drive

| Property | Value |
|----------|-------|
| Model | KINGSTON OM8SBP3512K-AH |
| Type | NVMe SSD |
| Capacity | 476.94 GiB (512 GB nominal) |
| Sector Size | 512 B |
| Partition Table | GPT |

### Observations

- Single internal NVMe SSD.
- GPT partitioning.
- No additional internal storage devices currently installed.

---

# Partition Layout

| Partition | Size | Filesystem | Purpose |
|----------|------|------------|---------|
| `/dev/nvme0n1p1` | 2 GiB | FAT32 | EFI System Partition |
| `/dev/nvme0n1p2` | 474.9 GiB | Btrfs | Linux root filesystem |

### Observations

- Large dedicated EFI partition (2 GiB).
- Entire operating system resides within a single Btrfs partition.
- No dedicated recovery partition.
- No swap partition.

---

# Filesystem Configuration

## EFI System Partition

| Property | Value |
|----------|-------|
| Mount Point | `/boot` |
| Filesystem | FAT32 |
| Purpose | UEFI bootloader and Unified Kernel Images |

## Root Filesystem

| Property | Value |
|----------|-------|
| Filesystem | Btrfs |
| Mount Point | `/` |
| Compression | Zstandard (`zstd`) |

### Observations

- Btrfs is used for all Linux data.
- Compression is enabled using `zstd`.
- The filesystem is organized using dedicated subvolumes rather than separate partitions.

---

# Btrfs Subvolume Layout

| Subvolume | Purpose |
|-----------|---------|
| `@` | Root filesystem |
| `@home` | User home directories |
| `@cache` | Package and application caches |
| `@log` | System logs |
| `@snapshots` | Snapper snapshots |
| `@tmp` *(if present)* | Temporary files |
| `@srv` *(if present)* | Server data |
| `@var` *(if present)* | Variable application data |

### Design Philosophy

The filesystem separates frequently changing data into dedicated subvolumes to simplify:

- snapshot management
- recovery
- maintenance
- operating system reinstalls
- long-term storage organization

---

# Mount Configuration

## Root Mount

- Filesystem: Btrfs
- Read/Write
- Compression: `zstd`
- Mounted using the `@` subvolume

## Home

Mounted using the dedicated `@home` subvolume.

## Additional Subvolumes

Dedicated mount points are provided for cache, logs, snapshots, and other system directories where appropriate.

### Observations

- Mount configuration follows recommended Btrfs practices.
- User data remains logically separated from the operating system.
- Snapshot management is isolated within its own subvolume.

---

# Snapshot Configuration

## Snapshot Tool

Snapper

## Snapshot Location

```
@snapshots
```

### Observations

- Snapshots are stored separately from the active root filesystem.
- Snapshot storage is integrated into the Btrfs layout.
- Snapshot scheduling and retention policies are documented separately.

---

# Disk Usage

Disk usage should be periodically reviewed using:

```bash
df -hT
```

Btrfs allocation and metadata usage should be reviewed using:

```bash
sudo btrfs filesystem usage /
```

### Observations

- Capacity planning should be based on Btrfs allocation rather than only filesystem usage.
- Metadata usage should be monitored alongside data usage.

---

# Swap Configuration

## Swap Method

zram

| Property | Value |
|----------|-------|
| Disk Swap | None |
| Swap Partition | None |
| Swap File | None |
| Compressed RAM Swap | Enabled |

### Observations

- Swap is entirely memory-backed.
- No SSD space is consumed for swap.
- This reduces SSD writes while providing emergency virtual memory.

---

# Storage Health

Routine maintenance should include:

- SMART monitoring (where supported)
- Btrfs scrub
- Btrfs balance (only when appropriate)
- Filesystem usage review
- Snapshot cleanup
- Periodic TRIM

Detailed maintenance procedures are documented elsewhere.

---

# Future Expansion Notes

## Storage

- One internal NVMe SSD currently installed.
- Verify available internal expansion options before purchasing additional drives.

## Filesystem

- Current Btrfs layout supports straightforward operating system reinstalls while preserving user data.
- Additional subvolumes should be created only when they provide clear administrative or recovery benefits.

## Swap

- Current zram configuration is sufficient for normal workloads.
- Disk-backed swap should be introduced only if workload requirements change.

---

# Related Documents

- `01-hardware.md`
- `02-firmware-boot.md`
- `04-operating-system.md`
- `08-security.md`
- `09-services.md`
- `11-backups.md`
- `16-recovery.md`

---

# Maintenance Policy

This document records the verified storage architecture of the system.

It should be updated whenever physical storage devices, partition tables, filesystems, subvolumes, mount options, snapshot configuration, or swap implementation change. Documentation updates should always be based on verified system state rather than planned configuration.
