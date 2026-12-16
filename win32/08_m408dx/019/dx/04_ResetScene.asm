ResetScene proc

;1. Restore the Matrices by memcpy
cld

;1.1. Restore the Projection Matrix - Temporarily not used
;lea esi,mtxProjectionDefault
;lea edi,mtxProjectionVolatile
;mov ecx,16 ;16 dwords
;rep movsd

;1.2. Restore the Camera Matrix
lea esi,mtxCameraDefault
lea edi,mtxCameraVolatile
mov ecx,16 ;16 dwords
rep movsd

;1.3. Restore the Object Matrix
lea esi,mtxObjectDefault
lea edi,mtxObjectVolatile
mov ecx,16 ;16 dwords
rep movsd

;2. Flags

;2.1. Set the Flag to Make the Esc Key Work by the Rule:
;First Esc Hit - Set the Entire Scene to the Default Position
;Second Esc Hit - Close the Window
mov isInitialPosition,1

;2.2. Set the Flag to ReDraw the Scene
mov isRefreshed,0

lbl_End:
ret
ResetScene endp


