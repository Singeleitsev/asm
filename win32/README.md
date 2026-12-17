# OpenGL 1.1 Engine in Pure MASM

A full-stack Windows OpenGL engine written in **pure assembly**

- **RBMK32 application source:** [win32/05_RBMK](https://github.com/Singeleitsev/asm/tree/master/win32/05_RBMK/)
- **m408gl32 application source:** [win32/07_m408gl](https://github.com/Singeleitsev/asm/tree/master/win32/07_m408gl/)

<p align="center">
  <a href="https://github.com/Singeleitsev/asm/tree/master/win32/05_RBMK/">
    <img src="https://raw.githubusercontent.com/Singeleitsev/asm/master/win32/05_RBMK/pix/RBMK_Presario_00.jpg" width="45%" alt="RBMK32">
  </a>
  <a href="https://github.com/Singeleitsev/asm/tree/master/win32/07_m408gl/">
    <img src="https://raw.githubusercontent.com/Singeleitsev/asm/master/win32/07_m408gl/pix/m408_Presario_01.jpg" width="45%" alt="m408gl32">
  </a>
</p>

<p align="center">
  <em>Left: RBMK32 application. Right: m408gl32 application.</em>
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

### OpenGL 1.1 Engine in Pure MASM
- **32-bit GPRs** only 6 registers available
- **SIMD:** SSE1
- **Graphics API:** OpenGL 1.1
- **Requires:** Pentium III or later
- **Era:** circa year 2000
