# Singeleitsev

## Vulkan application in pure MASM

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


## OpenGL 1.1 and OpenGL 3.2+ Engines in Pure MASM

RBMK64 and RBMK32 are two Windows OpenGL programs, both written in **pure assembly** using the **Microsoft MASM toolchain**.

They are **not a port**. They are two independent implementations of the same design, written in two different assembly dialects, with different ABIs, different toolchains, and different GL pipelines underneath.

- **OpenGL 1.1 MASM engine source:** [win32/04_m408gl](https://github.com/Singeleitsev/asm/tree/master/win32/07_m408gl/)
- **OpenGL 3.2+ MASM engine source:** [win64/30_RBMK/02_SDI](https://github.com/Singeleitsev/asm/tree/master/win64/30_RBMK/02_SDI)

<p align="center">
  <a href="https://github.com/Singeleitsev/asm/tree/master/win32/07_m408gl/">
    <img src="https://raw.githubusercontent.com/Singeleitsev/asm/master/win32/07_m408gl/pix/m408_Presario_01.jpg" width="45%" alt="m408gl32 application">
  </a>
  <a href="https://github.com/Singeleitsev/asm/tree/master/win64/30_RBMK/02_SDI">
    <img src="https://raw.githubusercontent.com/Singeleitsev/asm/master/win64/30_RBMK/02_SDI/pix/RBMK_820FPS.png" width="45%" alt="RBMK64 application">
  </a>
</p>

<p align="center">
  <em>Left: OpenGL 1.1 engine. Right: OpenGL 3.2+ engine.</em>
</p>

---

## What's the same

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
- Matrix math (same design, different implementations)

---

## What's different

### OpenGL 1.1
- **32-bit GPRs** only 6 registers available
- **SIMD:** SSE1
- **Graphics API:** OpenGL 1.1
- **Requires:** Pentium III or later
- **Era:** circa year 2000

### OpenGL 3.2+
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
