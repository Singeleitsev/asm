.686
.xmm
.model flat, stdcall
option casemap:none

;WinAPI
includelib \masm32\lib\kernel32.lib
includelib \masm32\lib\user32.lib
includelib \masm32\lib\comctl32.lib
includelib \masm32\lib\gdi32.lib

;OpenGL API
includelib \masm32\lib\opengl32.lib
includelib \masm32\lib\glu32.lib

include extern.asm ;External Functions
include macro.asm ;Macros

.const

include const.asm

.data

include struct.asm ;Structures
include var.asm ;Single Numeric Variables
include sz.asm ;Text Strings

.code

include app\00_WinMain.asm
;include app\01_Menu.asm ;inlined by 00_WinMain.asm
;include app\02_Accel.asm ;inlined by 00_WinMain.asm
;include app\03_StatusBar.asm ;inlined by 00_WinMain.asm
;include app\04_CheckKeys.asm ;inlined by 00_WinMain.asm
include app\10_000_WndProc.asm
;include app\10_005_Size.asm ;inlined by 10_WndProc.asm
;include app\10_100_KeyDown.asm ;inlined by 10_WndProc.asm
;include app\10_111_Command.asm ;inlined by 10_WndProc.asm
include app\11_RefreshTitle.asm
include app\12_RefreshStatus.asm
include app\13_FloatToANSI.asm
include app\18_About.asm
include app\19_Close.asm
include app\80_FPS.asm
include app\90_Logger.asm
include app\91_WriteDecimal.asm
include app\98_SpellEAX.asm
include app\99_SpellError.asm

include ogl\00_InitGL.asm
include ogl\01_GetDefaults.asm
include ogl\02_ResetScene.asm
include ogl\03_DisplayLists.asm
include ogl\80_DrawScene.asm
;include ogl\81_DrawElements.asm ;inlined by 80_DrawScene.asm
;include ogl\82_Opaque.asm ;inlined by 81_DrawElements.asm
;include ogl\83_Transparent.asm ;inlined by 81_DrawElements.asm
include ogl\90_CloseGL.asm

include math\00_CameraMove.asm
include math\01_CameraDrag.asm
include math\02_CameraDolly.asm
include math\03_CameraRotate.asm
include math\10_ObjectMove.asm
include math\11_ObjectRotate.asm
include math\12_MulMat4Mat4.asm
include math\20_GetGlobalOrigin.asm
include math\21_Determinant.asm
include math\22_SetGlobalOrigin.asm

include obj\00_ReadObjFile.asm
include obj\01_CountObjEntities.asm
include obj\02_AllocObjBuffers.asm
include obj\10_ReadMtlFile.asm
include obj\11_CountMtlEntities.asm
include obj\12_AllocMtlBuffers.asm
include obj\20_ParseMtlData.asm
include obj\21_Parse_newmtl.asm
include obj\22_Properties.asm
include obj\30_ParseObjData.asm
include obj\31_Parse_v.asm
include obj\32_Parse_vn.asm
include obj\33_Parse_vt.asm
include obj\34_Parse_f.asm
include obj\35_Parse_o.asm
include obj\36_Parse_g.asm
include obj\37_Parse_usemtl.asm
include obj\38_Parse_s.asm
include obj\39_Parse_mtllib.asm
;include obj\40_FindOrAddCombinedVertex.asm
include obj\41_BuildGeometry.asm
include obj\42_MaterialMap.asm
include obj\80_TextHelpers.asm
include obj\81_ParseString.asm
include obj\82_ParseFloat.asm
include obj\83_ParseSignedInt.asm

end


