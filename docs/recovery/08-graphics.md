# 08 - Graphics

## Graphics Hardware

### GPUs

#### Integrated GPU

- Vendor: AMD
- Model: Radeon Graphics (Renoir)
- PCI ID: 1002:1636
- Kernel driver: amdgpu

#### Discrete GPU

- Vendor: NVIDIA
- Model: GeForce GTX 1650 Ti Mobile
- PCI ID: 10de:1f95
- Kernel driver: nvidia

---

## Graphics Configuration

### GPU Mode

- envycontrol mode: Hybrid

### PRIME

- Package installed: nvidia-prime 1.0-6

---

## Display

### Internal Display

- Connector: eDP-1
- Panel: BOE 0x094D
- Resolution: 1920 × 1080
- Refresh Rate: 144.003 Hz
- Scale: 1
- Variable Refresh Rate: Not supported

Supported modes:

- 1920×1080 @ 144.003 Hz (preferred)
- 1920×1080 @ 60.001 Hz
- 1680×1050 @ 144.003 Hz
- 1440×900 @ 144.003 Hz
- 1280×1024 @ 144.003 Hz
- 1280×800 @ 144.003 Hz
- 1280×720 @ 144.003 Hz
- 1024×768 @ 144.003 Hz
- 800×600 @ 144.003 Hz
- 640×480 @ 144.003 Hz

---

## OpenGL

Current renderer:

- Vendor: AMD
- Renderer: AMD Radeon Graphics (RADV Renoir)
- Driver: Mesa 26.2.6
- OpenGL Version: 4.6
- OpenGL ES Version: 3.2
- Direct Rendering: Enabled

---

## Vulkan

### Vulkan Instance

- Version: 1.4.363

### Physical Devices

#### GPU0

- AMD Radeon Graphics (RADV RENOIR)
- Driver: Mesa RADV
- Driver Version: 26.2.6
- Vulkan API: 1.4.354
- Type: Integrated GPU

#### GPU1

- NVIDIA GeForce GTX 1650 Ti
- Driver: NVIDIA Proprietary
- Driver Version: 615.78.08
- Vulkan API: 1.4.351
- Type: Discrete GPU

---

## NVIDIA

Driver:

- NVIDIA 615.78.08

Observed State:

- Persistence Mode: Enabled
- Display Active: No
- Memory Installed: 4096 MiB
- GPU Memory in Use: 4 MiB
- Temperature: 41°C
- Current Power Usage: 13 W
- Current Performance State: P0

Processes using NVIDIA GPU:

- niri

---

## Kernel Graphics Drivers

### AMD

Loaded module:

- amdgpu

### NVIDIA

Loaded modules:

- nvidia
- nvidia_modeset
- nvidia_drm
- nvidia_uvm

---

## DRM Devices

Available DRM devices:

- card0
- card1
- renderD128
- renderD129

---

## Graphics Libraries

Mesa:

- mesa 26.2.6

Mesa Utilities:

- mesa-utils 9.0.0

Installed Vulkan Packages:

- vulkan-icd-loader
- vulkan-mesa-implicit-layers
- vulkan-radeon
- vulkan-tools

---

## Video Acceleration

Installed packages:

- libva
- vulkan-radeon
- nvidia-utils
- intel-media-driver
