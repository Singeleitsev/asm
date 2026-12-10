;-----------------------------------------------------------
;createVBO - Create Vertex Buffer Object with full materials
;Input: gpObjCombined (vertices),gpObjIndices (indices)
;gpDataMaterials (material properties)
;gnMtlGroupCount (number of material groups)
;Output: gpDeviceVertexBuffer,gpDeviceIndexBuffer
;gpMaterialUBO (material uniform buffer)
;---------------------------------------
createVBO proc
PROLOG 100h

;1. Calculate buffer sizes
xor rax,rax
mov eax,gnCurrentVertex
imul rax,STRIDE
mov gnVertexSize,rax

xor rcx,rcx
mov ecx,gnIndexCountOpaque
add ecx,gnIndexCountTransparent
shl rcx,2 ;*4 bytes for UINT32
mov gnIndexSize,rcx

;2. Create staging vertex buffer
call createStagingVertexBuffer
cmp rax,1
jne lbl_Error

;3. Create device vertex buffer
call createDeviceVertexBuffer
cmp rax,1
jne lbl_Error

;4. Create staging index buffer
call createStagingIndexBuffer
cmp rax,1
jne lbl_Error

;5. Create device index buffer
call createDeviceIndexBuffer
cmp rax,1
jne lbl_Error

;6. Transfer data
call transferBufferData
cmp rax,1
jne lbl_Error


lbl_Success:
LOG_TEXT szLogModelBuffersOK
mov rax,1
jmp lbl_End

lbl_Error:
xor rax,rax

lbl_End:
EPILOG
createVBO endp


;-----------------------------------
;destroyVBO - Clean up VBO resources
;-----------------------------------
destroyVBO proc
PROLOG 100h

;Destroy staging buffers
call destroyStagingBuffers

;Destroy device vertex buffer
cmp gpDeviceVertexBuffer,0
je @f
mov rcx,ghVkLogicalDevice
mov rdx,gpDeviceVertexBuffer
xor r8,r8
call vkDestroyBuffer
mov gpDeviceVertexBuffer,0

@@:
;Free device vertex memory
cmp gpDeviceVertexBufferMem,0
je @f
mov rcx,ghVkLogicalDevice
mov rdx,gpDeviceVertexBufferMem
xor r8,r8
call vkFreeMemory
mov gpDeviceVertexBufferMem,0

@@:
;Destroy device index buffer
cmp gpDeviceIndexBuffer,0
je @f
mov rcx,ghVkLogicalDevice
mov rdx,gpDeviceIndexBuffer
xor r8,r8
call vkDestroyBuffer
mov gpDeviceIndexBuffer,0

@@:
;Free device index memory
cmp gpDeviceIndexBufferMem,0
je @f
mov rcx,ghVkLogicalDevice
mov rdx,gpDeviceIndexBufferMem
xor r8,r8
call vkFreeMemory
mov gpDeviceIndexBufferMem,0

@@:
;Free CPU VNC buffer
cmp gpInterleavedVNC,0
je @f
call GetProcessHeap
test rax,rax
jz @f
mov rcx,rax
xor rdx,rdx
mov r8,gpInterleavedVNC
call HeapFree
mov gpInterleavedVNC,0

@@:
;Free CPU opaque index buffer
cmp gpIndicesOpaque,0
je @f
call GetProcessHeap
test rax,rax
jz @f
mov rcx,rax
xor rdx,rdx
mov r8,gpIndicesOpaque
call HeapFree
mov gpIndicesOpaque,0

@@:
;Free CPU transparent index buffer
cmp gpIndicesTransparent,0
je @f
call GetProcessHeap
test rax,rax
jz @f
mov rcx,rax
xor rdx,rdx
mov r8,gpIndicesTransparent
call HeapFree
mov gpIndicesTransparent,0

@@:
LOG_TEXT szLogModelBuffersOK

lbl_End:
EPILOG
destroyVBO endp


