# 06 - Networking

## Overview

This document records the network architecture, interfaces, services, security model, and remote-access configuration of this system. It is intended as operational documentation rather than a backup of configuration files.

---

# Physical Network Interfaces

| Interface | Type | Status | Notes |
|-----------|------|--------|------|
| lo | Loopback | Active | Local system communication |
| eno1 | Ethernet | Available (currently disconnected) | Wired networking |
| wlo1 | Wi-Fi | Active | Primary network interface |
| tailscale0 | Tunnel | Active | Tailscale mesh VPN |

---

# IP Configuration

## Local Network

- IPv4 obtained through DHCP
- Default gateway via Wi-Fi
- Single default route

Current configuration includes:

- One private LAN address
- One Tailscale address
- Loopback interface

---

# Network Management

Network management is provided by:

- NetworkManager

Current capabilities:

- Wi-Fi enabled
- Ethernet supported
- VPN integration
- Metered connections supported
- Automatic DHCP

---

# Wi-Fi

Primary wireless configuration:

- Managed by NetworkManager
- Connected using 5 GHz profile
- 80 MHz channel width
- Dynamic IP configuration (DHCP)

Saved connection profiles include:

- Alok_5
- Alok_2.4

Additional VPN profiles are also managed through NetworkManager.

---

# DNS Resolution

DNS resolver:

- systemd-resolved

Configuration:

- Stub resolver enabled
- NextDNS configured as primary resolver
- Tailscale MagicDNS available when VPN is active
- LLMNR enabled
- mDNS enabled
- DNS-over-TLS disabled
- DNSSEC unsupported

---

# Firewall

Firewall framework:

- nftables

Characteristics:

- Default-deny inbound policy
- Default-deny forwarding
- Default-allow outbound traffic

Allowed services include:

- Syncthing
- LocalSend
- Immich
- Tailscale
- Established and related connections
- Loopback traffic
- ICMP diagnostics

Tailscale automatically manages its own nftables chains.

---

# VPN

## Tailscale

Purpose:

- Mesh VPN
- Remote device access
- MagicDNS
- Secure encrypted connectivity

Observed configuration:

- Local laptop enrolled
- Android phone enrolled
- ACLs managed through Tailscale

---

## WireGuard

Multiple standalone WireGuard profiles are maintained for manual VPN connections.

Configuration files are stored separately and are intentionally **not** documented here.

---

# Time Synchronization

Time synchronization:

- systemd-timesyncd

Characteristics:

- Automatic NTP synchronization
- RTC stored in UTC
- System clock synchronized

---

# Enabled Networking Services

Core networking services:

- NetworkManager
- systemd-resolved
- systemd-timesyncd
- nftables

---

# Security Summary

Network security characteristics:

- Default-deny inbound firewall
- Default-deny forwarding
- Explicit allow rules only
- Mesh VPN via Tailscale
- Local service exposure limited to trusted interfaces
- DNS handled through systemd-resolved
- NextDNS configured as primary resolver

---

# Operational Notes

Networking is centered around NetworkManager with Wi-Fi as the primary transport.

Remote connectivity is provided through Tailscale, while WireGuard profiles are available for manual VPN usage.

Firewall policy follows a deny-by-default approach with narrowly scoped exceptions for trusted local services and VPN traffic.

DNS resolution is handled through systemd-resolved using NextDNS, with Tailscale providing MagicDNS when connected.

Configuration files, VPN profiles, and NetworkManager connection files are version-controlled separately and are intentionally excluded from this document.
