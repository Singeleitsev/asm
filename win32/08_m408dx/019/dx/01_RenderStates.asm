RenderStates proc

;1. Z-Buffer
push 1 ;TRUE (D3DZB_TRUE)
push 7 ;D3D7Types.h - D3DRENDERSTATE_ZENABLE
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETRENDERSTATE]

;2. Cullmode
;push 3 ;D3DCULL_CCW
push 2 ;D3DCULL_CCW because of DirectX to Wavefront OBJ Conversion
push 22 ;D3D7Types.h - D3DRENDERSTATE_CULLMODE
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETRENDERSTATE]

;3. Alpha Blend Factors

;3.1. SrcAlpha
push 5 ;D3D7Types.h - D3DBLEND_SRCALPHA
push 19 ;D3D7Types.h - D3DRENDERSTATE_SRCBLEND
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETRENDERSTATE]

;3.2. InvSrcAlpha
push 6 ;D3D7Types.h - D3DBLEND_INVSRCALPHA
push 20 ;D3D7Types.h - D3DRENDERSTATE_DESTBLEND
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETRENDERSTATE]

ret
RenderStates endp