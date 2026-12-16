DrawScene proc
LOCAL nUsemtl:DWORD, nFirstSmooth:DWORD, nLastSmooth:DWORD
LOCAL nFirstFace:DWORD, nLastFace:DWORD, nVertCount:DWORD, pVertStart:DWORD
LOCAL nPass:DWORD

;1. Clear back buffer + Z-buffer
push 0 ;dwStencil = 0
push 3F800000h ;dvZ = 1.0f
push 007F7F7Fh ;dwColor (XRGB)
push 3 ;D3DCLEAR_TARGET | D3DCLEAR_ZBUFFER
push 0 ;lpRects = NULL
push 0 ;dwCount = 0
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_CLEAR]
test eax,eax
jnz lbl_DxError

;2. BeginScene
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_BEGINSCENE]
test eax,eax
jnz lbl_DxError

;3. Transforms

;3.1. World
push offset mtxObjectVolatile
push 1 ;D3DTypes.h - D3DTRANSFORMSTATETYPE - 3DTRANSFORMSTATE_WORLD
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETTRANSFORM]

;3.2. View
push offset mtxCameraVolatile
push 2 ;D3DTypes.h - D3DTRANSFORMSTATETYPE - D3DTRANSFORMSTATE_VIEW
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETTRANSFORM]

;3.3. Projection - Temporarily not used
;push offset mtxProjectionVolatile
;push 3 ;D3DTypes.h - D3DTRANSFORMSTATETYPE - D3DTRANSFORMSTATE_PROJECTION
;mov eax,gpD3DDev7
;push eax
;mov eax,[eax]
;call dword ptr [eax+OFFSET_DEV7_SETTRANSFORM]

;4. Draw by usemtl batches (Two-Pass: 0 = Opaque, 1 = Transparent)
include 81_Separator.asm

;5. EndScene
lbl_EndScene:
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_ENDSCENE]

;6. Present to window client area via Blt + Clipper
movaps xmm0,oword ptr [rectClient]
movaps oword ptr [rectScreen],xmm0
invoke ClientToScreen,ghWnd,addr rectScreen ;top-left
invoke ClientToScreen,ghWnd,addr rectScreen+8 ;bottom-right

push 0 ;lpDDBltFx = NULL
push 1000000h ;dwFlags = DDBLT_WAIT
push 0 ;lpSrcRect = NULL (entire back buffer)
push gpDDSBack ;lpDDSrcSurface
push offset rectScreen ;lpDestRect (screen coords)
mov eax,gpDDSPrimary
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DDS7_BLT]

lbl_Done:
;7. Update the Indicators
;7.1. Screen Frames per Second
call ComputeFPS
;7.2. Application Title
call RefreshTitle
;7.3. Get the Camera's World Position
lea ecx,mtxCameraVolatile ;fastcall
lea edx,vecCamPos
call GetGlobalOrigin
;7.4. Get the Object's World Position
lea ecx,mtxObjectVolatile ;fastcall
lea edx,vecObjPos
call GetGlobalOrigin
;7.5. Status Bar
call RefreshStatus

;8. Mark the frame as drawn
mov isRefreshed,1
jmp lbl_End

lbl_DxError:
call SpellDxError

lbl_End:
ret
DrawScene endp


