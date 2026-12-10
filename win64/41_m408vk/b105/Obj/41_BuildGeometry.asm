BuildGeometry proc
PROLOG_PUSH 100h

;gnTotalIndices = gnCurrent_f * 3 (triangles)
mov eax,gnCurrent_f
imul eax,eax,3
mov gnTotalIndices,eax

;allocate gpIndices
mov rcx,ghProcessHeap
mov rdx,8
xor r8,r8
mov r8d,gnTotalIndices
shl r8,2 ;size = gnTotalIndices * 4 bytes
call HeapAlloc
test rax,rax
jz lbl_Error
mov gpIndices,rax

;allocate gpVertices
mov rcx,ghProcessHeap
mov rdx,8
xor r8,r8
mov r8d,gnTotalIndices
imul r8,r8,STRIDE ;size = gnTotalIndices * STRIDE
call HeapAlloc
test rax,rax
jz lbl_Error
mov gpVertices,rax
;gpNormals are offsets into gpVertices
mov rax,gpVertices
add rax,12 ;sizeof(vec3)
mov gpNormals,rax

;Fill the buffers
xor rbx,rbx ;face_index
xor r14,r14 ;combined vertex count (= index)
mov rdi,gpVertices ;Vertex write pointer
mov rsi,gpIndices ;Index write pointer

lbl_FaceLoop:
cmp ebx,gnCurrent_f
jge lbl_Done

mov gnCurrentFaceIndex,ebx
call GetFaceMaterial ;eax = material index
cmp eax,gnCount_newmtl
jb @f
xor eax,eax ;Default on error
@@:
imul rax,rax,SIZE_NEWMTL_METADATA
mov r15,gpBuffer_newmtl
add r15,rax ;r15 = material record base

;rdx = gpBuffer_f + face_index * sizeof(face)
mov rax,rbx
imul rax,rax,36 ;((xv,yv,zv), (xvt,yvt,zvt), (xvn,yvn,zvn)) * 4 bytes
mov rdx,gpBuffer_f
add rdx,rax

xor rcx,rcx ;group offset
lbl_GroupLoop:

;v -> aPos
movsxd rax,dword ptr[rdx+rcx+0]
imul rax,rax,12 ;sizeof(vec3)
add rax,gpBuffer_v
mov r11d,dword ptr[rax+0]
mov dword ptr[rdi+00h],r11d
mov r11d,dword ptr[rax+4]
mov dword ptr[rdi+04h],r11d
mov r11d,dword ptr[rax+8]
mov dword ptr[rdi+08h],r11d
mov dword ptr[rdi+0Ch],3F800000h ;1.0

;vn -> aNormal
movsxd rax,dword ptr[rdx+rcx+8]
imul rax,rax,12 ;sizeof(vec3)
add rax,gpBuffer_vn
mov r11d,dword ptr[rax+0]
mov dword ptr[rdi+10h],r11d
mov r11d,dword ptr[rax+4]
mov dword ptr[rdi+14h],r11d
mov r11d,dword ptr[rax+8]
mov dword ptr[rdi+18h],r11d
mov dword ptr[rdi+1Ch],0

;aDiffuse = vec4(Kd.xyz, d) at [0x20]
mov eax,[r15+OFFSET_KD+0]
mov [rdi+20h],eax
mov eax,[r15+OFFSET_KD+4]
mov [rdi+24h],eax
mov eax,[r15+OFFSET_KD+8]
mov [rdi+28h],eax
mov eax,[r15+OFFSET_D]
mov [rdi+2Ch],eax

;aSpecular = vec4(Ks.xyz, 1.0) at [0x30]
mov eax,[r15+OFFSET_KS+0]
mov [rdi+30h],eax
mov eax,[r15+OFFSET_KS+4]
mov [rdi+34h],eax
mov eax,[r15+OFFSET_KS+8]
mov [rdi+38h],eax
mov dword ptr[rdi+3Ch],3F800000h

;aAmbient = vec4(Ka.xyz, 1.0) at [0x40]
mov eax,[r15+OFFSET_KA+0]
mov [rdi+40h],eax
mov eax,[r15+OFFSET_KA+4]
mov [rdi+44h],eax
mov eax,[r15+OFFSET_KA+8]
mov [rdi+48h],eax
mov dword ptr[rdi+4Ch],3F800000h

;aEmissive = vec4(Ke.xyz, 1.0) at [0x50]
mov eax,[r15+OFFSET_KE+0]
mov [rdi+50h],eax
mov eax,[r15+OFFSET_KE+4]
mov [rdi+54h],eax
mov eax,[r15+OFFSET_KE+8]
mov [rdi+58h],eax
mov dword ptr[rdi+5Ch],3F800000h

;aProps0 = vec4(Ns, Ni, Tr, Pr) at [0x60]
mov eax,[r15+OFFSET_NS]
mov [rdi+60h],eax
mov eax,[r15+OFFSET_NI]
mov [rdi+64h],eax
mov eax,[r15+OFFSET_TR]
mov [rdi+68h],eax
mov eax,[r15+OFFSET_PR]
mov [rdi+6Ch],eax

;aProps1 = vec4(Pm, Pc, Pcr, float(illum)) at [0x70]
mov eax,[r15+OFFSET_PM]
mov [rdi+70h],eax
mov eax,[r15+OFFSET_PC]
mov [rdi+74h],eax
mov eax,[r15+OFFSET_PCR]
mov [rdi+78h],eax
cvtsi2ss xmm0,dword ptr[r15+OFFSET_ILLUM]  ;int -> float
movss dword ptr[rdi+7Ch],xmm0

;Advance the index
mov dword ptr[rsi],r14d
add rsi,4 ;sizeof(face_index)

;Advance the cursor
add rdi,STRIDE
inc r14 ;combined vertex count (= index)
add rcx,12 ;sizeof(vec3)
cmp rcx,36 ;sizeof(face)
jl lbl_GroupLoop

inc rbx
jmp lbl_FaceLoop

lbl_Done:
mov gnTotalIndices,r14d
mov rax,1
jmp lbl_End


lbl_Error:
call SpellError
xor rax,rax
;jmp lbl_End

lbl_End:
EPILOG_POP
BuildGeometry endp


