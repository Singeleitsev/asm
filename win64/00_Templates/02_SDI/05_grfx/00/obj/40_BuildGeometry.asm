BuildGeometry proc
LOCAL nCurrentFaceIndex:DWORD, nCurrentVertex:DWORD

PROLOG 100h

;gnTotalIndices = gnCurrent_f * 3 (triangles)
mov eax,gnCurrent_f
imul eax,eax,3
mov gnTotalIndices,eax

;allocate gpIndices: gnTotalIndices * 2 bytes
mov rcx,ghProcessHeap
mov rdx,8 ;HEAP_ZERO_MEMORY
xor r8,r8
mov r8d,gnTotalIndices
shl r8,2 ;* 4 bytes
call HeapAlloc
test rax,rax
jz lbl_WinError
mov gpIndices,rax

;allocate gpVertices: gnTotalIndices * STRIDE
mov rcx,ghProcessHeap
mov rdx,8 ;HEAP_ZERO_MEMORY
xor r8,r8
mov r8d,gnTotalIndices
imul r8d,r8d,STRIDE
call HeapAlloc
test rax,rax
jz lbl_WinError
mov gpVertices,rax

;gpNormals points to the first normal inside gpVertices (+12)
mov rax,gpVertices
add rax,12
mov gpNormals,rax

;Fill the interleaved VN buffer (FVF = D3DFVF_XYZ | D3DFVF_NORMAL)
mov nCurrentFaceIndex,0
mov rbx,gpBuffer_f ;current face address
mov nCurrentVertex,0
mov rdi,gpVertices ;VNC write pointer
mov rsi,gpIndices ;index write pointer

lbl_FaceLoop:
mov eax,nCurrentFaceIndex
cmp eax,gnCurrent_f
jge lbl_Done

xor rcx,rcx ;vertex slot offset inside face: 0, 12, 24
lbl_GroupLoop:

;v -> position (offset +0..+8)
xor rax,rax
mov eax,[rbx+rcx+0] ;Read the current pos index
imul eax,eax,12 ;sizeof(vec3)
add rax,gpBuffer_v
xor rdx,rdx
mov edx,[rax+0] ;Write the current pos coord
mov [rdi+0],edx
mov edx,[rax+4]
mov [rdi+4],edx
mov edx,[rax+8]
mov [rdi+8],edx

;vn -> normal (offset +12..+20)
xor rax,rax
mov eax,[rbx+rcx+8] ;Read the current norm index
imul eax,eax,12 ;sizeof(vec3)
add rax,gpBuffer_vn
mov edx,[rax+0] ;Write the current norm coord
mov [rdi+12],edx
mov edx,[rax+4]
mov [rdi+16],edx
mov edx,[rax+8]
mov [rdi+20],edx

;Advance the Vertex and Indec Counters
mov eax,nCurrentVertex
mov dword ptr[rsi],eax ;gpIndices
add rsi,4
inc nCurrentVertex

;Advance the cursor
add rdi,STRIDE
add rcx,12 ;sizeof(vec3)
cmp rcx,36 ;sizeof(face)
jl lbl_GroupLoop

;Advance the Current Face Index and Address
inc nCurrentFaceIndex
add rbx,36 ;sizeof(face)
jmp lbl_FaceLoop

lbl_Done:
mov eax,nCurrentVertex
mov gnTotalIndices,eax ;Update the global Counter
mov rax,1
jmp lbl_End

lbl_WinError:
call SpellWinError
xor rax,rax

lbl_End:
EPILOG
BuildGeometry endp


