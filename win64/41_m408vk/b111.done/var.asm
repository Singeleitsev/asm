;WinMain
ghInstance dq 0
ghPrevInstance dq 0
gpCmdLine dq 0
gnCmdShow dq 0
gnWndClass dq 0
ghWndMain dq 0
ghWndCurrent dq 0
ghProcessHeap dq 0

;Menu
ghMenuMain dq 0
ghMenuFile dq 0
ghMenuHelp dq 0

;Accelerators
ghAccTable dq 0

;StatusBar
ghWndStatusBar dq 0
idStatusBar dq 0
xStatusParts dd STATUS_BAR_PARTS-1 dup (0),-1 ;12 Variables
;Proportions Empirically Counted for Width = 1024
xStatusProportions dd 170,340,510,680,850 ;(n-1) constants

;Timer
align 10h
qpcFreq dq 0 ;Ticks per Second
qpcPrev dq 0 ;Last Sample
qpcNow dq 0 ;Current Sample
FPS dd 0 ;Special Counter for FPS

;Flags
isActive db 1
isInitialPosition db 1
isRefreshed db 0
gnMouseMode dd MOUSE_MODE_FREE

;Application Logger
ghLogFile dq 0
dwBytesWritten dq 0
gnLastError dd 0

;Input

;Keyboard
align 10h
key db 256 dup (0)
nKeyCode dd 0

;Screen Coordinates
xMouseNew dd 0
yMouseNew dd 0
xMouseOld dd 0
yMouseOld dd 0
dxMouse dd 0
dyMouse dd 0

;Camera
align 16
vecCamPos vec4 <>
;Walk
CamWalkSpeed real4 0.2
CamWalkBoost real4 10.0
;Drag
CamDragSpeed real4 0.2
;Dolly
CamDollySpeed real4 0.1
;Rotate
CamRotateSpeedHor real4 0.1 ;Degrees by Pixel
CamAngleHor real4 0.0
CamSinHor real4 0.0
CamCosHor real4 0.0
CamRotateSpeedVer real4 0.1 ;Degrees by Pixel
CamAngleVer real4 0.0
CamSinVer real4 0.0
CamCosVer real4 0.0

;Object
align 16
vecObjPos vec4 <>
;Move
ObjMoveSpeed real4 0.2
ObjMoveBoost real4 10.0
;Rotate
ObjRotateSpeedVer real4 0.1 ;Degrees by Pixel
ObjAngleHor real4 0.0
ObjSinHor real4 0.0
ObjCosHor real4 0.0
ObjRotateSpeedHor real4 0.1 ;Degrees by Pixel
ObjAngleVer real4 0.0
ObjSinVer real4 0.0
ObjCosVer real4 0.0

;------------------------------------------------------------
;Camera convention for this project:
;- Camera looks along world +y (not the OpenGL default -z)
;- Camera is tilted down slightly (~ -z component)
;- "Forward" in the code = the camera's own forward axis,
;which corresponds to matrix column indices 2,6,10 here.
;- Pressing Up walks the camera forward;on screen the
;world appears to move backward. That is intended.
;------------------------------------------------------------
;x|00|10|20|30| |x|00|04|08|12|
;y|01|11|21|31| |y|01|05|09|13|
;z|02|12|22|32| |z|02|06|10|14|
;w|03|13|23|33| |w|03|07|11|15|

align 10h
mtxProjectionDefault mat4 < \
 2.09422,	\ ;m00 = f / aspect = 3.1715948 / (786/519)
 0.0,		\ ;m01
 0.0,		\ ;m02
 0.0,		\ ;m03
 0.0,		\ ;m10
-3.1715948,	\ ;m11 = -f = -1 / tan(35/2)
 0.0,		\ ;m12
 0.0,		\ ;m13
 0.0,		\ ;m20
 0.0,		\ ;m21
-1.0001,	\ ;m22 = zFar / (zNear - zFar)
-1.0,		\ ;m23 = -1
 0.0,		\ ;m30
 0.0,		\ ;m31
-1.0001,	\ ;m32 = (zFar * zNear) / (zNear - zFar)
 0.0 		> ;m33

;Camera World to Local Conversion Angle = -90.0 deg about World X Axis
;Camera Tilt = 10.0 deg about its Local X Axis
;Camera's Local x Axis coincidents with the World x Axis
;Camera Total Tilt = -90.0 + 10.0 = -80.0 = 280.0 deg about World X Axis
mtxCameraDefault mat4 < \
 1.0,		\ ;m00 = 1.0 (right = world +x)
 0.0,		\ ;m01
 0.0,		\ ;m02
 0.0,		\ ;m03
 0.0,		\ ;m10
 0.1736482,	\ ;m11 = cos(280)
