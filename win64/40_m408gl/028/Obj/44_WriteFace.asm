;---------------------------------------------------------------------
; WriteFace
;---------------------------------------------------------------------
; Purpose:
;   Emit ONE triangle (3 vertices) into the interleaved VNC buffer
;   and its three indices into the supplied index buffer.
;
; Input:
;   rcx = face-record read pointer (gpBuffer_f + faceIndex*SIZE_FACE)
;         READ-ONLY -- must be identical on return.
;   rdx = material-record pointer (gpBuffer_newmtl + matIndex*SIZE)
;         READ-ONLY.
;   rsi = index-out pointer (rsiOpaque or rsiTransparent)
;   rdi = VNC write pointer  (gpInterleavedVNC + vertex*STRIDE)
;
; Output (registers):
;   rsi = advanced by 3*4 = 12 bytes (three dword indices)
;   rdi = advanced by 3*STRIDE = 3*128 = 384 bytes (three vertices)
;
; Side effects (globals):
;   gnCurrentVertex += 3
;
; CURSOR-CARRYING CONTRACT:
;   rsi and rdi are OUTPUTS, not inputs. This proc MUST NOT use
;   PROLOG_PUSH/EPILOG_POP, because that would restore rsi/rdi to
;   their entry values and discard the advances. It uses PROLOG
;   (rbp/rsp only), so the advances propagate to the caller.
;
;   Callers (BuildGeometry) rely on:
;     - rsi advance = +12 bytes;
;     - rdi advance = +3*STRIDE bytes.
;   If you change STRIDE or the number of vertices per face, update
;   the caller's bookkeeping (gnIndexCount*, index-count-per-face,
;   VNC size in SetVBO) at the same time.
;
; Preserves:
;   rcx  (read-only input; not modified).
;   rbp, rsp.
;   rsi, rdi are DELIBERATELY NOT preserved -- they are outputs.
;
; Clobbers:
;   rax, rbx, r9, xmm2, xmm3, xmm4, xmm5, xmm6, xmm7.
;
; NOTE:
;   rbx is clobbered and not saved. This is safe only because the
;   current caller (BuildGeometry) does not hold rbx across the call.
;   If you add rbx-based state to BuildGeometry's loop, save/restore
;   rbx here (push rbx / pop rbx) or switch the caller to use a
;   different register.
;---------------------------------------------------------------------

WriteFace proc
PROLOG 100h

xor rbx,rbx ;group offset 0,12,24,...

lbl_GroupLoop:
;v -> position
movsxd rax,dword ptr[rbx+rcx+0] ;Read the current index
imul rax,rax,12 ;sizeof(vec3)
add rax,gpBuffer_v
mov r9d,dword ptr [rax+0]
mov dword ptr [rdi+00h],r9d
mov r9d,dword ptr [rax+4]
mov dword ptr [rdi+04h],r9d
mov r9d,dword ptr [rax+8]
mov dword ptr [rdi+08h],r9d
mov dword ptr [rdi+0Ch],3F800000h ; w = 1.0

;vn -> normal
movsxd rax,dword ptr[rbx+rcx+8] ;Read the current index
imul rax,rax,12 ;sizeof(vec3)
add rax,gpBuffer_vn
mov r9d,dword ptr [rax+0]
mov dword ptr [rdi+10h],r9d
mov r9d,dword ptr [rax+4]
mov dword ptr [rdi+14h],r9d
mov r9d,dword ptr [rax+8]
mov dword ptr [rdi+18h],r9d
mov dword ptr [rdi+1Ch],0

;Kd (vec4) - diffuse Color with Aplha
movups xmm2,xmmword ptr [rdx + OFFSET_KD]
movups xmmword ptr[rdi+20h],xmm2

;Ks (vec4) — direct copy from CPU struct
movups xmm3,xmmword ptr [rdx + OFFSET_KS]
movups xmmword ptr [rdi+30h],xmm3

;Ka (vec4)
movups xmm4,xmmword ptr [rdx + OFFSET_KA]
movups xmmword ptr [rdi+40h],xmm4

;Ke (vec4)
movups xmm5,xmmword ptr [rdx + OFFSET_KE]
movups xmmword ptr [rdi+50h],xmm5

;Ns,Ni,Tr,Pr — 4 contiguous floats
movups xmm6,xmmword ptr [rdx + OFFSET_NS]
movups xmmword ptr [rdi+60h],xmm6

;Pm,Pc,Pcr,illum — 4 contiguous 4-byte slots (illum as raw DWORD bits)
movups xmm7,xmmword ptr [rdx + OFFSET_PM]
movups xmmword ptr [rdi+70h],xmm7

;Advance the Current Vertex
mov eax,gnCurrentVertex
mov dword ptr[rsi],eax
add rsi,4 ;sizeof(face_index)
inc gnCurrentVertex

;Advance the cursor
add rdi,STRIDE
add rbx,12 ;sizeof(vec3)
cmp rbx,SIZE_FACE
jl lbl_GroupLoop

;jmp lbl_End

lbl_End:
EPILOG
WriteFace endp


