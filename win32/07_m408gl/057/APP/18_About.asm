AboutProc proc

push 40h ;MB_OK Or MB_ICONINFORMATION
push offset szAboutMsgTitle
push offset szAboutMsgText
push ghWndMain
call MessageBoxA

About_End:
ret
AboutProc endp


