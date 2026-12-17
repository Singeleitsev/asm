GetDefaults proc

;1. Default Projection Matrix is hardcoded in .data segment

;1.1. Activate the Projection Matrix
push 1701h ;GL_PROJECTION
call glMatrixMode

;1.2. Load the Default Projection Matrix
push offset mtxProjectionDefault
call glLoadMatrixf

;2. Default Model Matrix is hardcoded in .data segment
;Reloaded each frame

;3. Default Object Matrix is hardcoded in .data segment
;Reloaded each frame

;2.1. Set the Flag to Make the Esc Key Work by the Rule:
;First Esc Hit - Set the Entire Scene to the Default Position
;Second Esc Hit - Close the Window
mov isInitialPosition,1

;2.2. Set the Flag to ReDraw the Scene
mov isRefreshed,0

GetDefaults_End:
ret
GetDefaults endp


