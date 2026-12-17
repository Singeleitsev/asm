;inlined by ogl\81_Separator.asm

lbl_StartBatchLoop:
mov nUsemtl,0

lbl_UsemtlLoop:
mov eax,nUsemtl
cmp eax,gnCurrent_usemtl
jge lbl_NextPass

;Resolve material pointer first to check opacity (OFFSET_D)
mov edx,gpMaterialMap
mov eax,[edx+eax*4]
imul eax,eax,SIZE_NEWMTL_METADATA
add eax,gpBuffer_newmtl

;Check d < 1.0 (3F800000h for positive IEEE 754 floats)
mov ecx,[eax+OFFSET_D]
cmp nPass,0
jne lbl_CheckTransparent

;Pass 0 (Opaque): skip if d < 1.0
cmp ecx,3F800000h ;1.0
jb lbl_NextUsemtl
jmp lbl_ProcessBatch

lbl_CheckTransparent:
;Pass 1 (Transparent): skip if d >= 1.0 (or d <= 0.0)
cmp ecx,3F800000h
jae lbl_NextUsemtl
test ecx,ecx
jle lbl_NextUsemtl

lbl_ProcessBatch:
;Save material pointer in ebx across smoothing calculations
mov ebx,eax

;Read smoothing range for this usemtl
mov eax,nUsemtl
imul eax,eax,SIZE_USEMTL_METADATA
add eax,gpBuffer_usemtl
mov ecx,[eax+OFFSET_USEMTL_FIRST_SMOOTHING_INDEX]
mov edx,[eax+OFFSET_USEMTL_LAST_SMOOTHING_INDEX]
cmp ecx,edx
jg lbl_NextUsemtl
mov nFirstSmooth,ecx
mov nLastSmooth,edx

;Resolve face range from first and last smoothing group
mov eax,nFirstSmooth
imul eax,eax,SIZE_SMOOTHING_METADATA
add eax,gpBuffer_s
mov ecx,[eax+OFFSET_SMOOTHING_FIRST_FACE_INDEX]
mov nFirstFace,ecx

mov eax,nLastSmooth
imul eax,eax,SIZE_SMOOTHING_METADATA
add eax,gpBuffer_s
mov edx,[eax+OFFSET_SMOOTHING_LAST_FACE_INDEX]
cmp ecx,edx
jg lbl_NextUsemtl
mov nLastFace,edx

;pVertStart = gpVertices + nFirstFace * 3 * STRIDE
mov eax,nFirstFace
imul eax,eax,3
imul eax,eax,STRIDE
add eax,gpVertices
mov pVertStart,eax

;nVertCount = (nLastFace - nFirstFace + 1) * 3
mov eax,nLastFace
sub eax,nFirstFace
inc eax
imul eax,eax,3
mov nVertCount,eax

;Fill gD3DMat7 from material pointer (ebx)
lea edi,gD3DMat7
;Kd -> Diffuse (RGB) + d -> Alpha
mov ecx,[ebx+OFFSET_KD+0]
mov [edi+00h],ecx
mov ecx,[ebx+OFFSET_KD+4]
mov [edi+04h],ecx
mov ecx,[ebx+OFFSET_KD+8]
mov [edi+08h],ecx
mov ecx,[ebx+OFFSET_D]
mov [edi+0Ch],ecx ;Alpha = d from .mtl

;Ka -> Ambient
mov ecx,[ebx+OFFSET_KA+0]
mov [edi+10h],ecx
mov ecx,[ebx+OFFSET_KA+4]
mov [edi+14h],ecx
mov ecx,[ebx+OFFSET_KA+8]
mov [edi+18h],ecx
mov dword ptr [edi+1Ch],3F800000h ;1.0

;Ks -> Specular
mov ecx,[ebx+OFFSET_KS+0]
mov [edi+20h],ecx
mov ecx,[ebx+OFFSET_KS+4]
mov [edi+24h],ecx
mov ecx,[ebx+OFFSET_KS+8]
mov [edi+28h],ecx
mov dword ptr [edi+2Ch],3F800000h ;1.0

;Ke -> Emissive
mov ecx,[ebx+OFFSET_KE+0]
mov [edi+30h],ecx
mov ecx,[ebx+OFFSET_KE+4]
mov [edi+34h],ecx
mov ecx,[ebx+OFFSET_KE+8]
mov [edi+38h],ecx
mov dword ptr [edi+3Ch],3F800000h ;1.0

;Ns -> Power
mov ecx,[ebx+OFFSET_NS]
mov [edi+40h],ecx

push offset gD3DMat7
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_SETMATERIAL]

;DrawPrimitive(D3DPT_TRIANGLELIST, D3DFVF_VN, pVertStart, nVertCount, 0)
push 0 ;dwFlags
push nVertCount ;dwVertexCount
push pVertStart ;lpvVertices
push 12h ;dwVertexTypeDesc = D3DFVF_XYZ | D3DFVF_NORMAL
push 4 ;D3DPT_TRIANGLELIST ;dptPrimitiveType
mov eax,gpD3DDev7
push eax
mov eax,[eax]
call dword ptr [eax+OFFSET_DEV7_DRAWPRIMITIVE]

lbl_NextUsemtl:
inc nUsemtl
jmp lbl_UsemtlLoop


