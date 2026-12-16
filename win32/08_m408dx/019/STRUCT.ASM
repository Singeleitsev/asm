;WNDCLASSEX32
align 4
wcx LABEL dword
wcx_cbSize dd 30h
wcx_style dd 2Bh ;CS_VREDRAW | CS_HREDRAW | CS_DBLCLKS | CS_OWNDC = 1 + 2 + 8 + 20
wcx_lpfnWndProc dd offset WndProc
wcx_cbClsExtra dd 0
wcx_cbWndExtra dd 0
wcx_hInstance dd 0
wcx_hIcon dd 0
wcx_hCursor dd 0
wcx_hbrBackground dd 0
wcx_lpszMenuName dd 0
wcx_lpszClassName dd offset szMainWndClass
wcx_hIconSm dd 0

;MSG
align 4
msg LABEL dword
msg_hWnd dd 0
msg_message dd 0
msg_wParam dd 0
msg_lParam dd 0
msg_time dd 0
msg_pt_x dd 0
msg_pt_y dd 0
msg_lPrivate dd 0

;ACCELSTRUCT
align 4 ;Must be aligned to avoid error 0x03e6
accel LABEL dword
db 9 ;fVirt = FVIRTKEY | FCONTROL (1 + 8)
db 0 ;padding
dw 57h ;'VK_W'
dw IDM_FILE_EXIT ;command ID
db 1 ;fVirt = FVIRTKEY only
db 0 ;padding
dw 70h ;VK_F1 = 0x70
dw IDM_HELP_ABOUT ;command ID

;INITCOMMONCONTROLSEX
align 4
icce LABEL dword
icce_dwSize dd 8 ;sizeof.INITCOMMONCONTROLSEX
icce_dwICC dd 4 ;ICC_BAR_CLASSES

;RECT
align 10h
rectClient LABEL dword
rectClient_left dd 0
rectClient_top dd 0
rectClient_right dd 0
rectClient_bottom dd 0

rectScreen LABEL dword
rectScreen_left dd 0
rectScreen_top dd 0
rectScreen_right dd 0
rectScreen_bottom dd 0

;DirectX vtables

;IDirectDraw7 vtable offsets (ddraw.h)
OFFSET_DD7_QUERYINTERFACE equ 00h
OFFSET_DD7_RELEASE equ 08h
OFFSET_DD7_CREATECLIPPER equ 10h ;vtable[4] = CreateClipper
OFFSET_DD7_CREATESURFACE equ 18h ;vtable[6] = CreateSurface
OFFSET_DD7_SETCOOPERATIVELEVEL equ 50h ;vtable[20] = SetCooperativeLevel

;IDirectDrawClipper7 vtable offsets (ddraw.h)
OFFSET_DDC7_RELEASE equ 08h ;vtable[2] = Release
OFFSET_DDC7_SETHWND equ 20h ;vtable[8] = SetHWnd

;IDirectDrawSurface7 vtable offsets (ddraw.h)
;OFFSET_DDS7_QUERYINTERFACE equ 00h
OFFSET_DDS7_RELEASE equ 08h
OFFSET_DDS7_ADDATTACHEDSURFACE equ 0Ch
OFFSET_DDS7_BLT equ 14h ;vtable[5] = Blt
OFFSET_DDS7_SETCLIPPER equ 70h ;vtable[28] = SetClipper

;IDirect3D7 vtable offsets (d3d.h)
;OFFSET_D3D7_QUERYINTERFACE equ 00h
OFFSET_D3D7_RELEASE equ 08h
OFFSET_D3D7_CREATEDEVICE equ 10h ;vtable[4] = CreateDevice

;IDirect3DDevice7 vtable offsets (d3d.h)
;OFFSET_DEV7_QUERYINTERFACE equ 00h
OFFSET_DEV7_RELEASE equ 08h
OFFSET_DEV7_BEGINSCENE equ 14h ;vtable[5] = 20
OFFSET_DEV7_ENDSCENE equ 18h ;vtable[6] = 24
OFFSET_DEV7_CLEAR equ 28h ;vtable[10] = 40
OFFSET_DEV7_SETTRANSFORM equ 2Ch ;vtable[11] = 44
OFFSET_DEV7_SETMATERIAL equ 40h ;vtable[16] = 64
OFFSET_DEV7_SETLIGHT equ 48h ;vtable[18] = 72
OFFSET_DEV7_SETRENDERSTATE equ 50h ;vtable[20] = 80
OFFSET_DEV7_DRAWPRIMITIVE equ 64h ;vtable[25] = 100
OFFSET_DEV7_LIGHTENABLE equ 0B0h ;vtable[44] = 176

