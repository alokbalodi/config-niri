# 10 - audio.md

# Audio

## Overview

| Component | Implementation |
|----------|----------------|
| Audio Server | PipeWire |
| PulseAudio Compatibility | pipewire-pulse |
| Session Manager | WirePlumber |
| Primary Audio API | ALSA |
| Bluetooth Audio | BlueZ |

---

# Audio Architecture

The system uses PipeWire as the central multimedia server.

Audio compatibility is provided through the PipeWire PulseAudio compatibility layer, allowing PulseAudio applications to operate without a standalone PulseAudio server.

WirePlumber manages audio devices, routing, policies, and default device selection.

---

# Core Components

| Component | Purpose |
|----------|---------|
| PipeWire | Multimedia server |
| pipewire-pulse | PulseAudio compatibility server |
| WirePlumber | Session and policy manager |
| ALSA | Kernel audio interface |
| BlueZ | Bluetooth audio integration |

---

# Audio Hardware

## Internal Audio

| Device | Interface |
|---------|-----------|
| AMD Ryzen HD Audio Controller | Analog audio |
| NVIDIA HDA Audio | HDMI / DisplayPort audio |

## Bluetooth Audio

Bluetooth audio is supported through BlueZ.

At the time of documentation, Bluetooth audio devices are available through the PipeWire audio stack.

---

# Playback Hardware

Available playback devices include:

- AMD HD Audio analog output
- NVIDIA HDMI audio outputs

---

# Recording Hardware

Available recording hardware:

- AMD HD Audio analog microphone interface

---

# Audio Routing

PipeWire manages:

- Internal analog audio
- HDMI audio
- Bluetooth audio
- Per-application audio routing
- Dynamic device switching

---

# Multimedia Integration

The PipeWire session includes support for:

- Audio playback
- Audio recording
- Bluetooth audio
- Video device management (V4L2)
- Desktop portal integration

---

# Kernel Audio Stack

Observed kernel components include support for:

- AMD ACP audio
- AMD SOF (Sound Open Firmware)
- HDA Intel controller
- Realtek ALC285 codec
- NVIDIA HDMI audio
- SoundWire
- ALSA core subsystem

---

# Service Configuration

The following user services are part of the audio subsystem:

| Service | Status |
|---------|--------|
| PipeWire | Active |
| pipewire-pulse | Active |
| WirePlumber | Active |

---

# Summary

The audio subsystem consists of:

- PipeWire multimedia server
- PipeWire PulseAudio compatibility layer
- WirePlumber session manager
- ALSA kernel audio drivers
- Internal AMD analog audio
- NVIDIA HDMI audio
- Bluetooth audio via BlueZ
- Unified audio routing through PipeWire
