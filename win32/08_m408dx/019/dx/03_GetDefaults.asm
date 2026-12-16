GetDefaults proc

;1. Default Projection Matrix is hardcoded in .data segment
push offset mtxProjectionDefault
push 3 ;D3D7Types.h - D3DTRANSFORMSTATETYPE - D3DTRANSFORMSTATE_PROJECTION
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETTRANSFORM]

;1.2. Default Model Matrix is hardcoded in .data segment
;Reloaded each frame

;1.3. Default Object Matrix is hardcoded in .data segment
;Reloaded each frame

;2.1. Set the Flag to Make the Esc Key Work by the Rule:
;First Esc Hit - Set the Entire Scene to the Default Position
;Second Esc Hit - Close the Window
mov isInitialPosition,1

;2.2. Set the Flag to ReDraw the Scene
mov isRefreshed,0

lbl_End:
ret
GetDefaults endp