-0.9848078,	\ ;m12 = sin(280)
 0.0,		\ ;m13
 0.0,		\ ;m20
 0.9848078,	\ ;m21 = -sin(280)
 0.1736482,	\ ;m22 = cos(280)
 0.0,		\ ;m23
-25.0,		\ ;m30 = xCamLocal
-20.0,		\ ;m31 = yCamLocal
-150.0,		\ ;m32 = zCamLocal
 1.0		> ;m33 = 1.0

;The Object is initially Turned 135 degrees about its local Z Axis
mtxObjectDefault mat4 < \
-0.7071068,	\ ;m00 = cos(135)
 0.7071068,	\ ;m01 = sin(135)
 0.0,		\ ;m02
 0.0,		\ ;m03
-0.7071068,	\ ;m04 = -sin(135)
-0.7071068,	\ ;m05 = cos(135)
 0.0,		\ ;m06
 0.0,		\ ;m07
 0.0,		\ ;m08
 0.0,		\ ;m09
 1.0,		\ ;m10 = 1.0
 0.0,		\ ;m11
 0.0,		\ ;m12 = xObjLocal
 0.0,		\ ;m13 = yObjLocal
 0.0,		\ ;m14 = zObjLocal
 1.0		> ;m15 = 1.0

;Volatile Matrices
mtxProjectionVolatile mat4 <>
mtxCameraVolatile mat4 <>
mtxObjectVolatile mat4 <>

mtxRodrigues mat4 <>
mtxBuffer mat4 <>

;Lighting
lightPosition vec4 <0.3,-0.8,0.5,1.0>

;vkInstance
ghVkInstance dq 0

;Surface
ghVkSurface dq 0

;Physical Devices
ghVkPhysicalDevice dq 0
dwPhysicalDeviceCount dd 0
;Static Array for Maximum of 4 Physical Device Handles
gpPhysicalDevice0 dq 0
gpPhysicalDevice1 dq 0
gpPhysicalDevice2 dq 0
gpPhysicalDevice3 dq 0

;Queue Family
dwQueueFamilyCount dd 0
gpQueueFamilyProperties dq 0
gpPresentSupport dq 0
graphicsFamilyIndex dd -1
presentFamilyIndex  dd -1

;Logical Device
ghVkLogicalDevice dq 0
ghVkGraphicsQueue dq 0
ghVkPresentQueue dq 0
queuePriority dd 3f800000h ;1.0f

;Swapchain
ghVkSwapchain dq 0

;Formats
surfaceFormatsCount dd 0
gpSurfaceFormats dq 0

;Present Modes
presentModesCount dd 0
gpPresentModes dq 0

;Chosen settings
chosenExtent_width dd 0
chosenExtent_height dd 0
chosenFormat dd 0
chosenPresentMode dd 0

;Swapchain Images
dwSwapchainImageCount dd 0
gpSwapchainImages dq 0 ;Pointer to array of VkImage handles
gpSwapchainImageViews dq 0 ;Pointer to array of VkImageView handles

;Depth Buffer
ghVkDepthImage dq 0
ghVkDepthImageView dq 0
ghVkDepthDeviceMemory dq 0

;Render Pass
ghVkRenderPass dq 0

;Pipeline Layout
ghVkPipelineLayout dq 0

;Vertex Shaders
ghFileShaderV dq 0
dwSizeShaderV dq 0
gpCodeShaderV dq 0

;Fragment Shaders
ghFileShaderF dq 0
dwSizeShaderF dq 0
gpCodeShaderF dq 0

;Handles
ghVkVertexShaderModule dq 0
ghVkFragmentShaderModule dq 0

;Command Pool
ghVkCommandPool dq 0
ghVkSemaphoreImageAvailable dq 0
ghVkSemaphoreRenderFinished dq 0
ghVkFence dq 0
;ghVkCommandBuffer dq 0 ;Use for a single buffer, not for an array
gpCommandBuffers dq 0 ;Pointer to the Array of Command buffer handles

;Model Buffers
gnVertexSize dq 0
gnIndexSize dq 0
gpStagingVertexBuffer dq 0
gpStagingVertexMem dq 0
gpVertexMap dq 0
gpDeviceVertexBuffer dq 0
gpDeviceVertexBufferMem dq 0
gpStagingIndexBuffer dq 0
gpStagingIndexMem dq 0
gpIndexMap dq 0
gpDeviceIndexBuffer dq 0
gpDeviceIndexBufferMem dq 0
gpModelCmdBuffers dq 0
gpModelFence dq 0

