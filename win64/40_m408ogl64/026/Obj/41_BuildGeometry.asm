;-------------
;BuildGeometry
;-------------
;Purpose:
;Convert the parsed face/vertex/normal/material data into two
;GPU-ready buffers:
;- gpInterleavedVNC : interleaved VNC vertex stream
;(STRIDE bytes per vertex, 3 vertices/face)
;- gpIndicesOpaque : index list for the opaque pass
;- gpIndicesTransparent : index list for the transparent pass
;
;Input (globals):
;gnCurrent_f number of parsed faces
;gnIndicesOpaque opaque index count (from Separator, x3)
;gnIndicesTransparent transparent index count (from Separator, x3)
;gpBuffer_f raw face records
;gpBuffer_v, gpBuffer_vn raw vertex / normal coordinate arrays
;gpBuffer_newmtl material metadata
;gpMaterialMap, gpBuffer_usemtl, gpBuffer_s
;
;Output (globals):
;gpInterleavedVNC heap buffer, gnCurrentVertex*STRIDE bytes
;gpIndicesOpaque heap buffer, gnIndexCountOpaque*4 bytes
;gpIndicesTransparent heap buffer, gnIndexCountTransparent*4 bytes
;gnTotalIndices = gnCurrentVertex (= gnCurrent_f*3 on success)
;gnCurrentVertex = gnCurrent_f*3
;gnIndexCountOpaque = number of opaque indices written
;gnIndexCountTransparent = number of transparent indices written
;rsiOpaque, rsiTransparent = end-of-buffer pointers (diagnostic)
;eax (return) = 1 on success, 0 on error
;
;CURSOR-CARRYING CONTRACT (see project header):
;Three live cursors are carried across calls to GetFaceMaterial
;and WriteFace:
;
;rcx = gpBuffer_f + faceIndex*SIZE_FACE (READ-ONLY here)
;rdi = gpInterleavedVNC + vertex*STRIDE (ADVANCED by WriteFace)
;rsi = rsiOpaque / rsiTransparent (ADVANCED by WriteFace,
;saved to a global after
;each call)
;
;Therefore:
;- GetFaceMaterial MUST NOT write rcx or rdi.
;- WriteFace MUST NOT write rcx, MUST advance rdi and rsi,
;and MUST NOT use PROLOG_PUSH/EPILOG_POP.
;See the project header for the full rationale.
;
;Error handling:
;If any HeapAlloc fails, returns eax=0. Previously allocated
;buffers are NOT freed (process-lifetime leak;acceptable for
;a one-shot OBJ loader, but note it).
;
;Notes:
;- The final `mov gnTotalIndices, gnCurrentVertex` is an
;internal consistency assertion: on a correct run it equals
;gnCurrent_f*3 (set at the top of the proc). If WriteFace is
;ever skipped for a face, this line silently shrinks the VNC
;upload size in SetVBO rather than over-reading. Keep this in
;mind if you ever modify the loop.
;- Index counts are incremented by 3 per face, matching the
;3-vertex WriteFace loop.
;---------------------------------------------------------------------

BuildGeometry proc
PROLOG 100h

;gnTotalIndices = gnCurrent_f * 3 (triangles)
mov eax,gnCurrent_f
imul eax,eax,3
mov gnTotalIndices,eax

;Allocate gpInterleavedVNC: gnTotalIndices * STRIDE
mov rcx,ghProcessHeap
mov rdx,8
xor r8,r8
mov r8d,gnTotalIndices
imul r8,r8,STRIDE
call HeapAlloc
test rax,rax
jz lbl_Error
mov gpInterleavedVNC,rax

;Allocate gpIndicesOpaque: gnTotalIndices * sizeof(face_index)
mov rcx,ghProcessHeap
mov rdx,8
xor r8,r8
mov r8d,gnIndicesOpaque
shl r8,2 ;* 4 bytes
call HeapAlloc
test rax,rax
jz lbl_Error
mov gpIndicesOpaque,rax

;Allocate gpIndicesTransparent: gnTotalIndices * sizeof(face_index)
mov rcx,ghProcessHeap
mov rdx,8
xor r8,r8
mov r8d,gnIndicesTransparent
shl r8,2 ;* 4 bytes
call HeapAlloc
test rax,rax
jz lbl_Error
mov gpIndicesTransparent,rax

;Fill the buffers
mov gnCurrentFaceIndex,0
mov gnCurrentVertex,0
mov gnIndexCountOpaque,0
mov gnIndexCountTransparent,0
mov rcx,gpBuffer_f ;rcx = Current face address (to read from)
mov rax,gpIndicesOpaque
mov rsiOpaque,rax
mov rax,gpIndicesTransparent
mov rsiTransparent,rax
mov rdi,gpInterleavedVNC ;VNC write pointer

lbl_NextFace:
mov eax,gnCurrentFaceIndex
cmp eax,gnCurrent_f
jge lbl_Done

;Color = Kd
call GetFaceMaterial ;eax = material index
cmp eax,gnCount_newmtl
jb lbl_HaveMat
xor rax,rax ;Fall back to Default
lbl_HaveMat:
imul rax,rax,SIZE_NEWMTL_METADATA
mov rdx,gpBuffer_newmtl
add rdx,rax ;rdx = Current material address (to read from)

;Get Alpha to xmm0[0]
movss xmm0,dword ptr[rdx + OFFSET_KD + 12] ;Alpha
comiss xmm0,f32_posOne
jb lbl_TransparentFace
;Opaque
mov rsi,rsiOpaque
call WriteFace
add gnIndexCountOpaque,3
mov rsiOpaque,rsi
jmp lbl_FaceDone

lbl_TransparentFace:
mov rsi,rsiTransparent
call WriteFace
add gnIndexCountTransparent,3
mov rsiTransparent,rsi

lbl_FaceDone:
;Advance the Current Face Index and Address
inc gnCurrentFaceIndex
add rcx,SIZE_FACE
jmp lbl_NextFace

lbl_Done:
mov eax,gnCurrentVertex
mov gnTotalIndices,eax ;Update the global Counter
mov rax,1
jmp lbl_End

lbl_Error:
call SpellError
xor rax,rax
;jmp lbl_End

lbl_End:
EPILOG
BuildGeometry endp


