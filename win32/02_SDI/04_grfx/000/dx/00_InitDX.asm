InitDX proc



;Compute Projection, Camera and Object Matrices
;call GetDefaults

;Apply Defaults
;call ResetScene

;Success
xor eax,eax
ret

lbl_Error:
call SpellError
mov eax,-1
ret

InitDX endp


