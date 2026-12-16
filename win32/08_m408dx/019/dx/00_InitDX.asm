InitDX proc

;1. DirectDrawCreateEx(NULL, &gpDD7, IID_IDirectDraw7, NULL)
invoke WriteLog,offset szDirectDrawCreateEx
push 0 ;pUnkOuter = NULL
push offset IID_IDirectDraw7 ;GUID in ddraw.h, redefined in var.asm
push offset gpDD7
push 0 ;lpGUID = NULL (default adapter)
call DirectDrawCreateEx
test eax,eax ;DD_OK = 0
jnz lbl_DxError
invoke WriteLog,offset szOK

;2. IDirectDraw7::SetCooperativeLevel(hWnd, DDSCL_NORMAL)
invoke WriteLog,offset szSetCooperativeLevel
push 8 ;DDSCL_NORMAL
push ghWnd
mov eax,gpDD7
push eax ;Pointer to IDirectDraw7 prior to Arguments
mov eax,dword ptr[eax]
call dword ptr[eax+OFFSET_DD7_SETCOOPERATIVELEVEL]
test eax,eax
jnz lbl_DxError
invoke WriteLog,offset szOK

;3.1. Fill the DDSURFACEDESC2 structure for the primary surface
lea eax,SurfDesc_ddsCaps
mov dword ptr[eax],200h ;DDSCAPS_PRIMARYSURFACE

;3.2. IDirectDraw7::CreateSurface(unnamedParam1, *unnamedParam2, *unnamedParam3)
invoke WriteLog,offset szCreateSurfacePrimary
push 0 ;pUnkOuter = NULL
push offset gpDDSPrimary ;Address of IDirectDrawSurface7 interface pointer
lea ecx,SurfDesc ;Address of a DDSURFACEDESC2
push ecx
mov eax,gpDD7
push eax ;Pointer to IDirectDraw7 prior to Arguments
mov eax,dword ptr[eax]
call dword ptr [eax+OFFSET_DD7_CREATESURFACE]
test eax,eax
jnz lbl_DxError
invoke WriteLog,offset szOK

;4.1. Get the Client Area Dimensions
mov eax,gRectClientWidth
mov SurfDesc_dwWidth,eax
mov eax,gRectClientHeight
mov SurfDesc_dwHeight,eax

;4.2. Refill DDSURFACEDESC2 structure for the back buffer
mov SurfDesc_dwFlags,7 ;DDSD_CAPS | DDSD_HEIGHT | DDSD_WIDTH
lea eax,SurfDesc_ddsCaps
mov dword ptr[eax],6040h ;DDSCAPS_3DDEVICE | DDSCAPS_OFFSCREENPLAIN | DDSCAPS_VIDEOMEMORY

;4.3. IDirectDraw7::CreateSurface(unnamedParam1, *unnamedParam2, *unnamedParam3)
invoke WriteLog,offset szCreateSurfaceBack
push 0 ;pUnkOuter = NULL
push offset gpDDSBack ;Address of IDirectDrawSurface7 interface pointer
lea ecx,SurfDesc ;Address of a DDSURFACEDESC2
push ecx
mov eax,gpDD7
push eax ;Pointer to IDirectDraw7 prior to Arguments
mov eax,dword ptr[eax]
call dword ptr [eax+OFFSET_DD7_CREATESURFACE]
test eax,eax
jnz lbl_DxError
invoke WriteLog,offset szOK

;5.1. gpDD7->CreateClipper(0, &gpClipper, NULL)
invoke WriteLog,offset szCreateClipper
push 0 ;pUnkOuter = NULL
push offset gpClipper
push 0 ;dwFlags = 0
mov eax,gpDD7
push eax
mov eax,dword ptr[eax]
call dword ptr[eax+OFFSET_DD7_CREATECLIPPER]
test eax,eax
jnz lbl_DxError
invoke WriteLog,offset szOK

;5.2. gpClipper->SetHWnd(0, ghWnd)
invoke WriteLog,offset szSetHWnd
push ghWnd
push 0 ;dwFlags = 0
mov eax,gpClipper
push eax
mov eax,dword ptr[eax]
call dword ptr[eax+OFFSET_DDC7_SETHWND]
test eax,eax
jnz lbl_DxError
invoke WriteLog,offset szOK

