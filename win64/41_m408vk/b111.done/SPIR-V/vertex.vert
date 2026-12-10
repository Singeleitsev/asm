#version 450

// --- Vertex inputs: 8 x vec4 = 128 bytes, matches STRIDE = 0x80 ---
layout(location = 0) in vec4 aPos;
layout(location = 1) in vec4 aNormal;
layout(location = 2) in vec4 aDiffuse;
layout(location = 3) in vec4 aSpecular;
layout(location = 4) in vec4 aAmbient;
layout(location = 5) in vec4 aEmissive;
layout(location = 6) in vec4 aProps0;
layout(location = 7) in vec4 aProps1;

// --- Per-frame globals (one UBO) ---
layout(std140, set = 0, binding = 0) uniform Globals {
    mat4 uProjection;
    mat4 uView;
    mat4 uModel;
    vec4 uCameraPos;   // xyz = camera position, w unused
    vec4 uLightDir;    // xyz = key light direction, w unused
};

// --- Outputs to fragment shader ---
layout(location = 0) out vec3 vPos;
layout(location = 1) out vec3 vNormal;
layout(location = 2) out vec4 vDiffuse;
layout(location = 3) out vec4 vSpecular;
layout(location = 4) out vec4 vAmbient;
layout(location = 5) out vec4 vEmissive;
layout(location = 6) out vec4 vProps0;
layout(location = 7) out vec4 vProps1;

void main()
{
    gl_Position = uProjection * uView * uModel * aPos;

    // World-space position for specular and camera vector
    vPos = (uModel * aPos).xyz;

    // World-space normal: inverse-transpose of upper-left 3x3 of model
    mat3 mtxNormal = transpose(inverse(mat3(uModel)));
    vNormal = normalize(mtxNormal * aNormal.xyz);

    vDiffuse  = aDiffuse;
    vSpecular = aSpecular;
    vAmbient  = aAmbient;
    vEmissive = aEmissive;
    vProps0   = aProps0; // x=Ns, y=Ni, z=Tr, w=Pr
    vProps1   = aProps1; // x=Pm, y=Pc, z=Pcr, w=illum (as float)
}

