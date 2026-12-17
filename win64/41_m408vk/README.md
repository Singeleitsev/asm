# Vulkan application in pure MASM

A full-stack Windows Vulkan engine written in **pure assembly**

- **Vulkan MASM engine source:** [win64/41_m408vk](https://github.com/Singeleitsev/asm/tree/master/win64/41_m408vk/)

<p align="center">
  <a href="https://github.com/Singeleitsev/asm/tree/master/win64/41_m408vk/">
    <img src="https://raw.githubusercontent.com/Singeleitsev/asm/master/win64/41_m408vk/pix/FL_990.jpeg" width="45%" alt="Left">
  </a>
  <a href="https://github.com/Singeleitsev/asm/tree/master/win64/41_m408vk/">
    <img src="https://raw.githubusercontent.com/Singeleitsev/asm/master/win64/41_m408vk/pix/RR_979.jpeg" width="45%" alt="Right">
  </a>
</p>

---

## Features

### Interface
- Menu without `.rc` file
- Accelerators
- Status bar showing runtime coordinates
- Title bar showing runtime FPS

### Scene
- Retro car parsed from the OBJ file
- Camera and light settings

### Controls
- **Camera move:** Arrow keys, PgUp/PgDn
- **Object move:** W, S, A, D, Q, E
- **Object rotate:** Left mouse button
- **Camera pan:** Mouse wheel down
- **Camera dolly:** Mouse scroll
- **Camera rotate:** Right mouse button

### Other
- Logging system
- Number formatting logic
- Matrix math

---

## Specs

- **64-bit GPRs** 14 registers available
- **SIMD:** SSE4.2
- **Graphics API:** Vulkan with GLSL version 450
- **Requires:** Vulkan-compatible hardware
- **Era:** circa year 2016