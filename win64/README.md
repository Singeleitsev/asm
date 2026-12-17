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

# OpenGL 3.2+ Engine in Pure MASM

A full-stack Windows OpenGL engine written in **pure assembly**

- **RBMK64 application source:** [win64/30_RBMK/02_SDI](https://github.com/Singeleitsev/asm/tree/master/win64/30_RBMK/02_SDI)
- **m408gl64 application source:** [win64/40_m408gl](https://github.com/Singeleitsev/asm/tree/master/win64/40_m408gl/02_SDI/)

<p align="center">
  <a href="https://github.com/Singeleitsev/asm/tree/master/win64/30_RBMK/02_SDI">
    <img src="https://raw.githubusercontent.com/Singeleitsev/asm/master/win64/30_RBMK/02_SDI/pix/RBMK_820FPS.png" width="45%" alt="RBMK64 running at 820 FPS">
  </a>
  <a href="https://github.com/Singeleitsev/asm/tree/master/win64/40_m408gl/">
    <img src="https://raw.githubusercontent.com/Singeleitsev/asm/master/win64/40_m408gl/pix/m408gl64_FL060.jpg" width="45%" alt="Right">
  </a>
</p>

<p align="center">
  <em>Left: RBMK64 application. Right: m408gl64 application.</em>
</p>

---

## Features

### Interface
- Menu without `.rc` file
- Accelerators
- Status bar showing runtime coordinates
- Title bar showing runtime FPS

### Scene
- (a) Regular grid of RBMK top surface
- (b) Retro car parsed from the OBJ file
- Camera and light settings

### Controls
- **Camera/Object move:** Arrow keys, PgUp/PgDn
- **Camera/Object move:** W, S, A, D, Q, E
- **Camera/Object rotate:** Left mouse button
- **Camera pan:** Mouse wheel down
- **Camera dolly:** Mouse scroll
- **Camera/Object rotate:** Right mouse button

### Other
- Logging system
- Number formatting logic
- Matrix math (same design, different implementations)

---

## Specs
### OpenGL 3.2+ Engine in Pure MASM
- **64-bit GPRs** 14 registers available
- **SIMD:** SSE2
- **Graphics API:** OpenGL 3.3 with VBO/VAO with GLSL version 330
- **Requires:** Pentium 4 with EM64T and GeForce 8 Series (for OpenGL 3.3)
- **Era:** circa year 2010

### Vulkan
- **64-bit GPRs** 14 registers available
- **SIMD:** SSE4.2
- **Graphics API:** Vulkan with GLSL version 450
- **Requires:** Vulkan-compatible hardware
- **Era:** circa year 2016
