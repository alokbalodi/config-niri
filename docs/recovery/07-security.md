# 07 - Security

## Firmware & Boot Security

### Firmware
- Boot mode: UEFI
- Firmware: American Megatrends UEFI 2.70
- Bootloader: Limine 12.9.6
- Boot entry: Arch-Linux

### Secure Boot
- Status: Disabled

### TPM
- TPM2 Support: No

### Measured Boot
- Measured UKI: No
- Measured OS: No

---

## Kernel Security

### Loaded Linux Security Modules (LSM)

- capability
- landlock
- lockdown
- yama
- bpf

### Kernel Lockdown

- Current mode: none

Available modes reported by kernel:

- integrity
- confidentiality

### Address Space Layout Randomization (ASLR)

- Enabled (kernel.randomize_va_space = 2)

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

---

## Authentication & Privilege

### sudo

Defaults:

- secure_path configured
- timestamp_timeout = 2 minutes

Permissions:

- User may execute all commands via sudo.
- Passwordless sudo permitted only for:

```
/usr/bin/resolvectl
```

### Polkit

Authentication agent:

- polkit-gnome
- User systemd service enabled
- Active during session

---

## Session Locking

Observed:

- No `hyprlock.service`
- No `swayidle.service`

(No user service with these names was present.)

---

## Disk Protection

Filesystem layout:

- EFI System Partition (FAT32)
- Btrfs root filesystem

Observed encryption:

- No LUKS device detected

---

## Firewall

Firewall framework:

- nftables

Service state:

- Enabled
- Loads rules during boot
- Service exits after applying rules (inactive after successful configuration)

---

## Listening Services

Observed local listeners include:

- systemd-resolved (DNS)
- mDNS
- LLMNR
- Tailscale
- Firefox UDP sockets
- AB Download Manager local interface

No OpenSSH server listening.

---

## SSH

OpenSSH daemon:

- Installed
- Disabled
- Inactive

---

## Snapshots

Snapper configuration:

- root → /

---

## Password Storage

Configured password hashing algorithm:

- YESCRYPT

---

## Intrusion Prevention

Fail2ban:

- Not installed

---

## Summary

Observed security-related technologies:

- UEFI boot
- Limine bootloader
- Secure Boot disabled
- No TPM2 support
- ASLR enabled
- Linux Security Modules:
  - capability
  - landlock
  - lockdown
  - yama
  - bpf
- nftables firewall
- sudo
- polkit
- Snapper
- YESCRYPT password hashing
- OpenSSH installed but disabled
- No LUKS encryption detected
- No Fail2ban installed
