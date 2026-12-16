CloseDX proc hWnd:DWORD

;1. IDirect3DDevice7
mov eax,gpD3DDev7
test eax,eax
jz @f
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_RELEASE]
mov gpD3DDev7,0

@@:
;2. Z-Buffer Surface
mov eax,gpDDSZBuffer
test eax,eax
jz @f
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DDS7_RELEASE]
mov gpDDSZBuffer,0

@@:
;3. IDirect3D7
mov eax,gpD3D7
test eax,eax
jz @f
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_D3D7_RELEASE]
mov gpD3D7,0

@@:
;4. IDirectDrawClipper
mov eax,gpClipper
test eax,eax
jz @f
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DDC7_RELEASE]
mov gpClipper,0

@@:
;5. Back Buffer Surface
mov eax,gpDDSBack
test eax,eax
jz @f
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DDS7_RELEASE]
mov gpDDSBack,0

@@:
;6. Primary Surface
mov eax,gpDDSPrimary
test eax,eax
jz @f
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DDS7_RELEASE]
mov gpDDSPrimary,0

@@:
;7. IDirectDraw7
mov eax,gpDD7
test eax,eax
jz lbl_End
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DD7_RELEASE]
mov gpDD7,0

@@:
lbl_End:
ret
CloseDX endp

