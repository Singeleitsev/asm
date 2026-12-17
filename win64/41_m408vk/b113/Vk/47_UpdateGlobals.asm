;UpdateGlobals - write proj/view/model/camera/light into the mapped UBO
updateGlobals proc
PROLOG 100h

mov rdi,gpMaterialUBOMap

;uProjection (offset 0)
lea rsi,mtxProjectionVolatile
mov rcx,8
rep movsq

;uView (offset 64)
lea rsi,mtxCameraVolatile
mov rcx,8
rep movsq

;uModel (offset 128)
lea rsi,mtxObjectVolatile
mov rcx,8
rep movsq

;Reset rdi to the base of the UBO
mov rdi,gpMaterialUBOMap

;uCameraPos (offset 192)
mov eax,dword ptr[vecCamPos+0]
mov dword ptr[rdi+192],eax
mov eax,dword ptr[vecCamPos+4]
mov dword ptr[rdi+196],eax
mov eax,dword ptr[vecCamPos+8]
mov dword ptr[rdi+200],eax
mov dword ptr[rdi+204],0

;uLightDir (offset 208)
mov eax,dword ptr[lightPosition+0]
mov dword ptr[rdi+208],eax
mov eax,dword ptr[lightPosition+4]
mov dword ptr[rdi+212],eax
mov eax,dword ptr[lightPosition+8]
mov dword ptr[rdi+216],eax
mov dword ptr[rdi+220],0

EPILOG
updateGlobals endp

