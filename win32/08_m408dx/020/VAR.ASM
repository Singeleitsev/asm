;WinMain
ghInst dd 0
gnWndClass dd 0
ghWnd dd 0
ghProcessHeap dd 0

;Menu
ghMenu dd 0
ghMenuFile dd 0
ghMenuHelp dd 0

;Accelerators
ghAccTable dd 0

;StatusBar
ghWndStatusBar dd 0
;Divide Status Bar by 9 parts
xStatusParts dd STATUS_BAR_PARTS-1 dup (0),-1
;Proportions Empirically Counted for Width = 1024
xStatusProportions dd 170,340,510,680,850 ;(n-1) constants

;WinGDI
gRectClientWidth dd 0 ;Integer
gRectClientHeight dd 0 ;Integer
gRectClientAspect real8 0.0 ;Must be double? Or float?
xScrCenter dd 0 ;Integer
yScrCenter dd 0 ;Integer

;Flags
isActive db 1
isInitialPosition db 1
isRefreshed db 0
gnMouseMode dd MOUSE_MODE_FREE

;Timer
align 16
qpcFreq dq 0 ;Ticks per Second
qpcPrev dq 0 ;Last Sample
qpcNow dq 0 ;Current Sample
FPS dd 0 ;Screen Frames per Second

;Logger
ghLogFile dd 0
dwBytesWritten dd 0

;Debug
gnLastError dd 0

;DirectX

;DirectDraw7
gpDD7 dd 0
gpDDSPrimary dd 0
gpDDSBack dd 0
gpClipper dd 0

;Direct3D7
gpD3D7 dd 0
gpDDSZBuffer dd 0
gpD3DDev7 dd 0

;Controls

;Keyboard
align 16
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
vecCamPos float4 <>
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
vecObjPos float4 <>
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

;DirectX Scene Defaults

;x_11_12_13_14 |x|00|01|02|03|
;y_21_22_23_24 |y|04|05|06|07|
;z_31_32_33_34 |z|08|09|10|11|
;w_41_42_43_44 |w|12|13|14|15|

;fovy real8 35.0
;zNear real8 1.0
;zFar real8 5000.0
;DirectX to Wavefront OBJ conversion
align 10h ;ensure for movaps
mtxProjectionDefault float4x4  < \
 2.09422,	\ ;_11 = f / aspect = 3.1715948 / (786/519)
 0.0,		\ ;_12
 0.0,		\ ;_13
 0.0,		\ ;_14
 0.0,		\ ;_21
 3.1715948,	\ ;_22 = f = 1 / tan(35/2)
 0.0,		\ ;_23
 0.0,		\ ;_24
 0.0,		\ ;_31
 0.0,		\ ;_32
-1.00020004,	\ ;_33 = negated(zFar / (zFar - zNear))
-1.0,		\ ;_34 = negated(1.0)
 0.0,		\ ;_41
 0.0,		\ ;_42
-1.00020004,	\ ;_43 = (zNear * zFar) / (zNear - zFar)
 0.0 		> ;_44 = 0 for perspective

;Wavefront OBJ convention
;Camera World to Local Conversion Angle = -90.0 deg about World X Axis
;Camera Tilt = 10.0 deg about its Local X Axis
;Camera's Local x Axis coincidents with the World x Axis
;Camera Total Tilt = -90.0 + 10.0 = -80.0 = 280.0 deg about World X Axis
align 10h ;ensure for movaps
mtxCameraDefault float4x4  < \
 1.0,		\ ;_11 = 1.0
 0.0,		\ ;_12
 0.0,		\ ;_13
 0.0,		\ ;_14
 0.0,		\ ;_21
 0.1736482,	\ ;_22 = cos(280)
-0.9848078,	\ ;_23 = sin(280)
 0.0,		\ ;_24
 0.0,		\ ;_31
 0.9848078,	\ ;_32 = -sin(280)
 0.1736482,	\ ;_33 = cos(280)
 0.0,		\ ;_34
-25.0,		\ ;_41 = xCamLocal
-20.0,		\ ;_42 = yCamLocal
-150.0,		\ ;_43 = zCamLocal
 1.0		> ;_44 = 1.0

;Wavefront OBJ convention
;The Object is initially Turned 135 degrees about its local Z Axis
align 10h ;ensure for movaps
mtxObjectDefault float4x4  < \
-0.7071068,	\ ;_11 = cos(135)
 0.7071068,	\ ;_12 = sin(135)
 0.0,		\ ;_13
 0.0,		\ ;_14
-0.7071068,	\ ;_21 = -sin(135)
-0.7071068,	\ ;_22 = cos(135)
 0.0,		\ ;_23
 0.0,		\ ;_24
 0.0,		\ ;_31
 0.0,		\ ;_32
 1.0,		\ ;_33 = 1.0
 0.0,		\ ;_34
 0.0,		\ ;_41 = xObjLocal
 0.0,		\ ;_42 = yObjLocal
 0.0,		\ ;_43 = zObjLocal
 1.0		> ;_44 = 1.0

;Volatile Matrices
align 10h ;ensure for movaps
mtxProjectionVolatile float4x4  <>
mtxCameraVolatile float4x4  <>
mtxObjectVolatile float4x4  <>

mtxRodrigues float4x4  <>
mtxBuffer float4x4  <>

;Material Buffer
gD3DMat7 LABEL dword
dd 0.0,0.0,0.0,1.0 ;dcvDiffuse (r,g,b,a)
dd 0.0,0.0,0.0,1.0 ;dcvAmbient (r,g,b,a)
dd 0.0,0.0,0.0,1.0 ;dcvSpecular (r,g,b,a)
dd 0.0,0.0,0.0,1.0 ;dcvEmissive (r,g,b,a)
dd 0.0 ;dvPower (Ns)

;Parser

;Obj File
ghObjFile dd 0
gnObjFileSize dd 0
ghObjMapping dd 0
gpObjDataStart dd 0
gpObjDataEnd dd 0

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
gpBuffer_mtllib dd 0 ;Material Libraries Metadata
gpBuffer_o dd 0 ;Objects Metadata
gpBuffer_g dd 0 ;Groups Metadata
gpBuffer_usemtl dd 0 ;Used Materials Metadata
gpBuffer_s dd 0 ;Smoothing Groups Metadata
gpBuffer_v dd 0 ;Vertices Raw Coordinates
gpBuffer_vn dd 0 ;Normals Raw Coordinates
gpBuffer_vt dd 0 ;Texture Vectors Raw Coordinates
gpBuffer_f dd 0 ;Faces Raw Indices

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
gpMaterialMap dd 0 ;Index into gpBuffer_newmtl for each usemtl

;Mtl File
ghMtlFile dd 0
gnMtlFileSize dd 0
ghMtlMapping dd 0
gpMtlDataStart dd 0
gpMtlDataEnd dd 0

;Token Counters
gnCount_newmtl dd 0 ;Materials

;Buffers
gpBuffer_newmtl dd 0 ;Materials Metadata

;Entity Counters
gnCurrent_newmtl dd 0 ;Materials

;BuildGeometry
gpVertices dd 0
gpNormals dd 0
gpColors dd 0
gpIndices dd 0
gnTotalIndices dd 0

;Renderer Scratch Variables
;to avoid using registers across the calls
gnDrawObject dd 0
gnDrawGroup dd 0
gnDrawGroupEnd dd 0
gnDrawUsemtl dd 0
gnDrawUsemtlEnd dd 0
gnDrawSmoothing dd 0
gnDrawSmoothingEnd dd 0


