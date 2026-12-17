;WNDCLASSEX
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

float4 STRUCT
x real4 0.0
y real4 0.0
z real4 0.0
w real4 0.0
float4 ENDS

;DirectX row-major matrix
;x_11_12_13_14 |x|00|01|02|03|
;y_21_22_23_24 |y|04|05|06|07|
;z_31_32_33_34 |z|08|09|10|11|
;w_41_42_43_44 |w|12|13|14|15|

float4x4 STRUCT
_11 real4 1.0 ;00 ;Row 1
_12 real4 0.0 ;01
_13 real4 0.0 ;02
_14 real4 0.0 ;03
_21 real4 0.0 ;04 ;Row 2
_22 real4 1.0 ;05
_23 real4 0.0 ;06
_24 real4 0.0 ;07
_31 real4 0.0 ;08 ;Row 3
_32 real4 0.0 ;09
_33 real4 1.0 ;10
_34 real4 0.0 ;11
_41 real4 0.0 ;12 ;Row 4
_42 real4 0.0 ;13
_43 real4 0.0 ;14
_44 real4 1.0 ;15
float4x4 ENDS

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


