GetDefaults proc
PROLOG 100h

;1. Default Perspective is hardcoded in .data segment
lea rsi,mtxProjectionDefault
lea rdi,mtxProjectionVolatile
mov rcx,8 ;8 qwords
rep movsq

;2. Default Model Matrix is hardcoded in .data segment
;Reloaded each frame

;3. Default Object Matrix is hardcoded in .data segment
;Reloaded each frame

GetDefaults_End:
EPILOG
GetDefaults endp