;Graphics Pipeline
ghVkGraphicsPipelineOpaque dq 0
ghVkGraphicsPipelineTransparent dq 0

;Framebuffer
gpFramebuffers dq 0 ;Pointer to the Array of Framebuffer handles
attachmentColor dq 0
attachmentDepth dq 0

;Record
;gnVertexCount dq 36
gpVertexZeroOffset dq 0

;Render
dwImageIndex dd 0
dwStageMask dd 400h ;VK_PIPELINE_STAGE_COLOR_ATTACHMENT_OUTPUT_BIT = 1024

;OBJ File
ghObjFile dq 0
gnObjFileSize dq 0
ghObjMapping dq 0
gpObjDataStart dq 0
gpObjDataEnd dq 0

;Token Counters
gnCount_mtllib dd 0 ;Material Libraries
gnCount_o dd 0 ;Objects
gnCount_g dd 0 ;Groups
gnCount_usemtl dd 0 ;Used Materials
gnCount_s dd 0 ;Smoothing Groups
gnCount_v dd 0 ;Vertices
gnCount_vn dd 0 ;Normals
gnCount_vt dd 0 ;Texture Vectors
gnCount_f dd 0 ;Faces

;Buffers
gpBuffer_mtllib dq 0 ;Material Libraries Metadata
gpBuffer_o dq 0 ;Objects Metadata
gpBuffer_g dq 0 ;Groups Metadata
gpBuffer_usemtl dq 0 ;Used Materials Metadata
gpBuffer_s dq 0 ;Smoothing Groups Metadata
gpBuffer_v dq 0 ;Vertices Raw Coordinates
gpBuffer_vn dq 0 ;Normals Raw Coordinates
gpBuffer_vt dq 0 ;Texture Vectors Raw Coordinates
gpBuffer_f dq 0 ;Faces Raw Indices

;Entity Counters
gnCurrent_mtllib dd 0 ;Material Libraries
gnCurrent_o dd 0 ;Objects
gnCurrent_g dd 0 ;Groups
gnCurrent_usemtl dd 0 ;Used Materials
gnCurrent_s dd 0 ;Smoothing Groups
gnCurrent_v dd 0 ;Vertices
gnCurrent_vn dd 0 ;Normals
gnCurrent_vt dd 0 ;Texture Vectors
gnCurrent_f dd 0 ;Faces

;Material Map
gpMaterialMap dq 0 ;Index into gpBuffer_newmtl for each usemtl

;MTL File
ghMtlFile dq 0
gnMtlFileSize dq 0
ghMtlMapping dq 0
gpMtlDataStart dq 0
gpMtlDataEnd dq 0

;Token Counters
gnCount_newmtl dd 0 ;Materials

;Buffers
gpBuffer_newmtl dq 0 ;Materials Metadata

;Entity Counters
gnCurrent_newmtl dd 0 ;Materials

;BuildGeometry
gpInterleavedVNC dq 0
gpIndicesOpaque dq 0
gpIndicesTransparent dq 0

;Total Counters
gnTotalIndices dd 0
gnIndicesOpaque dd 0
gnIndicesTransparent dd 0
gnIndexCountOpaque dd 0
gnIndexCountTransparent dd 0
gnCurrentFaceIndex dd 0
gnCurrentVertex dd 0
rsiOpaque dq 0
rsiTransparent dq 0

;Combined Data
gnCurrentCombinedCount dd 0
gpObjCombined dq 0
gnCurrentIndexCount dd 0
gpObjIndices dq 0

;Material UBO
gpMaterialUBO dq 0
gpMaterialUBOMem dq 0
gpMaterialUBOMap dq 0

;Draw List
gpDrawItems dq 0
gnDrawItemCount dd 0

;Descriptor sets
ghVkDescriptorSetLayout dq 0
ghVkDescriptorPool dq 0
ghVkDescriptorSet dq 0

;JPG
gpJpgStagingBuffer dq 0
gpJpgStagingMemory dq 0
gpJpgMap dq 0
gpJpgCmdBuffer dq 0
gpJpgMemBarriers dq 0
gpJpgFence dq 0
gpBitmap dq 0
tokenGdiPlus dq 0 ;GDI+ startup token
guidJpg db 01h,0F4h,7Ch,55h,04h,1Ah,0D3h,11h,9Ah,73h,00h,00h,0F8h,1Eh,0F3h,2Eh


