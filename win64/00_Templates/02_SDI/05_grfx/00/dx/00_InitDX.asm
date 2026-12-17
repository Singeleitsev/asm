InitDX proc
PROLOG 100h



;Success
lbl_Success:
mov rax,1 ;Return Success
jmp lbl_End

;Error - Clean Up
lbl_WinError:
mov rax,-1 ;Return Error
jmp lbl_End

lbl_DxError:
mov rax,-1 ;Return Error
;jmp lbl_End

lbl_End:
EPILOG
InitDX endp