;5.3. gpDDSPrimary->SetClipper(gpClipper)
invoke WriteLog,offset szSetClipper
push gpClipper
mov eax,gpDDSPrimary
push eax
mov eax,dword ptr[eax]
call dword ptr[eax+OFFSET_DDS7_SETCLIPPER]
test eax,eax
jnz lbl_DxError
invoke WriteLog,offset szOK

;6. gpDD7->QueryInterface(IID_IDirect3D7, &gpD3D7)
invoke WriteLog,offset szQueryInterface
push offset gpD3D7
push offset IID_IDirect3D7
mov eax,gpDD7
push eax
mov eax,dword ptr[eax]
call dword ptr[eax+OFFSET_DD7_QUERYINTERFACE]
test eax,eax
jnz lbl_DxError
invoke WriteLog,offset szOK

;7.1. Fill DDSURFACEDESC2 for 16-bit Z-buffer
mov SurfDesc_dwFlags,1007h ;DDSD_CAPS | DDSD_HEIGHT | DDSD_WIDTH | DDSD_PIXELFORMAT
lea eax,SurfDesc_ddsCaps
mov dword ptr[eax],24000h ;DDSCAPS_ZBUFFER | DDSCAPS_VIDEOMEMORY
lea eax,SurfDesc_ddpfPixelFormat
mov dword ptr[eax+00h],20h ;ddpf.dwSize = sizeof(DDPIXELFORMAT) = 32
mov dword ptr[eax+04h],400h ;ddpf.dwFlags = DDPF_ZBUFFER
mov dword ptr[eax+08h],0 ;ddpf.dwFourCC = 0
mov dword ptr[eax+0Ch],10h ;ddpf.dwZBufferBitDepth = 16
mov dword ptr[eax+10h],0 ;ddpf.dwStencilBitDepth = 0
mov dword ptr[eax+14h],0FFFFh ;ddpf.dwZBitMask = 0x0000FFFF
mov dword ptr[eax+18h],0 ;ddpf.dwStencilBitMask = 0
mov dword ptr[eax+1Ch],0 ;ddpf.dwLuminanceAlphaBitMask = 0

;7.2. gpDD7->CreateSurface(&gpSurfDesc, &gpDDSZBuffer, NULL)
invoke WriteLog,offset szCreateSurfaceZ
push 0
push offset gpDDSZBuffer
lea ecx,SurfDesc
push ecx
mov eax,gpDD7
push eax
mov eax,dword ptr[eax]
call dword ptr[eax+OFFSET_DD7_CREATESURFACE]
test eax,eax
jnz lbl_DxError
invoke WriteLog,offset szOK

;7.3. gpDDSBack->AddAttachedSurface(gpDDSZBuffer)
invoke WriteLog,offset szAddAttachedSurface
push gpDDSZBuffer
mov eax,gpDDSBack
push eax
mov eax,dword ptr[eax]
call dword ptr[eax+OFFSET_DDS7_ADDATTACHEDSURFACE]
test eax,eax
jnz lbl_DxError
invoke WriteLog,offset szOK

;8. gpD3D7->CreateDevice(IID_IDirect3DHALDevice, gpDDSBack, &gpD3DDev7)
invoke WriteLog,offset szCreateDevice
push offset gpD3DDev7
push gpDDSBack
push offset IID_IDirect3DHALDevice
mov eax,gpD3D7
push eax
mov eax,dword ptr[eax]
call dword ptr[eax+OFFSET_D3D7_CREATEDEVICE]
test eax,eax
jnz lbl_DxError
invoke WriteLog,offset szOK

;9. Basic Render States
call RenderStates

;10. Lighting
call SetLight

;11. Load the Default Projection, Camera and Object Matrices
call GetDefaults

;12. Basic render states
call ResetScene

;Success
xor eax,eax
ret

lbl_DxError:
call SpellDxError
mov eax,-1
ret

lbl_WinError:
call SpellWinError
mov eax,-1
ret

InitDX endp


