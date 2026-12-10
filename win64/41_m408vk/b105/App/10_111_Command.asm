;wmCommand:
;mov r8,wParam

cmp r8w,IDM_FILE_SAVE
jne @f
call saveAsJpg
jmp lbl_WndProc_Return0
@@:
cmp r8w,IDM_FILE_EXIT
jne @f
jmp wmClose
@@:
cmp r8w,IDM_HELP_ABOUT
jne lbl_WndProc_Return0
Call AboutProc
;If none of the above

@@:
;jmp lbl_WndProc_Return0