;DDSURFACEDESC2 structure
align 10h
SurfDesc LABEL dword
;The unions are flattened
SurfDesc_dwSize dd 7Ch ;sizeof(DDSURFACEDESC) = 124 bytes
SurfDesc_dwFlags dd 1 ;DDSD_CAPS
SurfDesc_dwHeight dd 0 ;height of surface to be created
SurfDesc_dwWidth dd 0 ;width of input surface
;SurfDesc_lPitch dd 0 ;distance to start of next line (return value only)
SurfDesc_dwLinearSize dd 0 ;Formless late-allocated optimized surface size
;SurfDesc_dwBackBufferCount dd 0 ;number of back buffers requested
SurfDesc_dwDepth dd 0 ;the depth if this is a volume texture 
;SurfDesc_dwMipMapCount dd 0 ;number of mip-map levels requestde
;SurfDesc_dwRefreshRate dd 0 ;refresh rate (used when display mode is described)
SurfDesc_dwSrcVBHandle dd 0 ;The source used in VB::Optimize
SurfDesc_dwAlphaBitDepth dd 0 ;depth of alpha buffer requested
SurfDesc_dwReserved dd 0 ;reserved
SurfDesc_lpSurface dd 0 ;pointer to the associated surface memory
;SurfDesc_ddckCKDestOverlay dq 0 ;color key for destination overlay use
SurfDesc_dwEmptyFaceColor dd 0 ;Physical color for empty cubemap faces
SurfDesc_dummy0 dd 0
SurfDesc_ddckCKDestBlt dq 0 ;color key for destination blt use
SurfDesc_ddckCKSrcOverlay dq 0 ;color key for source overlay use
SurfDesc_ddckCKSrcBlt dq 0 ;color key for source blt use
SurfDesc_ddpfPixelFormat db 32 dup (0) ;pixel format description of the surface
;SurfDesc_dwFVF dd 0 ;vertex format description of vertex buffers
SurfDesc_ddsCaps db 16 dup(0)
SurfDesc_dwTextureStage dd 0 ;stage in multitexture cascade

;POINT2D STRUCT
;x dd ?
;y dd ?
;POINT2D ENDS

float3 STRUCT
x real4 0.0
y real4 0.0
z real4 0.0
float3 ENDS

float4 STRUCT
x real4 0.0
y real4 0.0
z real4 0.0
w real4 0.0
float4 ENDS

;x_11_12_13_14 |x|00|01|02|03|
;y_21_22_23_24 |y|04|05|06|07|
;z_31_32_33_34 |z|08|09|10|11|
;w_41_42_43_44 |w|12|13|14|15|

float4x4 STRUCT
_11 real4 1.0 ;m00 ;Row 1
_12 real4 0.0 ;m01
_13 real4 0.0 ;m02
_14 real4 0.0 ;m03
_21 real4 0.0 ;m10 ;Row 2
_22 real4 1.0 ;m11
_23 real4 0.0 ;m12
_24 real4 0.0 ;m13
_31 real4 0.0 ;m20 ;Row 3
_32 real4 0.0 ;m21
_33 real4 1.0 ;m22
_34 real4 0.0 ;m23
_41 real4 0.0 ;m30 ;Row 4
_42 real4 0.0 ;m31
_43 real4 0.0 ;m32
_44 real4 1.0 ;m33
float4x4 ENDS

;D3DLIGHT7

;Key Light (Warm, from Top-Front-Left)
align 4
ltKey LABEL dword
ltKey_dltType dd 3 ;D3DLIGHT_DIRECTIONAL
ltKey_dcvDiffuse real4 0.80, 0.75, 0.75, 0.0 ;warm
ltKey_dcvSpecular real4 0.40, 0.40, 0.40, 0.0
ltKey_dcvAmbient real4 0.25, 0.25, 0.25, 0.0
ltKey_dvPosition real4 -50.0, 100.0, 100.0
ltKey_dvDirection real4 0.3333333, -0.6666667, -0.6666667
ltKey_dvRange real4 0.0
ltKey_dvFalloff real4 0.0
ltKey_dvAttenuation0 real4 0.0
ltKey_dvAttenuation1 real4 0.0
ltKey_dvAttenuation2 real4 0.0
ltKey_dvTheta real4 0.0
ltKey_dvPhi real4 0.0

;Fill Light (Cool, from Front-Right, softens shadows)
align 4
ltFill LABEL dword
ltFill_dltType dd 3 ;D3DLIGHT_DIRECTIONAL
ltFill_dcvDiffuse real4 0.70, 0.70, 0.75, 0.0 ;cool
ltFill_dcvSpecular real4 0.0, 0.0, 0.0, 0.0 ;fills contribute no spec
ltFill_dcvAmbient real4 0.0, 0.0, 0.0, 0.0 ;fills contribute no amb
ltFill_dvPosition real4 100.0, 50.0, 50.0
ltFill_dvDirection real4 -0.6666667, -0.3333333, -0.3333333
ltFill_dvRange real4 0.0
ltFill_dvFalloff real4 0.0
ltFill_dvAttenuation0 real4 0.0
ltFill_dvAttenuation1 real4 0.0
ltFill_dvAttenuation2 real4 0.0
ltFill_dvTheta real4 0.0
ltFill_dvPhi real4 0.0

