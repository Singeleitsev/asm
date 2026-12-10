pushData proc pCommand:QWORD
LOCAL Command:QWORD, pDynamic:QWORD
PROLOG 100h

mov pCommand,rcx
mov rax,qword ptr[rcx] ;*pCommand
mov Command,rax ;save dereferenced at [rbp-8]

;Bind the single Globals descriptor set once for both passes
mov rcx,Command
xor rdx,rdx
mov r8,ghVkPipelineLayout
xor r9d,r9d ;firstSet = 0
mov qword ptr[rsp+20h],1 ;descriptorSetCount
lea rax,ghVkDescriptorSet
mov qword ptr[rsp+28h],rax
mov qword ptr[rsp+30h],0 ;dynamicOffsetCount = 0
mov qword ptr[rsp+38h],0 ;pDynamicOffsets
call vkCmdBindDescriptorSets

;Pass 1 - Opaque

LOG_TEXT szVkCmdBindPipeline
mov rcx,Command
xor rdx,rdx
mov r8,ghVkGraphicsPipelineOpaque
call vkCmdBindPipeline
LOG_TEXT szOK

xor rbx,rbx
lbl_DrawLoopOpaque:
cmp ebx,gnDrawItemCount
jge lbl_Pass2

;rdi = DrawItems
mov rdi,gpDrawItems
mov rcx,rbx
shl rcx,4 ;* 16
add rdi,rcx

cmp dword ptr [rdi+12],0
jne lbl_NextOpaque

;vkCmdDrawIndexed(cmd, count, 1, firstIndex, 0, 0)
mov rcx,Command
xor rdx,rdx
mov edx,dword ptr[rdi+4] ;indexCount
mov r8d,1 ;instanceCount = 1
xor r9,r9
mov r9d,dword ptr[rdi+0] ;firstIndex = 0
mov qword ptr[rsp+20h],0 ;vertexOffset = 0
mov qword ptr[rsp+28h],0 ;firstInstance = 0
call vkCmdDrawIndexed

lbl_NextOpaque:
inc rbx
jmp lbl_DrawLoopOpaque

;Pass 2 - Transparent

lbl_Pass2:
LOG_TEXT szVkCmdBindPipeline
mov rcx,Command
xor rdx,rdx
mov r8,ghVkGraphicsPipelineTransparent
call vkCmdBindPipeline
LOG_TEXT szOK

xor rbx,rbx
lbl_DrawLoopTransparent:
cmp ebx,gnDrawItemCount
jge lbl_Done

;rdi = DrawItems
mov rdi,gpDrawItems
mov rcx,rbx
shl rcx,4 ;* 16
add rdi,rcx

cmp dword ptr [rdi+12],1
jne lbl_NextTransparent

;vkCmdDrawIndexed(cmd, count, 1, firstIndex, 0, 0)
mov rcx,Command
xor rdx,rdx
mov edx,dword ptr[rdi+4] ;indexCount
mov r8d,1 ;instanceCount = 1
xor r9,r9
mov r9d,dword ptr[rdi+0] ;firstIndex = 0
mov qword ptr[rsp+20h],0 ;vertexOffset = 0
mov qword ptr[rsp+28h],0 ;firstInstance = 0
call vkCmdDrawIndexed

lbl_NextTransparent:
inc rbx
jmp lbl_DrawLoopTransparent



lbl_Done:
EPILOG
pushData endp


