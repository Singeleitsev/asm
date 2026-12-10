pushData proc pCommand:QWORD
LOCAL Command:QWORD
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

;vkCmdDrawIndexed(cmd, count, 1, firstIndex, 0, 0)
mov rcx,Command
xor rdx,rdx
mov edx,gnIndexCountOpaque
mov r8d,1 ;instanceCount = 1
xor r9,r9 ;firstIndex = 0
mov qword ptr[rsp+20h],0 ;vertexOffset = 0
mov qword ptr[rsp+28h],0 ;firstInstance = 0
call vkCmdDrawIndexed

;Pass 2 - Transparent

LOG_TEXT szVkCmdBindPipeline
mov rcx,Command
xor rdx,rdx
mov r8,ghVkGraphicsPipelineTransparent
call vkCmdBindPipeline
LOG_TEXT szOK

;vkCmdDrawIndexed(cmd, count, 1, firstIndex, 0, 0)
mov rcx,Command
xor rdx,rdx
mov edx,gnIndexCountTransparent
mov r8d,1 ;instanceCount = 1
xor r9,r9
mov r9d,gnIndexCountOpaque ;first Trasparent index past Opaque indices
mov qword ptr[rsp+20h],0 ;vertexOffset = 0
mov qword ptr[rsp+28h],0 ;firstInstance = 0
call vkCmdDrawIndexed

;lbl_Done:
EPILOG
pushData endp


