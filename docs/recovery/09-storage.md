# 09 - storage.md

# Storage

## Overview

| Component | Configuration |
|-----------|---------------|
| Primary Storage | Single NVMe SSD |
| Partition Scheme | GPT |
| Filesystem | Btrfs |
| EFI System Partition | FAT32 |
| Root Layout | Btrfs subvolumes |
| Snapshot Tool | Snapper |
| Swap | zram |

---

# Physical Storage Layout

## Disk

- Single NVMe SSD

### Partitions

| Partition | Filesystem | Purpose |
|-----------|------------|---------|
| nvme0n1p1 | FAT32 | EFI System Partition (/boot) |
| nvme0n1p2 | Btrfs | Operating system and user data |

---

# Filesystem Architecture

The operating system is installed on a single Btrfs filesystem using dedicated subvolumes.

## Mounted Subvolumes

| Subvolume | Mount Point |
|-----------|-------------|
| @ | / |
| @home | /home |
| @var | /var |
| @snapshots | /.snapshots |

Additional system subvolumes exist for:

- /var/lib/machines
- /var/lib/portables

---

# Boot Partition

| Property | Value |
|----------|-------|
| Filesystem | FAT32 |
| Mount Point | /boot |

---

# Snapshot System

Snapshots are managed using Snapper.

Current configuration:

| Configuration | Subvolume |
|--------------|-----------|
| root | / |

The snapshot directory is stored as the dedicated Btrfs subvolume:

```
@snapshots
```

---

# Capacity

## Btrfs Filesystem

| Property | Value |
|----------|-------|
| Total Size | 474.94 GiB |
| Used | 115.19 GiB |

Filesystem usage at the time of documentation:

| Mount | Size |
|-------|------|
| / | 475 GB |
| /home | 475 GB |
| /var | 475 GB |
| /.snapshots | 475 GB |
| /boot | 2 GB |

---

# Swap

Swap is provided through zram.

| Property | Value |
|----------|-------|
| Backend | zram |
| Size | 7.5 GB |
| Priority | 100 |

No disk-based swap partition is present.

---

# Mount Configuration

Observed mount characteristics:

- Btrfs SSD mode enabled
- Asynchronous discard enabled
- space_cache=v2 in use
- Separate subvolumes for system, user data, snapshots and variable data

---

# Summary

Current storage architecture consists of:

- UEFI boot
- GPT partition table
- Single NVMe SSD
- FAT32 EFI System Partition
- Btrfs root filesystem
- Dedicated Btrfs subvolumes for system layout
- Snapper snapshot management
- zram swap
