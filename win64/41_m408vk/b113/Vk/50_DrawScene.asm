DrawScene proc
PROLOG 100h

;LOG_TEXT szLogDrawScene

;1. Acquire next swapchain image
;LOG_TEXT szVkAcquireNextImageKHR
mov rcx, ghVkLogicalDevice
mov rdx, ghVkSwapchain
mov r8, 0FFFFFFFFh  ;timeout (UINT64_MAX)
mov r9,ghVkSemaphoreImageAvailable
mov qword ptr [rsp+20h],0 ;pFence (not used)
lea rax,dwImageIndex
mov qword ptr [rsp+28h],rax
call vkAcquireNextImageKHR
test eax,eax
jnz lbl_DrawScene_VkError
;LOG_TEXT szOK

;2. Wait for fence (to ensure previous frame completed)
mov rcx,ghVkLogicalDevice
mov rdx,1 ;fenceCount
lea r8,ghVkFence
mov r9,1 ;VK_TRUE
call vkWaitForFences

;3. Reset fence
;LOG_TEXT szVkResetFences
mov rcx,ghVkLogicalDevice
mov rdx,1
lea r8,ghVkFence
call vkResetFences
;LOG_TEXT szOK

;4. Prepare submit info
;Wait semaphores: image available
lea rax,ghVkSemaphoreImageAvailable
mov submitInfo_pWaitSemaphores,rax
;Wait stage mask: COLOR_ATTACHMENT_OUTPUT_BIT
lea rax,dwStageMask
mov submitInfo_pWaitDstStageMask,rax
;Command buffer
mov submitInfo_commandBufferCount,1 ;Acquire one image (dwImageIndex)
xor rax,rax
mov eax,dwImageIndex
shl rax,3 ;*8 bytes
add rax,gpCommandBuffers ;&gpCommandBuffers[imageIndex]
mov submitInfo_pCommandBuffers,rax
;Signal semaphores: render finished
lea rax,ghVkSemaphoreRenderFinished
mov submitInfo_pSignalSemaphores,rax

;5. Refresh

;5.1. Get the Camera's World Position (BEFORE updateGlobals)
lea rcx,mtxCameraVolatile
lea rdx,vecCamPos
call GetGlobalOrigin

;5.2. Get the Object's World Position
lea rcx,mtxObjectVolatile
lea rdx,vecObjPos
call GetGlobalOrigin

;5.3. Update the UBO with the current matrices, camera, and light
call updateGlobals
call updateLightDirection

;6. Submit to graphics queue
;LOG_TEXT szVkQueueSubmit
mov rcx,ghVkGraphicsQueue
mov rdx,1 ;submitCount
lea r8,submitInfo_sType
mov r9,ghVkFence
call vkQueueSubmit
test eax,eax
jnz lbl_DrawScene_VkError
;LOG_TEXT szOK

;7. Present
lea rax,ghVkSemaphoreRenderFinished
mov presentInfo_pWaitSemaphores,rax
lea rax,ghVkSwapchain
mov presentInfo_pSwapchains,rax
lea rax,dwImageIndex
mov presentInfo_pImageIndices,rax
mov presentInfo_pResults,0

;LOG_TEXT szVkQueuePresentKHR
mov rcx,ghVkPresentQueue
lea rdx,presentInfo_sType
call vkQueuePresentKHR
test eax,eax
jnz lbl_DrawScene_VkError
;LOG_TEXT szOK

;8. Update the Indicators
;8.1. Screen Frames per Second
call ComputeFPS
;8.2. Application Title
call RefreshTitle
;8.3. Get the Camera's World Position
lea rcx,mtxCameraVolatile
lea rdx,vecCamPos
call GetGlobalOrigin
;8.4. Get the Object's World Position
lea rcx,mtxObjectVolatile
lea rdx,vecObjPos
call GetGlobalOrigin 
;8.5. Status Bar
call RefreshStatus

;9. Mark the frame as drawn
mov isRefreshed,1
jmp lbl_DrawScene_End

lbl_DrawScene_VkError:
call SpellVkError
mov isRefreshed,0
;jmp lbl_DrawScene_End

lbl_DrawScene_End:
EPILOG
DrawScene endp


