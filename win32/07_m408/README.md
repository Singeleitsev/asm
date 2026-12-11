# OpenGL 1.1 and OpenGL 3.2+ applications in pure MASM

A full-stack Windows OpenGL engines written in **pure assembly**

- **OpenGL 1.1 source:** [win32/07_m408](https://github.com/Singeleitsev/asm/tree/master/win32/07_m408/)
- **OpenGL 3.2+ source:** [win64/40_m408gl](https://github.com/Singeleitsev/asm/tree/master/win64/40_m408gl/02_SDI/)

<p align="center">
  <a href="https://github.com/Singeleitsev/asm/tree/master/win32/07_m408/">
    <img src="https://raw.githubusercontent.com/Singeleitsev/asm/master/win32/07_m408/pix/m408_Presario_01.jpg" width="45%" alt="Left">
  </a>
  <a href="https://github.com/Singeleitsev/asm/tree/master/win64/40_m408gl/">
    <img src="https://raw.githubusercontent.com/Singeleitsev/asm/master/win64/40_m408gl/02_SDI/pix/m408gl64_FL060.jpeg" width="45%" alt="Right">
  </a>
</p>

<p align="center">
  <em>Left: OpenGL 1.1 on period-correct hardware. Right: OpenGL 3.2+ implementation.</em>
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
