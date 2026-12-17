CloseWndProc proc hWnd:QWORD
PROLOG 100h

mov hWnd,rcx

;mov rcx,hWnd
lea rdx,szMsgCloseText ;"Exit?"
lea r8,szMsgCloseTitle ;"DirectX MASM64 Demo"
mov r9,24h ;MB_YESNO Or MB_ICONQUESTION
call MessageBoxA
cmp al,6 ;IDYES
jne lbl_End

mov rcx,ghAccTable
call DestroyAcceleratorTable

mov rcx,hWnd
call CloseDX

mov rcx,hWnd
call DestroyWindow

lbl_End:
EPILOG
CloseWndProc endp

