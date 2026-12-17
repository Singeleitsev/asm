;inlined by ogl\80_DrawScene.asm

mov nPass,0

lbl_PassLoop:
cmp nPass,1
jl lbl_SetupOpaquePass ;Case 0
jg lbl_EndScene ;Case 2 or more
jmp lbl_SetupTransparentPass ;Case 1

;Pass 0 - Render Opaque Materials
lbl_SetupOpaquePass:

push 0 ;FALSE
push 27 ;D3DRS_ALPHABLENDENABLE
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETRENDERSTATE]

push 1 ;TRUE
push 14 ;D3DRS_ZWRITEENABLE
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETRENDERSTATE]
jmp lbl_StartBatchLoop

;Pass 1 - Render Transparent Materials
lbl_SetupTransparentPass:

push 1 ;TRUE
push 27 ;D3DRS_ALPHABLENDENABLE
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETRENDERSTATE]

push 0 ;FALSE
push 14 ;D3DRS_ZWRITEENABLE
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETRENDERSTATE]
jmp lbl_StartBatchLoop

;Batch Loop
include 82_DrawPrimitives.asm

lbl_NextPass:
inc nPass
jmp lbl_PassLoop


