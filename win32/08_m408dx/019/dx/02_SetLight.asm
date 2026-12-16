SetLight proc

;1. Enable Lighting
push 1 ;Enable
push 137 ;D3D7Types.h - D3DRENDERSTATE_LIGHTING
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETRENDERSTATE]

;2. Global Ambient Light (softens deep shadows)
push 00404040h ;0.25, 0.25, 0.25, 0.0
push 139 ;D3DRENDERSTATE_AMBIENT
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETRENDERSTATE]

;3. Enable Specular Highlights
push 1 ;TRUE
push 29 ;D3D7Types.h - D3DRENDERSTATE_SPECULARENABLE
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETRENDERSTATE]

;4. Enable Local Viewer (accurate specular reflections for curved chrome)
push 1 ;TRUE
push 142 ;D3DRENDERSTATE_LOCALVIEWER
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETRENDERSTATE]

;5.Setup the Lights

;5.1. Key Light
push offset ltKey
push 0 ;Index = 0
mov eax, gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax + OFFSET_DEV7_SETLIGHT]

push 1 ;TRUE
push 0 ;Index = 0
mov eax, gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax + OFFSET_DEV7_LIGHTENABLE]

;5.2. Fill Light
push offset ltFill
push 1 ;Index = 1
mov eax, gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax + OFFSET_DEV7_SETLIGHT]

push 1 ;TRUE
push 1 ;Index = 1
mov eax, gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax + OFFSET_DEV7_LIGHTENABLE]

;5.3. Rim Light
push offset ltRim
push 2 ;Index = 2
mov eax, gpD3DDev7
push eax
mov eax, [eax]
call dword ptr [eax + OFFSET_DEV7_SETLIGHT]

push 1 ;TRUE
push 2 ;Index = 2
mov eax, gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax + OFFSET_DEV7_LIGHTENABLE]

ret
SetLight endp