;Rim/Back Light (Neutral, from Behind-Top, separates silhouette)
align 4
ltRim LABEL dword
ltRim_dltType dd 3 ;D3DLIGHT_DIRECTIONAL
ltRim_dcvDiffuse real4 0.70, 0.70, 0.70, 0.0
ltRim_dcvSpecular real4 0.20, 0.20, 0.20, 0.0
ltRim_dcvAmbient real4 0.0, 0.0, 0.0, 0.0 ;rim contribute no amb
ltRim_dvPosition real4 0.0, -100.0, 100.0
ltRim_dvDirection real4 0.0, 0.7071068, -0.7071068
ltRim_dvRange real4 0.0
ltRim_dvFalloff real4 0.0
ltRim_dvAttenuation0 real4 0.0
ltRim_dvAttenuation1 real4 0.0
ltRim_dvAttenuation2 real4 0.0
ltRim_dvTheta real4 0.0
ltRim_dvPhi real4 0.0

;Metadata Offsets and Sizes

;MtlLib Metadata
OFFSET_MTLLIB_NAME equ 0
OFFSET_MTLLIB_FIRST_MATERIAL_INDEX equ 48h
OFFSET_MTLLIB_LAST_MATERIAL_INDEX equ 4Ch
SIZE_MTLLIB_METADATA equ 50h

;Object Metadata
OFFSET_OBJECT_NAME equ 0
OFFSET_OBJECT_FIRST_GROUP_INDEX equ 48h
OFFSET_OBJECT_LAST_GROUP_INDEX equ 4Ch
SIZE_OBJECT_METADATA equ 50h

;Group Metadata
OFFSET_GROUP_NAME equ 0
OFFSET_GROUP_HOST_OBJECT_INDEX equ 44h
OFFSET_GROUP_FIRST_USEMTL_INDEX equ 48h
OFFSET_GROUP_LAST_USEMTL_INDEX equ 4Ch
SIZE_GROUP_METADATA equ 50h

;UseMtl Metadata
OFFSET_USEMTL_NAME equ 0
OFFSET_USEMTL_HOST_GROUP_INDEX equ 44h
OFFSET_USEMTL_FIRST_SMOOTHING_INDEX equ 48h
OFFSET_USEMTL_LAST_SMOOTHING_INDEX equ 4Ch
SIZE_USEMTL_METADATA equ 50h

;Smoothing Groups
OFFSET_SMOOTHING_NAME equ 0
OFFSET_SMOOTHING_HOST_USEMTL_INDEX equ 44h
OFFSET_SMOOTHING_FIRST_FACE_INDEX equ 48h
OFFSET_SMOOTHING_LAST_FACE_INDEX equ 4Ch
SIZE_SMOOTHING_METADATA equ 50h

;Material Metadata
OFFSET_MATERIAL_NAME equ 0
;Diffuse color (3 x float, Kd)
OFFSET_KD equ 40h
;Specular color (3 x float, Ks)
OFFSET_KS equ OFFSET_KD + 0Ch
;Ambient color (3 x float, Ka)
OFFSET_KA equ OFFSET_KS + 0Ch
;Emission color (3 x float, Ke)
OFFSET_KE equ OFFSET_KA + 0Ch
;Shininess / specular exponent (float, Ns)
OFFSET_NS equ OFFSET_KE + 0Ch
;Index of refraction (float, Ni)
OFFSET_NI equ OFFSET_NS + 4
;Dissolve / opacity (float, d)
OFFSET_D equ OFFSET_NI + 4
;Transparency (inverse of d, float, Tr)
OFFSET_TR equ OFFSET_D + 4
;Roughness (PBR, float, Pr)
OFFSET_PR equ OFFSET_TR + 4
;Metallic (PBR, float, Pm)
OFFSET_PM equ OFFSET_PR + 4
;Illumination model (DWORD, illum)
OFFSET_ILLUM equ OFFSET_PM + 4
;Transmission filter color (3 x float, Tf)
OFFSET_TF equ OFFSET_ILLUM + 0Ch
;Clearcoat / sheen (float, Pc)
OFFSET_PC equ OFFSET_TF + 0Ch
;Clearcoat roughness (float, Pcr)
OFFSET_PCR equ OFFSET_PC + 4
;Diffuse texture map filename (pointer, map_Kd)
OFFSET_MAP_KD equ OFFSET_PCR + 4
;Specular texture map filename (pointer, map_Ks)
OFFSET_MAP_KS equ OFFSET_MAP_KD + 4
SIZE_NEWMTL_METADATA equ OFFSET_MAP_KS + 4


