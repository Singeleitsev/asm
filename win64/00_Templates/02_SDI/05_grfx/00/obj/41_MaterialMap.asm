;----------------------
;BuildMaterialMap
;Maps each UseMtl record to its corresponding Material index
;Input:
;gpBuffer_usemtl,gnCurrent_usemtl,
;gpBuffer_newmtl,gnCount_newmtl
;Output:
;gUsemtlToMaterial (allocated array of DWORDs)
;Each entry is the index into gpBuffer_newmtl
;--------------------------------------------

BuildMaterialMap proc
PROLOG 100h

;1. Allocate the mapping array
xor r8,r8
mov r8d,gnCurrent_usemtl
test r8,r8
jz lbl_Done
shl r8,2 ;4 bytes per index
mov rdx,8 ;HEAP_ZERO_MEMORY
mov rcx,ghProcessHeap
call HeapAlloc
test rax,rax
jz lbl_WinError
mov gpMaterialMap,rax ;Index into gpBuffer_newmtl for each usemtl

;2. Loop over every usemtl record
xor rbx,rbx ;ebx = usemtl index (outer loop)

lbl_UsemtlLoop:
cmp ebx,gnCurrent_usemtl
jge lbl_Done

;esi = pointer to this usemtl's name
xor rax,rax
mov eax,ebx
imul eax,eax,SIZE_USEMTL_METADATA
mov rsi,gpBuffer_usemtl
add rsi,rax

;3. Inner loop: compare against every newmtl record
xor rdi,rdi ;edi = material index

lbl_MaterialLoop:
cmp edi,gnCount_newmtl
jge lbl_NotFound

;edx = pointer to this material's name
mov rax,rdi
imul eax,eax,SIZE_NEWMTL_METADATA
mov rdx,gpBuffer_newmtl
add rdx,rax

;4. Compare strings (esi = usemtl name,edx = material name)
;compareStrings preserves esi and edi,
;but we must move edx to edi, so the comparison works
;then restore the material index
push rdi
mov rdi,rdx ;edi = material name for CompareStrings
call compareStrings ;returns eax = 1 if equal,0 if different
pop rdi ;restore material index
test eax,eax
jnz lbl_Match

inc rdi
jmp lbl_MaterialLoop

lbl_Match:
;5. Found a match: store the index
mov rax,gpMaterialMap
mov [rax + rbx*4],edi
jmp lbl_NextUsemtl

lbl_NotFound:
;6. Default to material 0 if no match
mov rax,gpMaterialMap
mov dword ptr [rax + rbx*4],0

lbl_NextUsemtl:
inc rbx
jmp lbl_UsemtlLoop

lbl_Done:
mov rax,1
jmp lbl_End

lbl_WinError:
call SpellWinError
xor rax,rax

lbl_End:
EPILOG
BuildMaterialMap endp


