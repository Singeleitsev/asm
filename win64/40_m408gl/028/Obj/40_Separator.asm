;---------------------------------------------------------------------
; Separator
;---------------------------------------------------------------------
; Purpose:
;   Pass over every parsed face and classify it as opaque or
;   transparent based on the alpha channel of the face's material
;   diffuse color (Kd.a). Produces index counts, NOT face counts,
;   so that BuildGeometry can size and fill its index buffers
;   without a second classification pass.
;
; Input (globals):
;   gnCurrent_f             number of parsed faces
;   gpBuffer_f              raw face records (SIZE_FACE bytes each)
;   gpBuffer_newmtl         material metadata
;   gnCount_newmtl          number of material records
;   gpBuffer_usemtl         usemtl records
;   gpBuffer_s              smoothing-group records
;   gpMaterialMap           usemtl -> material index map
;
; Output (globals):
;   gnTotalIndices          = gnCurrent_f * 3   (max possible indices)
;   gnIndicesOpaque         = number of OPAQUE     indices (multiple of 3)
;   gnIndicesTransparent    = number of TRANSPARENT indices (multiple of 3)
;   gnCurrentFaceIndex      = gnCurrent_f   (left advanced)
;   eax (return)            = 1
;
; Notes:
;   - Classification rule: comiss Kd.a, 1.0 ; jb -> transparent.
;     NaN Kd.a is therefore classified TRANSPARENT (unordered -> CF=1).
;   - gnIndicesOpaque / gnIndicesTransparent hold INDEX counts
;     (3 per face), matching their names and the allocation in
;     BuildGeometry. Do not change them to face counts without also
;     changing BuildGeometry.
;   - Does NOT touch rcx, rsi, rdi. It is safe to call with those
;     live if you must, but there is no guarantee in the future.
;---------------------------------------------------------------------

Separator proc
PROLOG 100h

;gnTotalIndices = gnCurrent_f * 3 (triangles)
mov eax,gnCurrent_f
imul eax,eax,3
mov gnTotalIndices,eax

;Fill the buffers
mov gnCurrentFaceIndex,0
mov gnIndicesOpaque,0
mov gnIndicesTransparent,0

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

; Opaque: one face = three indices
add gnIndicesOpaque,3
jmp lbl_FaceDone

; Transparent: one face = three indices
lbl_TransparentFace:
add gnIndicesTransparent,3

lbl_FaceDone:
;Advance the Current Face Index and Address
inc gnCurrentFaceIndex
jmp lbl_NextFace

lbl_Done:
mov rax,1
jmp lbl_End

lbl_Error:
call SpellError
xor rax,rax
;jmp lbl_End

lbl_End:
EPILOG
Separator endp


