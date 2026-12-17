DrawScene proc



;5. Draw the Object
include 81_DrawElements.asm




;7. Update the Indicators
;7.1. Screen Frames per Second
call ComputeFPS
;7.2. Application Title
call RefreshTitle
;7.3. Get the Camera's World Position
lea ecx,mtxCameraVolatile ;fastcall
lea edx,vecCamPos
call GetGlobalOrigin
;7.4. Get the Object's World Position
lea ecx,mtxObjectVolatile ;fastcall
lea edx,vecObjPos
call GetGlobalOrigin
;7.5. Status Bar
call RefreshStatus

;8. Mark the frame as drawn
mov isRefreshed,1

lbl_End:
ret
DrawScene endp


