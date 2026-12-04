# 01 - Hardware

> **Status:** Verified
>
> **Last Verified:** YYYY-MM-DD
>
> **Scope:** Documents the physical hardware installed in the system. This includes the system chassis, processor, memory, graphics, storage devices, networking hardware, display, firmware, and expansion capabilities. Software configuration, drivers, and operating system settings are documented elsewhere.

---

## Purpose

This document serves as the authoritative inventory of the machine's physical hardware.

It provides a concise reference for maintenance, troubleshooting, hardware upgrades, warranty information, and complete system reconstruction. Only physical hardware is documented here; software configuration belongs in the relevant documents.

---

# System Identification

| Component | Value |
|-----------|-------|
| Manufacturer | HP |
| Product | Pavilion Gaming Laptop 15-ec1xxx |
| Chassis Type | Notebook |
| Architecture | x86_64 (64-bit) |

---

# Processor

## Inventory

| Property | Value |
|----------|-------|
| Model | AMD Ryzen 5 4600H with Radeon Graphics |
| Vendor | AMD |
| Microarchitecture | Renoir |
| Physical Cores | 6 |
| Logical Threads | 12 |
| Base Frequency | 1.40 GHz |
| Maximum Boost Frequency | 4.00 GHz |
| L1 Cache | 384 KiB |
| L2 Cache | 3 MiB |
| L3 Cache | 8 MiB |
| Virtualization | AMD-V |

### Observations

- Six-core, twelve-thread mobile processor.
- Hardware virtualization supported.
- Integrated Radeon graphics included within the processor package.

---

# Memory

## Installed Configuration

| Slot | Module |
|------|--------|
| Slot 1 | 8 GB DDR4-3200 Micron (4ATF1G64HZ-3G2E2) |
| Slot 2 | 8 GB DDR4-3200 Micron (CB8GS3200.C8TT) |

### Summary

| Property | Value |
|----------|-------|
| Total Installed Memory | 16 GB |
| Technology | DDR4 SODIMM |
| Configured Speed | 3200 MT/s |
| Memory Slots | 2 |
| Maximum Supported Capacity | 32 GB |

### Observations

- Both memory slots are populated.
- Operating in dual-channel configuration.
- Memory is running at its configured speed of 3200 MT/s.
- Future upgrades require replacing existing modules.

---

# Graphics

## Integrated GPU

| Property | Value |
|----------|-------|
| Model | AMD Radeon Vega (Renoir) |
| Driver | amdgpu |

## Discrete GPU

| Property | Value |
|----------|-------|
| Model | NVIDIA GeForce GTX 1650 Ti Mobile |
| Driver | nvidia |

### Observations

- Hybrid graphics configuration.
- Integrated AMD GPU provides display output.
- Dedicated NVIDIA GPU is available for high-performance workloads.

---

# Display

| Property | Value |
|----------|-------|
| Panel | BOE 0x094D |
| Connection | eDP-1 |
| Resolution | 1920 × 1080 |
| Refresh Rate | 144 Hz |
| Physical Size | 340 × 190 mm |
| Variable Refresh Rate | Not Supported |

### Observations

- Internal Full HD high-refresh-rate display.
- Native refresh rate is 144 Hz.

---

# Storage Devices

## Primary Storage

| Property | Value |
|----------|-------|
| Model | Kingston OM8SBP NVMe SSD |
| Interface | NVMe PCIe |
| Type | Solid State Drive |
| DRAM Cache | DRAM-less |

### Observations

- Single NVMe solid-state drive installed.
- Connected directly over PCI Express.

---

# Networking Hardware

## Ethernet

| Property | Value |
|----------|-------|
| Controller | Realtek RTL8111/8168/8211/8411 |
| Driver | r8169 |
| Speed | Gigabit Ethernet |

## Wireless LAN

| Property | Value |
|----------|-------|
| Controller | Realtek RTL8822CE |
| Standard | IEEE 802.11ac |
| Driver | rtw88_8822ce |

## Bluetooth

| Property | Value |
|----------|-------|
| Controller | Realtek Bluetooth Radio |

### Observations

- Wired and wireless networking are provided by separate Realtek controllers.
- Bluetooth functionality is integrated with the wireless adapter.

---

# Audio Hardware

| Device | Purpose |
|--------|---------|
| AMD Ryzen HD Audio Controller | Primary system audio |
| NVIDIA HD Audio | HDMI/DisplayPort audio output |
| AMD Audio Coprocessor | Audio processing subsystem |

---

# Integrated Peripherals

| Device | Status |
|--------|--------|
| Webcam | HP TrueVision HD Camera |
| Bluetooth | Integrated |
| Wireless LAN | Integrated |
| Gigabit Ethernet | Integrated |

---

# Firmware

| Property | Value |
|----------|-------|
| Firmware Type | UEFI |
| SMBIOS Version | 3.2 |

> Detailed firmware configuration is documented in `02-firmware-boot.md`.

---

# Expansion & Connectivity

## Internal Expansion

- 2 × DDR4 SODIMM memory slots
- NVMe SSD slot
- M.2 wireless networking module

## External Connectivity

- USB controllers provided by the AMD chipset
- Gigabit Ethernet
- Wireless networking
- Bluetooth

---

# Hardware Inventory Summary

| Category | Configuration |
|----------|---------------|
| Platform | HP Pavilion Gaming Laptop 15-ec1xxx |
| Processor | AMD Ryzen 5 4600H |
| Memory | 16 GB DDR4-3200 |
| Graphics | AMD Radeon Vega + NVIDIA GTX 1650 Ti Mobile |
| Display | 15.6" 1920×1080 144 Hz |
| Storage | Kingston NVMe SSD |
| Networking | Gigabit Ethernet + Wi-Fi 5 + Bluetooth |

---

# Future Upgrade Notes

## Memory

- Maximum supported capacity: 32 GB
- All memory slots are currently occupied.
- Upgrading memory requires replacing one or both existing modules.

## Storage

- Primary storage uses an NVMe SSD.
- Verify available internal drive bays before purchasing additional storage.

## Wireless

- Standard replaceable M.2 wireless module.
- Can be upgraded if future networking requirements change.

## Graphics

- Graphics hardware is integrated into the laptop platform and is not user-upgradeable.

---

# Maintenance Policy

This document describes the verified physical hardware installed in the system.

It should be updated only after physical hardware changes or firmware replacements have been verified. Software configuration, drivers, kernel modules, and operating system settings are intentionally documented in other sections of this handbook.
