# 02 - Firmware & Boot

> **Status:** Verified
>
> **Last Verified:** YYYY-MM-DD
>
> **Scope:** Documents the firmware, bootloader, EFI System Partition, Unified Kernel Image (UKI), kernel configuration, boot parameters, and overall boot process. This document describes how the system boots from power-on to the Linux kernel. Filesystem layout, services, and desktop initialization are documented elsewhere.

---

## Purpose

This document describes the complete boot architecture of the system.

Its purpose is to provide an authoritative reference for firmware configuration, bootloader configuration, kernel boot parameters, Unified Kernel Image (UKI) generation, and recovery of boot-related issues.

---

## Boot Flow

The system boots using the following sequence:

```text
Power On
    │
    ▼
UEFI Firmware
    │
    ▼
EFI Boot Entry
    │
    ▼
Limine Bootloader
    │
    ▼
Unified Kernel Image (UKI)
(systemd-stub)
    │
    ▼
AMD CPU Microcode
    │
    ▼
Linux Kernel
    │
    ▼
Embedded initramfs (mkinitcpio)
    │
    ▼
Btrfs Root Filesystem (@)
    │
    ▼
systemd
    │
    ▼
User Session
    │
    ▼
Niri (Wayland)
```

---

## Firmware

| Property | Value |
|----------|-------|
| Firmware Type | UEFI |
| Firmware Vendor | American Megatrends |
| UEFI Specification | 2.70 |
| Secure Boot | Disabled |
| TPM | Disabled |
| Boot Into Firmware | Supported |

### Observations

- System boots exclusively in UEFI mode.
- Secure Boot is intentionally disabled.
- TPM is currently disabled.
- The firmware supports booting directly into firmware setup.

---

## EFI System Partition (ESP)

| Property | Value |
|----------|-------|
| Mount Point | `/boot` |
| Filesystem | FAT32 (vfat) |
| Mount Options | `rw, relatime, fmask=0077, dmask=0077` |

### Observations

- The EFI System Partition is mounted directly at `/boot`.
- The partition stores the bootloader, UKIs, and EFI applications.

---

## Bootloader

| Property | Value |
|----------|-------|
| Bootloader | Limine |
| Version | 12.9.6 |
| Configuration File | `/boot/EFI/BOOT/limine.conf` |
| Default Entry | Arch Linux |
| Menu Timeout | 1 second |

### Boot Entry

```
Arch Linux
 └── EFI
     └── /EFI/Linux/arch-linux.efi
```

### Observations

- Limine is responsible only for selecting and launching the Unified Kernel Image.
- Boot configuration is intentionally minimal.
- A fallback UKI is configured by the mkinitcpio preset.

---

## Unified Kernel Image (UKI)

| Property | Value |
|----------|-------|
| Boot Method | Unified Kernel Image |
| EFI Executable | `/boot/EFI/Linux/arch-linux.efi` |
| Stub | systemd-stub |
| Fallback Image | `/boot/EFI/Linux/arch-linux-fallback.efi` |

### Observations

- The kernel, initramfs, and boot metadata are bundled into a single EFI executable.
- This removes the need for separate kernel and initramfs boot entries.
- The UKI is launched directly by Limine.

---

## Kernel

| Property | Value |
|----------|-------|
| Package | `linux` |
| Version | 7.2.14-arch1-1 |

### Kernel Command Line

```
root=PARTUUID=1ae7c171-265a-4b6e-b941-8876ef97a866
rootfstype=btrfs
rootflags=subvol=@
rw
zswap.enabled=0
amdgpu.backlight=0
quiet
loglevel=3
systemd.show_status=auto
rd.udev.log_level=3
vt.global_cursor_default=0
logo.nologo
ipv6.disable=1
```

### Observations

- Root filesystem is mounted using the Btrfs `@` subvolume.
- IPv6 is intentionally disabled.
- Boot output is kept quiet for a cleaner startup.
- zswap is disabled.
- AMD backlight handling is explicitly configured.

---

## mkinitcpio Configuration

### UKI Generation

The system uses `mkinitcpio` to generate Unified Kernel Images instead of traditional initramfs images.

Output:

```
/boot/EFI/Linux/arch-linux.efi
```

Fallback Output:

```
/boot/EFI/Linux/arch-linux-fallback.efi
```

### Enabled Hooks

```
base
udev
autodetect
microcode
modconf
kms
keyboard
keymap
consolefont
block
filesystems
fsck
```

### Observations

- Traditional standalone initramfs images are not generated.
- The initramfs is embedded directly into the UKI.
- Early Kernel Mode Setting (KMS) is enabled.
- AMD CPU microcode is applied during early boot.

---

## CPU Microcode

| Property | Value |
|----------|-------|
| Package | `amd-ucode` |

### Observations

- AMD processor microcode updates are installed.
- Microcode is included during UKI generation.

---

## EFI Boot Entries

Current firmware boot order:

1. Limine
2. Internal Hard Disk
3. USB (UEFI)

### Observations

- Limine is the primary boot entry.
- USB UEFI boot remains available for recovery or installation media.

---

## Boot Performance

Boot performance measurements are maintained separately.

See:

- `09-services.md`

---

## Recovery Notes

If the system fails to boot, verify the following in order:

1. UEFI firmware settings.
2. EFI System Partition mount.
3. Limine bootloader files.
4. `limine.conf`.
5. Unified Kernel Image.
6. Kernel command line.
7. mkinitcpio preset.
8. Btrfs root subvolume.
9. EFI boot entries.

This sequence follows the actual boot chain and simplifies troubleshooting.

---

## Related Documents

- `01-hardware.md`
- `03-storage.md`
- `04-operating-system.md`
- `06-desktop.md`
- `08-security.md`
- `09-services.md`
- `16-recovery.md`

---

## Maintenance Policy

This document describes the verified firmware and boot configuration of the system.

It should be updated whenever firmware settings, the bootloader, UKI generation, kernel parameters, EFI boot entries, or the boot architecture change. Changes should be documented only after they have been verified on the running system.
